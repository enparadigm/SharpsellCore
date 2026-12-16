///todo - This file should be removed

// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:package_info_plus/package_info_plus.dart';
// import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
// import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
// import 'package:sharpsell/smartsell/models/network/network_models.dart';
// import 'package:universal_platform/universal_platform.dart';
//
// class FcmTopic {
//   static const _android = 'ANDROID';
//   static const _ios = 'IOS';
//   static const _allUsersAndroid = 'ANDROID_ALL_SMARTSELL_USER';
//   static const _allUsersIos = 'IOS_ALL_SMARTSELL_USER';
//   static const _androidVersion = 'ANDROID_V';
//   static const _iosVersion = 'IOS_V';
//   static const _companySuffix = '_CMP_';
//
//   static Future<void> subscribe() async {
//     // todo : fix for web
//     if (UniversalPlatform.isWeb) return;
//
//     _osFcmTopic();
//     _allUserFcmTopic();
//     await _appVersionFcmTopic();
//   }
//
//   static Future<void> unSubscribe() async {
//     // todo : fix for web
//     if (UniversalPlatform.isWeb) return;
//
//     final LoginResponse? response = SmartsellPref().getLoginData();
//     // login response call be null during unSubscribe if the logout is called multiple times
//     if (response != null) {
//       _osFcmTopic(unSubscribe: true);
//       _allUserFcmTopic(unSubscribe: true);
//       await _appVersionFcmTopic(unSubscribe: true);
//     }
//   }
//
//   static void _osFcmTopic({bool unSubscribe = false}) {
//     final os = (UniversalPlatform.isAndroid ? _android : _ios).withCmpSuffix();
//     if (unSubscribe) {
//       final LoginResponse? response = SmartsellPref().getLoginData();
//       if (response != null) {
//         _unSubscribe(os);
//       }
//     } else {
//       _subscribe(os);
//     }
//   }
//
//   static void _allUserFcmTopic({bool unSubscribe = false}) {
//     final allUsers =
//         (UniversalPlatform.isAndroid ? _allUsersAndroid : _allUsersIos).withCmpSuffix();
//     if (unSubscribe) {
//       _unSubscribe(allUsers);
//     } else {
//       _subscribe(allUsers);
//     }
//   }
//
//   static Future<void> _appVersionFcmTopic({bool unSubscribe = false}) async {
//     final PackageInfo packageInfo = await PackageInfo.fromPlatform();
//     final String currVersion = packageInfo.buildNumber;
//     final version = _getAppVersionFcmTopic(currVersion);
//     if (unSubscribe) {
//       _unSubscribe(version);
//     } else {
//       _subscribe(version);
//     }
//
//     /*Manually creating SmartsellPref insted of getting it from context providers
//     * because this method can be called before the providers are setup.
//     *
//     * It's called when unSubscribe is called during logout
//     * */
//     final SmartsellPref pref = SmartsellPref();
//     final String oldVersion = pref.getFcmTopicAppVersion();
//     if (currVersion != oldVersion) {
//       final version = _getAppVersionFcmTopic(oldVersion);
//       _unSubscribe(version);
//       pref.setFcmTopicAppVersion(currVersion);
//     }
//   }
//
//   static String _getAppVersionFcmTopic(String v) {
//     return (UniversalPlatform.isAndroid ? "$_androidVersion$v" : "$_iosVersion$v")
//         .withCmpSuffix();
//   }
//
//   static void _subscribe(String topic) {
//     try {
//       FirebaseMessaging.instance.subscribeToTopic(topic);
//       Log.i('notification => fcm topic subscribed : $topic');
//     } catch (e) {
//       Log.e('notification => fcm topic subscription failed $topic, $e');
//     }
//   }
//
//   static void _unSubscribe(String topic) {
//     try {
//       FirebaseMessaging.instance.unsubscribeFromTopic(topic);
//       Log.i('notification => fcm topic un-subscribed : $topic');
//     } catch (e) {
//       Log.e('notification => fcm topic un-subscription failed $topic, $e');
//     }
//   }
// }
//
// extension _CompanySuffix on String {
//   String withCmpSuffix() {
//     /*Manually creating SmartsellPref insted of getting it from context providers
//     * because this method can be called before the providers are setup.
//     *
//     * It's called when unSubscribe is called during logout
//     * */
//     final LoginResponse? response = SmartsellPref().getLoginData();
//     if (response != null) {
//       return '${this}${'${FcmTopic._companySuffix}${response.user.idCompany}'}';
//     } else {
//       throw Exception(
//         'Login response should not be null while subscibing to fcm topics',
//       );
//     }
//   }
// }
