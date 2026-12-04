import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path/path.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/sync/widgets/info_widgets.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:sharpsell/util/aes_util.dart';
import 'package:universal_platform/universal_platform.dart';
import 'package:sentry_dio/sentry_dio.dart';

class DioClient {
  static final DioClient _singleton = DioClient._internal();
  late Dio _dio;
  Set<RequestOptions> apisOnQueue = {};
  bool isAccessTokenUpdating = false;

  factory DioClient() {
    return _singleton;
  }

  DioClient._internal() {
    final authInterceptor = InterceptorsWrapper(
      onRequest: (options, handler) async {
        final String requestUrl = "${options.uri}";
        if(UniversalPlatform.isWeb){
          await SharpsellPreference().reloadSharedPreference();
        }
        final String? accessToken = SharpsellPreference().getAccessToken();
        final data = options.data;

        if (requestUrl.contains(RestClient.coreService)) {
          //Add access token to the header for core service APIs
          if (accessToken != null) {
            options.headers["Authorization"] = "Bearer $accessToken";
          }
        } else if (requestUrl.contains(RestClient.analyticService)) {
          // Whole analytics service, not just embed-app-dashboards:
          // guest-token-app-view needs the same bearer header. Without this it
          // falls to the else branch below, which puts the token in the body —
          // giving a GET a body and no Authorization header, so it 401s.
          if (accessToken != null) {
            options.headers["Authorization"] = "Bearer $accessToken";
          }
        } else if (requestUrl.contains(RestClient.pyService) || requestUrl.contains(RestClient.convergence)) {
          if (accessToken != null) {
            options.headers["Authorization"] = "Bearer $accessToken";
          }
        } else if (requestUrl.contains(RestClient.lmsService)) {
          // Add access token to the header for LMS APIs (e.g. leads-summary, team-leads)
          if (accessToken != null) {
            options.headers["Authorization"] = "Bearer $accessToken";
          }
        } else {
          //Add access token to the body for smartsell and launchpad APIs
          if (accessToken != null) {
            if (data is Map) {
              data[RestClient.propAccessToken] = accessToken;
            } else if (data == null) {
              options.data = {RestClient.propAccessToken: accessToken};
            }
          }
        }

        try {
          final PackageInfo packageInfo = await PackageInfo.fromPlatform();

          options.headers["X-AppName"] = Uri.encodeFull(packageInfo.appName);
          options.headers["X-PackageName"] = Uri.encodeFull(packageInfo.packageName);
          options.headers["X-Version"] = Uri.encodeFull(packageInfo.version);
          options.headers["X-BuildNumber"] = Uri.encodeFull(packageInfo.buildNumber);

          final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
          if (UniversalPlatform.isAndroid) {
            options.headers["X-OS"] = "android";
            final AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
            options.headers["X-Model"] = Uri.encodeFull(androidInfo.model);
            final release = androidInfo.version.release;
            final sdkInt = androidInfo.version.sdkInt;
            final manufacturer = androidInfo.manufacturer;
            options.headers["X-OsVersion"] = Uri.encodeFull("Android $release (SDK $sdkInt), $manufacturer");
          } else if (UniversalPlatform.isIOS) {
            options.headers["X-OS"] = "iOS";
            final IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
            var systemName = iosInfo.systemName;
            var version = iosInfo.systemVersion;
            var name = iosInfo.name;
            options.headers["X-Model"] = Uri.encodeFull("${iosInfo.model} ${iosInfo.utsname.machine}");
            options.headers["X-OsVersion"] = Uri.encodeFull("iOS $systemName ($version), $name");
          } else if (UniversalPlatform.isWeb) {
            options.headers["X-OS"] = "web";
            options.headers["X-WebPlatform"] = Uri.encodeFull(defaultTargetPlatform.name.toString());
            final WebBrowserInfo webBrowserInfo = await deviceInfo.webBrowserInfo;
            options.headers["X-Model"] = Uri.encodeFull(webBrowserInfo.userAgent ?? "");
          }

          final String id = SharpsellPreference().getLoginNewData()?.user.id ?? "";
          options.headers["X-UserId"] = Uri.encodeFull(id);
        } catch (e) {
          print(e);
        }

        handler.next(options);
      },
      onError: (handlerError, ErrorInterceptorHandler handle) async {
        Log.e("Sharpsell -  ❌ On API Error for - Request - ${handlerError.requestOptions.uri} \n Response - ${handlerError.response}");

        if (handlerError.requestOptions.uri.toString().contains("/logout")) {
          Log.e("Sharpsell -  ❌ Logout api failed");
          handle.reject(handlerError);
          return;
        }

        ///  Refresh the expired access token
        ///  1. Get the list of API's which is currently failed with 401
        ///  2. Call refresh token api to get new access and refresh token
        ///  3. Update new tokens on shared pref
        ///  4. Re-call the failed api with new refresh token
        ///  5. clear the queue
        if (handlerError.response?.statusCode == 401 &&
            !handlerError.requestOptions.uri.toString().contains(RestClient.refreshTokenApi) &&
            !handlerError.requestOptions.uri.toString().contains(RestClient.getOtpApi) &&
            !handlerError.requestOptions.uri.toString().contains(RestClient.loginApi) &&
            !handlerError.requestOptions.uri.toString().contains(RestClient.customLogin)) {
          Log.d("Sharpsell - Token expired for - ${handlerError.requestOptions.uri}");
          Log.e("Sharpsell - Status of token updation $isAccessTokenUpdating");
          apisOnQueue.add(handlerError.requestOptions);
          if (!isAccessTokenUpdating) {
            isAccessTokenUpdating = true;
            final Set<RequestOptions> queuedApis = apisOnQueue;

            final SharpsellPreference preference = SharpsellPreference();
            final String? refreshToken = preference.getRefreshToken();
            if (refreshToken != null) {
              Future.delayed(const Duration(seconds: 2), () async {
                await SharpsellApiService()
                    .restClient
                    .refreshToken({RestClient.propRefreshToken: refreshToken, RestClient.propClientData: preference.getClientDataJson()}).then(
                        (refreshTokenApiResponse) async {
                  Log.d("Sharpsell - Access token updated");
                  preference.setRefreshToken(refreshTokenApiResponse.data.refreshToken);
                  preference.setAccessToken(refreshTokenApiResponse.data.accessToken);
                  final clientData = preference.getClientDataJson() ?? {};
                  clientData.addAll(refreshTokenApiResponse.data.clientMeta ?? {});
                  if (clientData.isNotEmpty) {
                    preference.setClientDataJson(clientData);
                  }
                  // Update access and refresh token on login stored preference
                  final LoginResponseData? loginResponseData = SharpsellPreference().getLoginNewData();
                  if (loginResponseData != null) {
                    SharpsellPreference().setLoginNewResponse(
                      LoginResponseData(
                        accessToken: refreshTokenApiResponse.data.accessToken,
                        homeScreenLayout: loginResponseData.homeScreenLayout,
                        refreshToken: refreshTokenApiResponse.data.refreshToken,
                        metaRules: loginResponseData.metaRules,
                        user: loginResponseData.user,
                        activePlugins: loginResponseData.activePlugins,
                      ),
                    );
                  }
                  for (final apiRequestOption in queuedApis) {
                    Log.d("Sharpsell - Retrying for ${apiRequestOption.uri}");
                    if (!apiRequestOption.uri.toString().contains(RestClient.refreshTokenApi)) {}
                    await _retry(requestOptions: apiRequestOption, accessToken: refreshTokenApiResponse.data.accessToken).then((response) {
                      // Handle the response on the code side
                      // Restricting multiple api calls on home screen to avoid infinity sync
                      //todo: test this after new sync load have merged
                      handle.resolve(response);
                    }).catchError((error) {
                      if (error is DioError) {
                        Log.e("Sharpsell - Retry failed for API - $error");
                        handle.reject(error);
                      } else {
                        final dioError = DioError(requestOptions: apiRequestOption, error: error);
                        handle.reject(dioError);
                      }
                    });
                  }
                  isAccessTokenUpdating = false;
                  apisOnQueue = {};
                  Log.i("Sharpsell - Refresh api status - Cleaning apis in queue ");
                }).onError((error, stackTrace) async {
                  Log.i("Sharpsell - Refresh token api failed");
                  Log.e("Error - $error and $stackTrace");
                  isAccessTokenUpdating = false;
                });
              });
            }
          } else {
            Log.i("Sharpsell - Access Token update in progress");
          }
        } else if (handlerError.response?.statusCode == 401 && handlerError.requestOptions.uri.toString().contains(RestClient.refreshTokenApi)) {
          Log.i("Sharpsell - Refresh token api failed. User logged out");
          Log.e("Error - ${handlerError.response} and ${handlerError.response?.statusCode}");
          Log.e("Error - ${handlerError.requestOptions.uri}");
          Log.e("Error - ${handlerError.response?.data}");
          isAccessTokenUpdating = false;
          apisOnQueue = {};
          showDialog(
            context: globalNavigationKey.currentContext!,
            useRootNavigator: false,
            barrierDismissible: false,
            barrierColor: globalNavigationKey.currentContext!.theme.fullBlack.withOpacity(0.8),
            builder: (BuildContext context) {
              return InfoLogout();
            },
          );
        } else if (handlerError.response?.statusCode == 500) {
          Log.e("Error - ${handlerError.response} and ${handlerError.response?.statusCode}");
          Log.e("Error - ${handlerError.requestOptions.uri}");
          Log.e("Error - ${handlerError.response?.data}");
          var defaultMessage = 'Something went wrong'; // Default message
          String? message;
          if (handlerError.response?.data != null && handlerError.response?.data is Map) {
            final responseData = handlerError.response?.data;
            message = responseData['message'] as String?;
            message ??= responseData['details'] as String?;
            message ??= defaultMessage;
          } else {
            message = defaultMessage;
          }

          Fluttertoast.showToast(
            msg: message,
            backgroundColor: Colors.black,
            textColor: Colors.white,
            webBgColor: "#000000",
            timeInSecForIosWeb: 4,
          );
          handle.reject(handlerError);
        } else {
          Log.i("Sharpsell - Handling error on api call side");
          handle.reject(handlerError);
        }
      },
    );
    _dio = Dio(BaseOptions(
      followRedirects: true,
      validateStatus: (status) {
        status ??= 500;
        return (status >= 200 && status < 400) || (status == 422 || status == 435);
      },
    ));
    _dio.interceptors.add(authInterceptor);
    //Sentry will automatically log in-case of API failures
    //Here Considering all status code of 500 series as API failed
    //422 and 435 is not consider as API failure, it is client side error which will be handled on Internally in API call
    _dio.addSentry(failedRequestStatusCodes: [
      SentryStatusCode.range(500, 599),
      SentryStatusCode.range(423, 434),
      SentryStatusCode.range(436, 499),
        ]);
    _dio.interceptors.add(ResponseInterceptor());
    if (kDebugMode) {
      _dio.interceptors.add(LoggingInterceptors());
    }
    final aesUtils = AESUtil();
    _dio.interceptors.add(AESInterceptor(aesUtils));
    //SSL pinning - comment it out to disable pinning
    Future.delayed(Duration.zero, () async {
      try {
        final certificateBytes = await rootBundle.load(join("packages/sharpsell/assets/company_specific_raw_files/", 'prod.pem'));
        final certificate = await rootBundle.loadString(join("packages/sharpsell/assets/company_specific_raw_files/", 'prod.pem'));
        (_dio.httpClientAdapter as DefaultHttpClientAdapter).onHttpClientCreate = (client) {
          final sc = SecurityContext();
          //file is the path of certificate
          sc.setTrustedCertificatesBytes(certificateBytes.buffer.asUint8List());

          final httpClient = HttpClient(context: sc);
          httpClient.badCertificateCallback = (X509Certificate cert, String host, int port) {
            return cert.pem == certificate;
          };
          return httpClient;
        };
      } catch (e) {
        Log.i("No certificates attached in Dio Client");
      }
    });
  }

  Future<Response<dynamic>> _retry({required RequestOptions requestOptions, required String accessToken}) async {
    final options = Options(
      method: requestOptions.method,
      headers: requestOptions.headers,
    );

    if (requestOptions.data is Map) {
      requestOptions.data["access_token"] = accessToken;
    }
    return _dio
        .request<dynamic>(requestOptions.uri.toString(), data: requestOptions.data, queryParameters: requestOptions.queryParameters, options: options)
        .catchError((error) {
      if (error is DioError) {
        throw error;
      } else {
        throw error as Object;
      }
    });
  }

  static Dio get dio {
    return DioClient()._dio;
  }
}

class ResponseInterceptor extends Interceptor {
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final String url = "${response.realUri}";
    if (url.contains("launchpad-api")) {
      if (response.headers.map[Headers.contentTypeHeader]?.contains('application/json;charset=utf-8') == false) {
        if (response.data != null) {
          response.headers.map[Headers.contentTypeHeader] = [Headers.jsonContentType];
          response.data = json.decode(response.data as String);
        }
      }
    }
    super.onResponse(response, handler);
  }
}

class LoggingInterceptors extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final StringBuffer stringBuffer = StringBuffer();

    stringBuffer.write(" 🚀 REQUEST START\n\n");

    stringBuffer.write("${options.method.toUpperCase()} : METHOD\n\n");

    stringBuffer.write(" 🔗 URL : ${options.uri}\n\n");

    stringBuffer.write(" 🧬 HEADERS : \n");
    options.headers.forEach((k, v) => stringBuffer.write('$k: $v\n'));
    stringBuffer.write("\n\n");

    if (options.queryParameters.isNotEmpty) {
      stringBuffer.write("🧬 QUERY_PARAMETERS : \n");
      options.queryParameters.forEach((k, v) => stringBuffer.write('$k: $v\n'));
      stringBuffer.write("\n\n");
    }

    if (options.data != null) {
      stringBuffer.write(" 🧬 BODY : \n");
      stringBuffer.write(options.data);
      stringBuffer.write("\n\n");
    }

    stringBuffer.write("🚀 REQUEST END");

    Log.i(stringBuffer.toString());
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final StringBuffer stringBuffer = StringBuffer();

    stringBuffer.write("RESPONSE START\n\n");

    stringBuffer.write("STATUS CODE : ${response.statusCode}\n\n");

    stringBuffer.write("🔗 URL : ${response.realUri}\n\n");

    stringBuffer.write("HEADERS : \n");
    response.headers.forEach((k, v) => stringBuffer.write('$k: $v\n'));
    stringBuffer.write("\n\n");

    stringBuffer.write("RESPONSE : \n");
    stringBuffer.write("${response.data}\n\n");
    stringBuffer.write("RESPONSE END");

    Log.i(stringBuffer.toString());

    super.onResponse(response, handler);
  }

  @override
  void onError(DioError dioError, ErrorInterceptorHandler handler) {
    final StringBuffer stringBuffer = StringBuffer();

    stringBuffer.write(" ❌ ERROR START\n\n");

    stringBuffer.write(" ❌ ERROR MSG : ${dioError.message}\n\n");

    stringBuffer.write(" 🔗 URL : ${dioError.response?.realUri}\n\n");

    stringBuffer.write(" ❌ ERROR RESPONSE : ${dioError.response?.data}\n\n");

    stringBuffer.write(" ❌ ERROR END");

    Log.i(stringBuffer.toString());

    super.onError(dioError, handler);
  }
}

class AESInterceptor extends Interceptor {
  final AESUtil aesUtils;

  AESInterceptor(this.aesUtils);

  bool _requiresDecryption(String path) {
    // Define which endpoints require decryption
    const encryptedEndpoints = [
      "/get-open-timer-challenges-v2",
      "/get-expired-timer-challenges-v2",
      "/encrypted/company",
    ];
    return encryptedEndpoints.any((endpoint) => path.contains(endpoint));
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    try {
      // Assuming response is Base64-encoded encrypted string
      if (_requiresDecryption(response.requestOptions.path)) {
        if (response.data is String) {
          String encryptedData = response.data.toString();
          String decryptedData = aesUtils.decrypt(encryptedData, useSubdomainKey: response.requestOptions.path.contains("/encrypted/company"));
          response.data = jsonDecode(decryptedData); // Replace with decrypted JSON
        }
      }
    } catch (e) {
      Log.e("Decryption error: $e");
    }
    super.onResponse(response, handler);
  }
}
