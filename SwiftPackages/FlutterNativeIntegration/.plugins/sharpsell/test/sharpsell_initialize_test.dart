import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/smartsell_app.dart';

const String _baseUrl = 'https://qa-automation-dev.sharpselltech.com';
const String _companyCode = 'qa-automation';
const String _userUniqueId = 'not.interested';
const String _sharpsellApiKey = 'sharpsell-sdk-XOXO-33jm828qIjh9nso02a1BXpjIuM23R3YW';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  /// The first [Sharpsell.initialize] parses JSON before startup is marked
  /// complete. A broken payload must throw so a later valid call can still
  /// start the SDK.
  test('malformed init JSON fails before startup is marked complete', () {
    expect(
      () => Sharpsell().initialize(initData: '{', isFromSDK: false),
      throwsA(isA<FormatException>()),
    );
  });

  group('getBaseUrlFrom', () {
    /// A non-empty [baseUrl] is the host the SDK should call. Company code
    /// must not replace it.
    test('keeps an explicit base url', () {
      expect(
        getBaseUrlFrom(
          companyCode: _companyCode,
          baseUrl: _baseUrl,
        ),
        _baseUrl,
      );
    });

    /// Standalone builds often omit [baseUrl]. The host is then
    /// `https://{companyCode}.enparadigmtech.com`, including when the value
    /// is an empty string.
    test('builds the company host when base url is missing or blank', () {
      expect(
        getBaseUrlFrom(companyCode: _companyCode),
        'https://$_companyCode.enparadigmtech.com',
      );
      expect(
        getBaseUrlFrom(companyCode: _companyCode, baseUrl: ''),
        'https://$_companyCode.enparadigmtech.com',
      );
    });
  });

  group('Sharpsell.initialize', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await SharpsellPreference().init();
      SharpsellPreference().setIsSdkLogin(isSdk: false);
    });

    /// App startup persists base URL and FCM token. API key and user id in
    /// the payload are SDK-only, so the stored config leaves them empty and
    /// does not flag an SDK login.
    test('stores app config and leaves sdk credentials empty', () async {
      await _initialize({
        'company_code': _companyCode,
        'base_url': _baseUrl,
        'fcm_token': 'fcm-1',
        'sharpsell_api_key': _sharpsellApiKey,
        'user_unique_id': _userUniqueId,
      });

      final Config config = SharpsellPreference().getConfig()!;
      expect(config.baseUrl, _baseUrl);
      expect(config.fcmToken, 'fcm-1');
      expect(config.sharpsellAPIKey, isEmpty);
      expect(config.userUniqueId, isEmpty);
      expect(SharpsellPreference().getIsSdkLogin, isFalse);
    });

    /// A blank `base_url` with a company code still produces a usable host
    /// and that host is what gets stored.
    test('derives the base url from company code', () async {
      await _initialize({'company_code': _companyCode, 'base_url': ''});

      expect(
        SharpsellPreference().getConfig()!.baseUrl,
        'https://$_companyCode.enparadigmtech.com',
      );
    });

    /// Company code is required for the app flow. Without it, nothing is
    /// stored, and [Sharpsell.open] refuses to build the app.
    test('leaves config unset when company code is missing', () async {
      await _initialize({'base_url': _baseUrl});

      expect(SharpsellPreference().getConfig(), isNull);
      expect(
        () => Sharpsell().open(),
        throwsA(
          isA<Exception>().having(
            (Exception error) => error.toString(),
            'message',
            contains('SDK has not been initialized'),
          ),
        ),
      );
    });

    /// A later payload with no `company_code` must not replace a config that
    /// was already saved for qa-automation.
    test('does not replace config when company code is absent', () async {
      await _initialize({
        'company_code': _companyCode,
        'base_url': _baseUrl,
      });

      await _initialize({
        'base_url': '$_baseUrl/replaced',
        'sharpsell_api_key': _sharpsellApiKey,
      });

      expect(SharpsellPreference().getConfig()!.baseUrl, _baseUrl);
    });

    /// An empty `company_code` still counts as present, so init keeps going.
    /// The explicit base URL is what gets stored.
    test('stores the given base url when company code is empty', () async {
      await _initialize({
        'company_code': '',
        'base_url': _baseUrl,
      });

      expect(SharpsellPreference().getConfig()!.baseUrl, _baseUrl);
    });

    /// SDK config requires a non-empty API key. A blank key throws before
    /// the qa-automation config is overwritten.
    test('throws when the sharpsell api key is empty', () async {
      await _initialize({
        'company_code': _companyCode,
        'base_url': _baseUrl,
        'sharpsell_api_key': _sharpsellApiKey,
        'user_unique_id': _userUniqueId,
      });
      SharpsellPreference().setIsSdkLogin(isSdk: true);

      expect(
        () => Sharpsell().configInitData({
          'base_url': _baseUrl,
          'sharpsell_api_key': '',
          'user_unique_id': _userUniqueId,
          'fcm_token': '',
        }),
        throwsA(
          isA<Exception>().having(
            (Exception error) => error.toString(),
            'message',
            contains('Sharpsell API Key is empty'),
          ),
        ),
      );
      expect(SharpsellPreference().getConfig()!.baseUrl, _baseUrl);
    });

    /// [Sharpsell.configInitData] rejects a trailing `/` and any capital
    /// letter before the config is saved.
    test('throws when the base url ends with a slash or has a capital letter', () async {
      await _initialize({
        'company_code': _companyCode,
        'base_url': _baseUrl,
      });

      expect(
        () => Sharpsell().configInitData({
          'base_url': '$_baseUrl/',
          'sharpsell_api_key': '',
          'user_unique_id': '',
          'fcm_token': '',
        }),
        throwsA(
          isA<FormatException>().having(
            (FormatException error) => error.message,
            'message',
            "Base url should not end with '/'",
          ),
        ),
      );
      expect(
        () => Sharpsell().configInitData({
          'base_url': 'https://qa-Automation-dev.sharpselltech.com',
          'sharpsell_api_key': '',
          'user_unique_id': '',
          'fcm_token': '',
        }),
        throwsA(
          isA<FormatException>().having(
            (FormatException error) => error.message,
            'message',
            'Base url should not contain capital letters',
          ),
        ),
      );
      expect(SharpsellPreference().getConfig()!.baseUrl, _baseUrl);
    });

    /// A base URL must start with `http`, must not end with `/`, and must not
    /// contain any capital letter. Each rejected value leaves the previous
    /// config in place.
    test('does not replace a valid config with an invalid base url', () async {
      await _initialize({
        'company_code': _companyCode,
        'base_url': _baseUrl,
      });

      for (final String baseUrl in [
        'qa-automation-dev.sharpselltech.com',
        'Https://qa-automation-dev.sharpselltech.com',
        'Htpps://qa-automation-dev.sharpselltech.com',
        '$_baseUrl/',
        'https://qa-Automation-dev.sharpselltech.com',
      ]) {
        await _initialize({
          'company_code': _companyCode,
          'base_url': baseUrl,
        });
        expect(SharpsellPreference().getConfig()!.baseUrl, _baseUrl);
      }
    });

    /// SDK init returns the base URL failure to the host instead of logging it
    /// and reporting success.
    test('sdk init throws when the base url ends with a slash', () async {
      await expectLater(
        _initialize(
          {
            'company_code': _companyCode,
            'base_url': '$_baseUrl/',
            'sharpsell_api_key': _sharpsellApiKey,
            'user_unique_id': _userUniqueId,
          },
          isFromSdk: true,
        ),
        throwsA(isA<FormatException>()),
      );
      expect(SharpsellPreference().getConfig(), isNull);
    });

    /// Once startup has completed, a later payload that is not valid JSON is
    /// swallowed. The config from the successful init is left unchanged.
    test('ignores a later malformed payload after a successful init', () async {
      await _initialize({
        'company_code': _companyCode,
        'base_url': _baseUrl,
      });

      await Sharpsell().initialize(initData: '{', isFromSDK: false);

      expect(
        SharpsellPreference().getConfig()!.baseUrl,
        _baseUrl,
      );
    });

    /// `isFromSDK` flags SDK login before field checks run. Missing
    /// `sharpsell_api_key` or `user_unique_id` fails the call, leaves the
    /// flag set, and writes no config.
    test('marks sdk login even when mandatory sdk fields are missing', () async {
      await expectLater(
        _initialize(
          {'company_code': _companyCode, 'base_url': _baseUrl},
          isFromSdk: true,
        ),
        throwsA(
          isA<Exception>().having(
            (Exception error) => error.toString(),
            'message',
            contains('mandatory fields'),
          ),
        ),
      );

      expect(SharpsellPreference().getIsSdkLogin, isTrue);
      expect(SharpsellPreference().getConfig(), isNull);
    });

    /// SDK init requires a non-empty API key and user id. Either one being
    /// blank throws and must not overwrite the config saved earlier.
    test('does not store sdk config when api key or user id is empty', () async {
      await _initialize({
        'company_code': _companyCode,
        'base_url': _baseUrl,
        'sharpsell_api_key': _sharpsellApiKey,
        'user_unique_id': _userUniqueId,
      });

      await expectLater(
        _initialize(
          {
            'company_code': _companyCode,
            'base_url': '$_baseUrl/replaced',
            'sharpsell_api_key': '',
            'user_unique_id': _userUniqueId,
          },
          isFromSdk: true,
        ),
        throwsA(
          isA<Exception>().having(
            (Exception error) => error.toString(),
            'message',
            contains('Sharpsell API Key is empty'),
          ),
        ),
      );
      expect(
        SharpsellPreference().getConfig()!.baseUrl,
        _baseUrl,
      );

      await expectLater(
        _initialize(
          {
            'company_code': _companyCode,
            'base_url': '$_baseUrl/replaced',
            'sharpsell_api_key': _sharpsellApiKey,
            'user_unique_id': '',
          },
          isFromSdk: true,
        ),
        throwsA(
          isA<Exception>().having(
            (Exception error) => error.toString(),
            'message',
            contains('User Unique id is empty'),
          ),
        ),
      );
      expect(
        SharpsellPreference().getConfig()!.baseUrl,
        _baseUrl,
      );
      expect(SharpsellPreference().getConfig()!.sharpsellAPIKey, isEmpty);
    });

    /// A complete SDK payload stores base URL, API key, user id, and FCM
    /// token, and marks the session as an SDK login.
    test('stores sdk credentials when mandatory fields are present', () async {
      await _initialize(
        {
          'company_code': _companyCode,
          'base_url': _baseUrl,
          'sharpsell_api_key': _sharpsellApiKey,
          'user_unique_id': _userUniqueId,
          'fcm_token': 'fcm-sdk',
        },
        isFromSdk: true,
      );

      final Config config = SharpsellPreference().getConfig()!;
      expect(config.baseUrl, _baseUrl);
      expect(config.sharpsellAPIKey, _sharpsellApiKey);
      expect(config.userUniqueId, _userUniqueId);
      expect(config.fcmToken, 'fcm-sdk');
      expect(SharpsellPreference().getIsSdkLogin, isTrue);
    });

    /// After a valid init, [Sharpsell.open] can build [SmartsellApp] for the
    /// requested route.
    test('open returns the app once config exists', () async {
      await _initialize({
        'company_code': _companyCode,
        'base_url': _baseUrl,
      });

      expect(await Sharpsell().open(route: '/home'), isA<SmartsellApp>());
    });
  });
}

/// Calls [Sharpsell.initialize] with [add_firebase] forced off so the test
/// does not touch Firebase.
Future<void> _initialize(
  Map<String, dynamic> data, {
  bool isFromSdk = false,
}) {
  return Sharpsell().initialize(
    initData: jsonEncode({...data, 'add_firebase': false}),
    isFromSDK: isFromSdk,
  );
}
