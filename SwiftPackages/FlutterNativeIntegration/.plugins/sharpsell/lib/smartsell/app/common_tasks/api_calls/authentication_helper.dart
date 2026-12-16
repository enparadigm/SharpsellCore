import 'dart:collection';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:sharpsell/components/home_screen_shell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/login_helper.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/smartsell_app.dart';
import 'package:sharpsell/smartsell/features/notifications/mo_engage_notification.dart';
import 'package:sharpsell/smartsell/features/sdk/sdk_dialogs.dart';
import 'package:sharpsell/smartsell/models/network/ErrorResponse.dart';
import 'package:sharpsell/smartsell/models/network/api_response.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:sharpsell/string_constants.dart';

class AuthenticationHelper {
  static Future<bool> checkInternet() async {
    final connectivity = await Connectivity().checkConnectivity();
    if (connectivity != ConnectivityResult.none) return true;
    return false;
  }

  static Future<ApiResponse<LoginResponseNew, ErrorResponse>> doLogin({
    required BuildContext context,
    required String loginType,
    required Map<String, dynamic> loginParams,
  }) async {
    loginParams.addAll({RestClient.propLoginType: "2"});
    HomeScreenShell.sendLogs("API CALL STARTED ", "LOGIN");
    final Future<ApiResponse<LoginResponseNew, ErrorResponse>> loginStatus =
        SharpsellApiService().restClient.doLogin(loginParams).then((value) async {
      if (value.success) {
        HomeScreenShell.sendLogs("API CALL FINISHED ", "LOGIN");
        String allowedLogin = (value.data!.user.userMetaData?["allowed_login"] ?? "").toString();
        if (allowedLogin.isNotEmpty) {
          if (!allowedLogin.split(",").contains(loginType)) {
            String message = SharpsellPreference().getCompanyInfo()?.templates?.invalidCategoryLoginResponse ?? "";
            CircularLoader.hide();
            return ApiResponse<LoginResponseNew, ErrorResponse>.error(
              errorMessage: message.isNotEmpty ? message : "User not registered in this group. Try with another category. If the problem persists.",
            );
          }
        }

        HomeScreenShell.sendLogs("API CALL FINISHED ", "LOGIN");
        //Add actual response
        SharpsellPreference().setLoginNewResponse(value.data!,setLoginTime: true);


        // Replace the user data, set signature and download icons
        HomeScreenShell.sendLogs("DOWNLOADING ICONS STARTED", "LOGIN");
        updateLoginResponseAndDownloadIcons(value);
        HomeScreenShell.sendLogs("DOWNLOADING ICONS FINISHED", "LOGIN");
        // Setting MoEngage for notification
        SharpsellMoEngageNotification().initialise();

        _sendLoginEvent(
          userId: value.data?.user.id ?? "",
          loginType: loginType,
        );
        return ApiResponse<LoginResponseNew, ErrorResponse>.success(
          response: value,
        );
      } else {
        CircularLoader.hide();
        return ApiResponse<LoginResponseNew, ErrorResponse>.error(
          errorMessage: value.message,
        );
      }
    }).onError((error, stacktrace) {
      Log.e("Sharpsell - Login validation failed", error, stacktrace);
      if (error is DioError && (error.response?.statusCode == 504) && error.response?.data != null) {
        Log.e("Sharpsell - Server time out. ${error.response?.statusMessage}");
        showLoginFailedDialog(
          context: context,
          onClickOk: () {},
        );
        return ApiResponse<LoginResponseNew, ErrorResponse>.error();
      } else if (error is DioError && error.response?.data != null) {
        final ErrorResponse eRes = ErrorResponse.fromJson(
          error.response?.data as Map<String, dynamic>,
        );
        return ApiResponse<LoginResponseNew, ErrorResponse>.error(
          code: error.response!.statusCode ?? 401,
          errorResponse: eRes,
        );
      } else {
        return ApiResponse<LoginResponseNew, ErrorResponse>.error();
      }
    });
    return loginStatus;
  }

  static Future<void> doSDKLogin({
    required Map<String, dynamic>? userData,
    required Function(LoginResponseData) onSuccess,
    required Function(dynamic error, StackTrace? stackTrace) onFailure,
  }) async {
    final Config? config = SharpsellPreference().getConfig();
    if (config == null) return onFailure("Config data is empty", null);

    Map<String, dynamic> apiBody = {
      RestClient.propLoginType: SharpsellStringConstants.sdkLoginType,
      RestClient.userDetails: userData?["user_details"],
      RestClient.propClientData: userData?["client_data"],
    };
    SharpsellApiService()
        .restClient
        .doSDKLogin(apiBody, sharpsellApikey: config.sharpsellAPIKey, userUniqueId: config.userUniqueId)
        .then((loginResponse) async {
      if (loginResponse.success) {
        //todo - No group id is availble in core service - check with jay and sumit
        // await analytics.setUserProperty(
        //   name: 'user_group_id',
        //   value: SmartsellPref().getUserGroupId(),
        // );

        SharpsellPreference().setClientDataJson(
            userData?["client_data"] as Map<String, dynamic>? ?? {});
        //Add actual response
        SharpsellPreference().setLoginNewResponse(loginResponse.data!,setLoginTime: true);

        // Replace the user data, set signature and download icons
        updateLoginResponseAndDownloadIcons(loginResponse);

        _sendLoginEvent(userId: loginResponse.data?.user.id ?? "", loginType: SharpsellStringConstants.sdkLoginType);

        onSuccess(loginResponse.data!);
      } else {
        onFailure("SDK Login Failed", null);
      }
    }).onError((error, stacktrace) {
      Log.e("Sharpsell - SDK Login validation failed", error, stacktrace);
      if (error is DioError && error.response?.data != null) {
        final ErrorResponse eRes = ErrorResponse.fromJson(
          error.response?.data as Map<String, dynamic>,
        );
        Log.e("Sharpsell - SDK Login validation failed and status code is ${error.response?.statusCode}", error, stacktrace);
        onFailure(eRes, stacktrace);
      } else {
        onFailure("SDK Login Failed", stacktrace);
      }
    });
  }

  static Future<ApiResponse<LoginResponseNew, ErrorResponse>> doCustomLogin({
    required BuildContext context,
    required String loginType,
    required Map<String, dynamic> loginParams,
  }) async {
    loginParams.addAll({RestClient.propLoginType: loginType.toString().split('.').last});
    final Future<ApiResponse<LoginResponseNew, ErrorResponse>> loginStatus =
        SharpsellApiService().restClient.doCustomLogin(loginParams).then((value) async {
      if (value.success) {
        // Add actual response
        SharpsellPreference().setLoginNewResponse(value.data!,setLoginTime: true);
        // Adding client meta data to the local data if available
        // Handling clientMetaData here to make sure, in login analytic event the data is sent properly. It will avoid sending the wrong local data
        if (value.data?.clientMetaData != null && value.data != null){
          SharpsellPreference().setClientDataJson(value.data!.clientMetaData!);
        }
        // Replace the user data, set signature and download icons
        updateLoginResponseAndDownloadIcons(value).then((_){
          // Adding the send event after updating login response after the updateLoginResponseAndDownloadIcons function
          _sendLoginEvent(userId: value.data?.user.id ?? "", loginType: loginType);
        });
        // Setting MoEngage for notification
        SharpsellMoEngageNotification().initialise();

        return ApiResponse<LoginResponseNew, ErrorResponse>.success(response: value);
      } else {
        CircularLoader.hide();
        return ApiResponse<LoginResponseNew, ErrorResponse>.error(errorMessage: value.message);
      }
    }).onError((error, stacktrace) {
      Log.e("Sharpsell - Login validation failed", error, stacktrace);
      CircularLoader.hide();
      if (error is DioError && (error.response?.statusCode == 504) && error.response?.data != null) {
        Log.e("Sharpsell - Server time out. ${error.response?.statusMessage}");
        showLoginFailedDialog(
          context: context,
          errorTitle: "Server timed out",
          errorMessage: error.response?.statusMessage ?? "Please try to login manually",
          onClickOk: () {},
        );
        return ApiResponse<LoginResponseNew, ErrorResponse>.error();
      } else if (error is DioError && error.response?.data != null) {
        final ErrorResponse eRes = ErrorResponse.fromJson(
          error.response?.data as Map<String, dynamic>,
        );
        return ApiResponse<LoginResponseNew, ErrorResponse>.error(
          code: error.response!.statusCode ?? 401,
          errorResponse: eRes,
        );
      } else {
        return ApiResponse<LoginResponseNew, ErrorResponse>.error();
      }
    });
    return loginStatus;
  }

  static Future<void> updateLoginResponseAndDownloadIcons(LoginResponseNew value) async {
    final LoginResponseData? modifiedRes = await LoginHelper.modifyLoginResponseAndDownloadIcons(
      loginResponse: value.data!,
      isDownloadIcon: true,
    );
    if (modifiedRes != null) {
      Log.i("Sharpsell - Login response modified - $modifiedRes");
      //Update modified response if the response is not null
      SharpsellPreference().setLoginNewResponse(modifiedRes);
    }

    // todo - enable analytics - core service
    Analytics().addId(modifiedRes);
  }

  static void _sendLoginEvent({required String userId, required String loginType}) {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyLoginType] = loginType;
    eventProperty[Analytics.propertyUserId] = userId;
    Analytics().sendEvent(Analytics.eventLogin, eventProperty);
    sharpSellEventBus.fire(OnLogin());
  }
}
