import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/api_calls/authentication_helper.dart';
import 'package:sharpsell/smartsell/app/common_tasks/api_calls/get_company_details.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/login_helper.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/notifications/upload_fcm_token.dart';
import 'package:sharpsell/smartsell/models/network/ErrorResponse.dart';
import 'package:sharpsell/smartsell/models/network/company_response.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/util/sentry_monitring.dart';

class SdkLogin {
  static final SdkLogin _singleton = SdkLogin._internal();
  final BehaviorSubject<ApiResponse<LoginResponseData, MsgResponse>>
      _apiLister = BehaviorSubject();

  factory SdkLogin() {
    return _singleton;
  }

  SdkLogin._internal();

  Future<void> start(String? initData) async {
    /*Manually creating SmartsellPref and ApiService instead of getting it from context providers
    * because this method can be called before the providers are setup
    * */

    ///Algorithm for SDK login
    /// 1. Set the base URL in _configure function in sharpsell.dart
    /// 2. Call Company Details API and update theme.
    /// 3. Update Poster url in Config data which is set on the pref
    /// 4. Call Login API using API key and User Unique ID which client sent
    /// 5. Update api listener value based on response

    Log.i("Sharpsell - SDK Log in...");

    _apiLister.add(ApiResponse.start());
    GetCompanyDetails.run(
      context: null,
      onSuccess: (CompanyResponse response) {
        SharpsellPreference().setCompanyInfo(response.data);
        SharpsellPreference().setIsScreenshotEnabled(response.data.global.isScreenshotEnabled);
        if (response.data.branding != null) {
          GetCompanyDetails.verifyAndDownloadFonts(response.data.branding!);
        }

        ///Check SDK Login is enabled for the company, if not block sdk login
        bool isSDKLoginEnabled = false;
        for (final appLogin in response.data.appLogin) {
          if (appLogin.loginType == "sdk" && appLogin.isEnable) {
            isSDKLoginEnabled = true;
            break;
          }
        }
        if (!isSDKLoginEnabled) {
          final MsgResponse errResponse = MsgResponse(
            code: 401,
            title: "SDK Login is not enabled.",
            message: "Please contact admin to enable SDK login",
          );
          _apiLister.add(ApiResponse.error(code: 401, errorResponse: errResponse));
          return;
        }

        ///Update Post URL on the config which is available in preference
        LoginHelper.updatePosterURLOnAppConfig(posterUrl: response.data.global.posterUrl);

        ///Login to SDK
        final LoginResponseData? loginResponse = SharpsellPreference().getLoginNewData();
        if (loginResponse != null) {
          /*If user already logged in, just send a success response*/
          Log.i("Sharpsell - SDK LoginResponse $loginResponse");
          UploadFcmTokenAndDeviceDetails.upload();
          Analytics().addId(loginResponse);
          _apiLister.add(ApiResponse.success(response: loginResponse));
          //Setting User id for sentry
          SentryService().setUser(userId: loginResponse.user.id);
        } else {
          /*If user is not logged, call the login API*/
          Log.i("Sharpsell - Calling SDK Login");

          Map<String, dynamic>? userData;

          try {
            userData = (initData != null && initData.isNotEmpty)
                ? jsonDecode(initData!) as Map<String, dynamic>
                : null;
          } catch (e) {
            Log.e("Json Parsing failed of user data passing null value to api");
            Log.e(e);
          }

          AuthenticationHelper.doSDKLogin(
            userData: userData,
            onSuccess: (loginResponseData) {
              Log.i("Sharpsell SDK Login Success");
              _apiLister.add(ApiResponse.success(response: loginResponseData));
            },
            onFailure: (error, stacktrace) {
              Log.e("Sharpsell SDK Login Failed", error, stacktrace);
              if (error is ErrorResponse) {
                final MsgResponse errResponse = MsgResponse(
                    code: 401,
                    title: "Failed to login",
                    message: error.message);
                _apiLister.add(
                    ApiResponse.error(code: 401, errorResponse: errResponse));
              } else if (error is DioError) {
                if (error.response?.statusCode == 500) {
                  _apiLister.add(ApiResponse.error(
                      code: 500,
                      errorMessage:
                          "No users found with given user details. Send proper user details to proceed"));
                }
              } else {
                _apiLister.add(ApiResponse.error());
              }
            },
          ).onError((error, stackTrace) {
            if (error is DioError && error.response?.data != null) {
              final ErrorResponse eRes = ErrorResponse.fromJson(
                error.response?.data as Map<String, dynamic>,
              );
              final MsgResponse errResponse = MsgResponse(
                code: 401,
                title: "Oh Snap",
                message: eRes.message,
              );
              Log.e(
                  "Sharpsell - SDK Login validation failed and status code is ${error.response?.statusCode}",
                  error,
                  stackTrace);
              _apiLister.add(
                  ApiResponse.error(code: 401, errorResponse: errResponse));
              return null;
            }
          });
        }
      },
      onFailure: (String error) {
        final MsgResponse errResponse = MsgResponse(
          code: 401,
          title: "Oh Snap",
          message: error,
        );
        _apiLister
            .add(ApiResponse.error(code: 401, errorResponse: errResponse));
      },
    );
  }

  bool isInErrorState() {
    if (_apiLister.hasValue) {
      return _apiLister.value.state == ApiState.error;
    } else {
      return true;
    }
  }

  BehaviorSubject<ApiResponse<LoginResponseData, MsgResponse>> get apiLister =>
      _apiLister;
}
