import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';

part 'config.g.dart';

@JsonSerializable()
class Config {
  static const String _envDev = 'dev';
  static const String _envUat = 'uat';
  static const String _envProd = 'prod';
  static const bool showConfigSelector =
      bool.fromEnvironment('showConfigSelector');

  @JsonKey(name: "env", defaultValue: "")
  final String env;
  @JsonKey(name: "base_url")
  final String baseUrl;
  @JsonKey(name: "sharpsell_api_key", defaultValue: "")
  final String sharpsellAPIKey;
  @JsonKey(name: "poster_url", defaultValue: "")
  final String posterUrl;

  /*below field are only required when the project is used as a SDK,
  * it can empty otherwise.
  * If these fields are not set properly for a SDK implementation, the app won't
  * get any user/company details and will fail to login.*/
  @JsonKey(name: "user_unique_id", defaultValue: "")
  final String userUniqueId;
  @JsonKey(name: "country_code", defaultValue: "")
  final String countryCode;
  @JsonKey(name: "fcm_token", defaultValue: "")
  final String fcmToken;
  @JsonKey(name: "add_firebase", defaultValue: true)
  final bool addFirebase;

  Config({
    required this.baseUrl,
    this.env = "",
    this.sharpsellAPIKey = "",
    this.userUniqueId = "",
    this.countryCode = "",
    this.fcmToken = "",
    this.posterUrl = "",
    this.addFirebase = true,
  });

  Config.app({
    required String env,
    required String baseUrl,
  }) : this(
          env: env,
          baseUrl: baseUrl,
        );

  // static List<Config> preDefinedConfigs = [
  //   Config.app(
  //     env: _envDev,
  //     baseUrl: 'https://dev.enparadigm.com/smartsell-core-api/public/index.php/v2/',
  //   ),
  //   Config.app(
  //     env: _envUat,
  //     baseUrl: 'https://smartselluat.enparadigmtech.com/smartsell-api/public/index.php/v2/',
  //   ),
  //   Config.app(
  //     env: _envProd,
  //     baseUrl: 'https://smartsell.enparadigmtech.com/smartsell-api/public/index.php/v2/',
  //   ),
  // ];

  factory Config.fromJson(Map<String, dynamic> json) => _$ConfigFromJson(json);

  Map<String, dynamic> toJson() => _$ConfigToJson(this);

  @override
  String toString() => json.encode(toJson());

  factory Config.fromString(String config) =>
      Config.fromJson(json.decode(config) as Map<String, dynamic>);

  /*To check if the cofig object has changed. Used in Smartsell.initialize().
  * Whenever the config object changes, delete all data from db and shared pref
  * and call the login API again.
  * */

  bool isEqualTo(Config? oldConfig) {
    if (oldConfig != null && showConfigSelector) {
      return true;
    }
    return this == oldConfig;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Config &&
          runtimeType == other.runtimeType &&
          env == other.env &&
          baseUrl == other.baseUrl &&
          userUniqueId == other.userUniqueId &&
          countryCode == other.countryCode &&
          sharpsellAPIKey == other.sharpsellAPIKey &&
          fcmToken == other.fcmToken &&
          posterUrl == other.posterUrl &&
          addFirebase == other.addFirebase;

  @override
  int get hashCode =>
      env.hashCode ^
      baseUrl.hashCode ^
      userUniqueId.hashCode ^
      countryCode.hashCode ^
      sharpsellAPIKey.hashCode ^
      fcmToken.hashCode ^
      posterUrl.hashCode ^
      addFirebase.hashCode;

  static bool get isSdk {
    return SharpsellPreference().getIsSdkLogin;
  }

  static bool isPluginEnabled({required String pluginName}) {
    final LoginResponseData? loginResponse =
        SharpsellPreference().getLoginNewData();
    if (loginResponse != null) {
      final List<ActivePlugin?> activePluginList = loginResponse.activePlugins;
      bool isGivenPluginEnabled = false;
      for (final plugin in activePluginList) {
        if (plugin != null) {
          if (plugin.name == pluginName) {
            return isGivenPluginEnabled = plugin.isEnabled;
          }
        }
      }
      return isGivenPluginEnabled;
    } else {
      Log.e("Sharpsell - Login Response is null on $pluginName check");
      return false;
    }
  }

  String getBaseUrlName() {
    if (env == _envProd) {
      return '';
    }
    return env;
  }
}
