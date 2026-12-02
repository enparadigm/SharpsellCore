import 'dart:async';

import 'package:dio/dio.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/api_calls/authentication_helper.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/extensions/html_mobile.dart'
    if (dart.library.js) 'dart:html' as html;
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/models/network/ErrorResponse.dart';
import 'package:sharpsell/smartsell/models/network/company_response.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';
import 'package:sharpsell/smartsell/models/network/otp_response.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:universal_platform/universal_platform.dart';

class LoginViewModel {
  //region Property Declaration
  String loginType;
  late final int otpLength;
  final RestClient api;
  final SharpsellPreference pref;
  ValueNotifier<List<Country>> countryList = ValueNotifier([]);
  ValueNotifier<Country?> selectedCountry = ValueNotifier(null);
  ValueNotifier<Map<String, String>?> selectedCategory = ValueNotifier(null);
  ValueNotifier<bool> enableMobileLoginButton = ValueNotifier(false);
  ValueNotifier<bool> enableNextButton = ValueNotifier(false);
  ValueNotifier<bool> enableEmailLoginButton = ValueNotifier(false);
  ValueNotifier<bool> enableUserPassLoginButton = ValueNotifier(false);
  String inputMobileNumber = "";
  String inputEmail = "";
  String inputUsername = "";
  String inputPassword = "";
  String encryptedClientData = "";
  String pageId = "";
  String? welcomeMessage;

  List<AppLogin> appLogins = [];
  AppLogin? selectedLogin;
  //endregion Property Declaration

  //region Initialization Declaration
  LoginViewModel({
    required this.loginType,
    required this.api,
    required this.pref,
    this.encryptedClientData = "",
    this.pageId = "",
  }) {
    final CompanyInfo? companyInfo = SharpsellPreference().getCompanyInfo();
    if (companyInfo?.appLogin.isNotEmpty ?? false) {
      setAppLogins(companyInfo!.appLogin,
          welcomeMessage: companyInfo.welcomeMessage);
    }
  }

  //endregion Initialization Declaration

  //region Functions Declaration
  bool isMobileLogin() =>
      selectedLogin?.loginIdentifier ==
      SharpsellStringConstants.phoneLoginIdentifier;

  bool isEmailLogin() =>
      selectedLogin?.loginIdentifier ==
      SharpsellStringConstants.emailLoginIdentifier;

  bool isSsoLogin() =>
      selectedLogin?.loginType == SharpsellStringConstants.ssoLoginType;

  bool isUserPassLogin() =>
      selectedLogin?.loginType ==
      SharpsellStringConstants
          .usernameLoginType; //TODO-NK: need to verify this later

  bool hasDefaultLoginView() => appLogins.any((element) => element.isDefault);

  void setAppLogins(List<AppLogin> appLogin,
      {required String? welcomeMessage}) {
    appLogins.clear();
    // Filter enabled logins and deduplicate by loginType (keep first occurrence)
    // Use Map.putIfAbsent to guarantee uniqueness - only first occurrence of each loginType is kept
    final loginTypeMap = <String, AppLogin>{};
    for (final login in appLogin) {
      if (login.isEnable) {
        loginTypeMap.putIfAbsent(login.loginType, () => login);
      }
    }
    // Convert map values to list - this guarantees no duplicates by loginType
    appLogins.addAll(loginTypeMap.values.toList());

    final List<AppLogin> filteredLogins =
        appLogins.where((element) => element.loginType == loginType).toList();
    selectedLogin = filteredLogins.isNotEmpty ? filteredLogins.first : null;
    if (selectedLogin == null &&
        loginType == SharpsellStringConstants.defaultLoginType &&
        hasDefaultLoginView()) {
      selectedLogin ??=
          appLogins.where((element) => element.isDefault).toList().first;
    }
    this.welcomeMessage = welcomeMessage;
    if (isMobileLogin()) {
      //TODO-NK: need to verify this later
      loadCountries();
    }
  }

  void loadDefaultCountry() {
    final Country defaultCountry = Country(
      id: 98,
      shortName: "IN",
      name: "India",
      code: "+91",
      max: 10,
      min: 10,
      status: 1,
    );
    updateSelectedCountry(defaultCountry);
  }

  void loadCountries() {
    api.getCountries().then((countryResponse) {
      countryList.value = countryResponse;
      if (countryResponse.isNotEmpty) {
        updateSelectedCountry(countryResponse[0]);
      }
    }).catchError((error) {});
  }

  void updateSelectedCountry(Country? country) {
    selectedCountry.value = country;
    toggleMobileLoginButton();
  }

  void updateSelectedCategory(Map<String, String>? category) {
    selectedCategory.value = category;
    // toggleMobileLoginButton();
  }

  void updateMobileNumber(String mobileNumber) {
    inputMobileNumber = mobileNumber;
    toggleMobileLoginButton();
  }

  void updateEmail(String email, {bool validateEmail = true}) {
    inputEmail = email;
    toggleEmailLoginButton(validateEmail: validateEmail);
  }

  void updateUsername(String username) {
    inputUsername = username;
    toggleUserPassLoginButton();
    toggleNextButton(inputUsername.isNotEmpty);
  }

  void updatePassword(String password) {
    inputPassword = password;
    toggleUserPassLoginButton();
  }

  void toggleMobileLoginButton() {
    bool enable = false;
    final Country? country = selectedCountry.value;
    if (country != null && inputMobileNumber.isNotEmpty) {
      final int mobileNumberLength = inputMobileNumber.length;
      enable = mobileNumberLength >= country.min &&
          mobileNumberLength <= country.max;
    }
    enableMobileLoginButton.value = enable;
  }

  void toggleEmailLoginButton({bool validateEmail = true}) {
    enableEmailLoginButton.value = validateEmail
        ? EmailValidator.validate(inputEmail)
        : inputEmail.isNotEmpty;
  }

  void toggleNextButton(bool enabled) {
    enableNextButton.value = enabled;
  }

  void toggleUserPassLoginButton() {
    enableUserPassLoginButton.value =
        inputUsername.isNotEmpty && inputPassword.isNotEmpty;
  }

  Future<void> initiateSsoLogin(BuildContext context) async {
    final Config? config = SharpsellPreference().getConfig();
    String ssoUrl =
        "${config?.baseUrl}${RestClient.coreService}sso/login?type=2";
    if (UniversalPlatform.isWeb) {
      if (kDebugMode) {
        ssoUrl =
            "${config?.baseUrl}${RestClient.coreService}sso/login?type=2&debug=1";
      }
      html.window.location.href = ssoUrl;
    } else {
      if (UniversalPlatform.isAndroid) {
        final result = await FlutterWebAuth2.authenticate(
          url: ssoUrl,
          callbackUrlScheme: "https",
        );
        RouterCommands.pushToURL(
          context: context,
          url: result.replaceAll("sharpsell://", "https://"),
          widgetName: "Login",
        );

        return;
      } else {
        String platform = "iOS";
        try {
          final result = await FlutterWebAuth2.authenticate(
            url: ssoUrl + "&platform=$platform",
            callbackUrlScheme: "sharpsell",
          );

          RouterCommands.pushToURL(
            context: context,
            url: result.replaceAll("sharpsell://", "https://"),
            widgetName: "Login",
          );
        } on PlatformException catch (e) {
          print(e);
        }
      }
    }
  }

  List<AppLogin> getLoginTypes() {
    List<AppLogin> appLogins = [];
    final CompanyInfo? companyInfo = SharpsellPreference().getCompanyInfo();
    if (companyInfo == null) {
      return appLogins;
    }

    appLogins =
        companyInfo.appLogin.where((element) => element.isEnable).toList();

    return appLogins;
  }

  //endregion Functions Declaration

  //region API Calls

  /// Unified OTP initiation method that handles all login identifier types.
  /// Automatically determines the identifier type from [selectedLogin?.loginIdentifier]
  /// and builds the appropriate payload.
  ///
  /// Supported identifiers:
  /// - `phone` → sends `phone` field
  /// - `email` → sends `email` field
  /// - `external_unique_id` → sends `username` field
  Future<ApiResponse<OtpResponse, OtpResponse>> initiateOtp([
    Map<String, dynamic>? payload,
  ]) async {
    final bool isConnected = await AuthenticationHelper.checkInternet();
    if (!isConnected) {
      return Future.value(
        ApiResponse<OtpResponse, OtpResponse>.error(
          errorMessage: "Please verify your internet connection and try again",
        ),
      );
    }

    // Build payload based on login identifier type
    final String? loginIdentifier = selectedLogin?.loginIdentifier;
    final Map<String, dynamic> payloadData = {
      "login_type": loginType,
      "type": "2",
    };

    // Add identifier field based on login type
    switch (loginIdentifier) {
      case SharpsellStringConstants.phoneLoginIdentifier:
        payloadData["phone"] = inputMobileNumber;
        // Validate country selection for phone login
        if (selectedCountry.value == null) {
          return Future.value(
              ApiResponse<OtpResponse, OtpResponse>.error());
        }
        break;
      case SharpsellStringConstants.emailLoginIdentifier:
        payloadData["email"] = inputEmail.toLowerCase();
        break;
      case SharpsellStringConstants.externalUniqueIdLoginIdentifier:
        payloadData["username"] = inputEmail;
        break;
      default:
        break;
    }

    // Merge custom payload if provided
    if (payload != null) {
      payloadData.addAll(payload);
    }

    // Call getOtp API
    return SharpsellApiService().restClient.getOtp(payloadData).then((value) {
      if (value.success != null ? value.success! : true) {
        return ApiResponse<OtpResponse, OtpResponse>.success(
            response: value);
      } else {
        return ApiResponse<OtpResponse, OtpResponse>.error(
          code: 404,
          errorResponse: value,
        );
      }
    }).catchError((error) {
      if (error is DioException && (error.response?.statusCode == 504) ||
          error == DioExceptionType.connectionTimeout) {
        return ApiResponse<OtpResponse, OtpResponse>.error(code: 504);
      } else if (error is DioException && error.response?.data != null) {
        final OtpResponse eRes = OtpResponse.fromJson(
          error.response?.data,
        );
        return ApiResponse<OtpResponse, OtpResponse>.error(
          code: error.response?.statusCode ?? 404,
          errorResponse: eRes,
        );
      } else {
        return ApiResponse<OtpResponse, OtpResponse>.error();
      }
    });
  }

  /// @deprecated Use [initiateOtp] instead.
  /// Kept for backward compatibility with existing code.
  Future<ApiResponse<OtpResponse, OtpResponse>> initiateMobileOtp([
    Map<String, dynamic>? payload,
  ]) =>
      initiateOtp(payload);

  /// @deprecated Use [initiateOtp] instead.
  /// Kept for backward compatibility with existing code.
  Future<ApiResponse<OtpResponse, OtpResponse>> initiateEmailOtp([
    Map<String, dynamic>? payload,
  ]) =>
      initiateOtp(payload);

  /// @deprecated Use [initiateOtp] instead.
  /// Kept for backward compatibility with existing code.
  Future<ApiResponse<OtpResponse, OtpResponse>> initiateUsernameOtp([
    Map<String, dynamic>? payload,
  ]) =>
      initiateOtp(payload);

  Future<ApiResponse<LoginResponseNew, ErrorResponse>> doSSOLogin(
      BuildContext context, String accessToken) {
    return AuthenticationHelper.doLogin(
      context: context,
      loginType: SharpsellStringConstants.ssoLoginType,
      loginParams: {RestClient.propToken: accessToken},
    );
  }

  Future<ApiResponse<LoginResponseNew, ErrorResponse>> doCustomLogin(
    BuildContext context, {
    Map<String, dynamic>? clientDataJson,
    required String loginType,
  }) async {
    return AuthenticationHelper.doCustomLogin(
      context: context,
      loginType: loginType,
      loginParams: {
        RestClient.propClientData: clientDataJson,
      },
    );
  }

  Future<ApiResponse<LoginResponseNew, ErrorResponse>> doUserPassLogin(
    BuildContext context,
  ) async {
    if (inputUsername.isNotEmpty && inputPassword.isNotEmpty) {
      return AuthenticationHelper.doCustomLogin(
        context: context,
        loginType: SharpsellStringConstants.usernameLoginType,
        loginParams: selectedCategory.value != null
            ? {
                "client_data": {
                  "username": inputUsername,
                  "password": inputPassword,
                  "category_id": selectedCategory.value!['id'],
                },
              }
            : {
                "client_data": {
                  "username": inputUsername,
                  "password": inputPassword,
                },
              },
      );
    } else {
      return Future.value(
        ApiResponse<LoginResponseNew, ErrorResponse>.error(
          errorMessage: "Please verify your internet connection and try again",
        ),
      );
    }
  }

  Future<ApiResponse<LoginResponseNew, ErrorResponse>> doLogin(
    BuildContext context, {
    required String loginType,
    required Map<String, dynamic> loginParams,
  }) async {
    return AuthenticationHelper.doLogin(
      context: context,
      loginType: loginType,
      loginParams: loginParams,
    );
  }
//endregion API Calls
}
