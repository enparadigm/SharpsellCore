/// Unit + widget tests for [DeepLinking] (`deeplink_redirection.dart`).
///
/// Run:
/// ```bash
/// cd sharpsell && flutter test test/deeplink/deeplink_test.dart -r expanded
/// ```
///
/// Layout:
/// 1. Auth detection (A)
/// 2. Cleanse (C)
/// 3. Extract / stash (E, S)
/// 4. Lifecycle / query helpers (L, Q) + auth-path hygiene
/// 5. Skip-sync / plugin checks (R, P)
/// 6. deepLinkRedirection widget paths (D)
/// 7. AppLinks flows via mocktail on [DeepLinking.appLinks] (AL / LA)
/// 8. Plugin / MoEngage / YouTube (PL)
///
/// Uses mocktail against public [DeepLinking.appLinks] only — no production seams.
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/deeplink_redirection.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/standard_components/fullscreen_popup.dart';

import 'deeplink_test_utils.dart';

void main() => handleDeeplinkRedirection();

/// Registers and runs all [DeepLinking] / deeplink_redirection scenarios.
void handleDeeplinkRedirection() {
  tearDown(() {
    DeepLinking.cancelLoginAuthUriListener();
    DeepLinking.cancelLoggedInUriListener();
    restoreDeeplinkAppLinks();
    Sharpsell().deepLinkPath = null;
  });

  // ===========================================================================
  // A — Auth URL detection
  // ===========================================================================

  group('A — AuthDeepLink / isAuthDeepLinkPath', () {
    /// A1: `#/appToAppLogin?authPayload=` is both urlLooksLikeAuth and auth path.
    test('A1 app-to-app login', () {
      deeplinkScenario('A1', 'appToAppLogin auth detection');
      deeplinkStep('A1', 1, 'Build appToAppLogin URL with authPayload');
      final url =
          '$kDeeplinkBaseUrl/app/#/appToAppLogin?authPayload=encClientData123';

      deeplinkStep('A1', 2, 'Assert urlLooksLikeAuth + isAuthDeepLinkPath');
      expect(AuthDeepLink.urlLooksLikeAuth(url), isTrue);
      expect(DeepLinking.isAuthDeepLinkPath(url), isTrue);
    });

    /// A2: `/core/v1/verify?authPayload=` is an auth URL.
    test('A2 verify auth payload', () {
      deeplinkScenario('A2', 'verify?authPayload= detection');
      deeplinkStep('A2', 1, 'Build verify authPayload URL');
      final url =
          '$kDeeplinkBaseUrl/core/v1/verify?authPayload=encClientData123';

      deeplinkStep('A2', 2, 'Assert both detectors true');
      expect(AuthDeepLink.urlLooksLikeAuth(url), isTrue);
      expect(DeepLinking.isAuthDeepLinkPath(url), isTrue);
    });

    /// A3: `/core/v1/verify?token=` is an auth URL.
    test('A3 verify token', () {
      deeplinkScenario('A3', 'verify?token= detection');
      deeplinkStep('A3', 1, 'Build verify token URL');
      final url = '$kDeeplinkBaseUrl/core/v1/verify?token=jwt.example.token';

      deeplinkStep('A3', 2, 'Assert both detectors true');
      expect(AuthDeepLink.urlLooksLikeAuth(url), isTrue);
      expect(DeepLinking.isAuthDeepLinkPath(url), isTrue);
    });

    /// A4: `/static/authenticate?magic_link=` is an auth URL.
    test('A4 authenticate magic link', () {
      deeplinkScenario('A4', 'authenticate magic_link detection');
      deeplinkStep('A4', 1, 'Build authenticate URL');
      final url =
          '$kDeeplinkBaseUrl/static/authenticate?magic_link=$kMagicToken';

      deeplinkStep('A4', 2, 'Assert both detectors true');
      expect(AuthDeepLink.urlLooksLikeAuth(url), isTrue);
      expect(DeepLinking.isAuthDeepLinkPath(url), isTrue);
    });

    /// A6: `#/processSso` is auth-path only (not urlLooksLikeAuth).
    test('A6 process SSO', () {
      deeplinkScenario('A6', 'processSso isAuthDeepLinkPath only');
      deeplinkStep('A6', 1, 'Build processSso URL');
      final url =
          '$kDeeplinkBaseUrl/app/#/processSso?token=sso-access-token';

      deeplinkStep('A6', 2, 'Assert urlLooksLikeAuth false, isAuthDeepLinkPath true');
      expect(AuthDeepLink.urlLooksLikeAuth(url), isFalse);
      expect(DeepLinking.isAuthDeepLinkPath(url), isTrue);
    });

    /// A7: `/oauth/callback` is auth-path only.
    test('A7 OAuth callback', () {
      deeplinkScenario('A7', 'oauth/callback isAuthDeepLinkPath only');
      deeplinkStep('A7', 1, 'Build oauth callback URL');
      final url = '$kDeeplinkBaseUrl/oauth/callback?code=abc&state=xyz';

      deeplinkStep('A7', 2, 'Assert urlLooksLikeAuth false, isAuthDeepLinkPath true');
      expect(AuthDeepLink.urlLooksLikeAuth(url), isFalse);
      expect(DeepLinking.isAuthDeepLinkPath(url), isTrue);
    });

    /// A8: custom-scheme authenticate still detects as auth.
    test('A8 custom scheme authenticate magic link', () {
      deeplinkScenario('A8', 'sharpsell:// authenticate detection');
      deeplinkStep('A8', 1, 'Build sharpsell:// authenticate URL');
      final url =
          'sharpsell://qa-automation-dev.sharpselltech.com/static/authenticate'
          '?magic_link=$kMagicToken';

      deeplinkStep('A8', 2, 'Assert both detectors true');
      expect(AuthDeepLink.urlLooksLikeAuth(url), isTrue);
      expect(DeepLinking.isAuthDeepLinkPath(url), isTrue);
    });
  });

  // ===========================================================================
  // C — cleanseDeepLinkUrl
  // ===========================================================================

  group('C — cleanseDeepLinkUrl', () {
    /// C2: strips UTM / click IDs; keeps fragment route.
    test('C2 strips tracking query params and keeps fragment', () {
      deeplinkScenario('C2', 'strip tracking, keep fragment');
      deeplinkStep('C2', 1, 'Build feature URL with UTM + click ids');
      final url =
          '$kDeeplinkBaseUrl/app?utm_source=email&utm_medium=link'
          '&utm_campaign=c1&utm_term=t&utm_content=x'
          '&fbclid=f&gclid=g&gbraid=gb&wbraid=wb'
          '#/${AppRouter.potd}';

      deeplinkStep('C2', 2, 'cleanseDeepLinkUrl');
      final cleansed = DeepLinking.cleanseDeepLinkUrl(url);
      final uri = Uri.parse(cleansed);

      deeplinkStep('C2', 3, 'Assert fragment kept and tracking removed');
      expect(uri.fragment, '/${AppRouter.potd}');
      expect(uri.queryParameters.containsKey('utm_source'), isFalse);
      expect(uri.queryParameters.containsKey('fbclid'), isFalse);
      expect(uri.queryParameters.containsKey('gclid'), isFalse);
    });

    /// C3: strips tracking from auth URL; keeps `magic_link`.
    test('C3 strips tracking from auth URL and keeps magic_link', () {
      deeplinkScenario('C3', 'strip tracking on authenticate URL');
      deeplinkStep('C3', 1, 'Build authenticate URL with utm_source');
      final url =
          '$kDeeplinkBaseUrl/static/authenticate?magic_link=tok&utm_source=sms';

      deeplinkStep('C3', 2, 'cleanseDeepLinkUrl');
      final cleansed = DeepLinking.cleanseDeepLinkUrl(url);
      final uri = Uri.parse(cleansed);

      deeplinkStep('C3', 3, 'Assert magic_link kept, utm_source removed');
      expect(uri.queryParameters['magic_link'], 'tok');
      expect(uri.queryParameters.containsKey('utm_source'), isFalse);
    });

    /// C6: `sharpsell://` scheme/host/fragment preserved after cleanse.
    test('C6 custom scheme feature URL is preserved', () {
      deeplinkScenario('C6', 'sharpsell:// feature URL preserved');
      deeplinkStep('C6', 1, 'Build custom-scheme feature URL');
      final url =
          'sharpsell://qa-automation-dev.sharpselltech.com/app/#/${AppRouter.profile}';

      deeplinkStep('C6', 2, 'cleanseDeepLinkUrl');
      final cleansed = DeepLinking.cleanseDeepLinkUrl(url);
      final uri = Uri.parse(cleansed);

      deeplinkStep('C6', 3, 'Assert scheme, host, fragment unchanged');
      expect(uri.scheme, 'sharpsell');
      expect(uri.host, 'qa-automation-dev.sharpselltech.com');
      expect(uri.fragment, '/${AppRouter.profile}');
    });
  });

  // ===========================================================================
  // E / S — extract + stash
  // ===========================================================================

  group('E / S — extractDeeplinkUrlParam + stashPostLoginDeepLink', () {
    setUp(() => Sharpsell().deepLinkPath = null);

    /// E1: extract nested courses destination from magic authenticate wrapper.
    test('E1 extract courses destination', () {
      deeplinkScenario('E1', 'extract courses from magic wrapper');
      deeplinkStep('E1', 1, 'Build magic URL wrapping courses');
      final destination = featureDeepLink(AppRouter.courses);
      final url = buildMagicAuthUrl(deeplinkUrl: destination);

      deeplinkStep('E1', 2, 'extractDeeplinkUrlParam');
      final extracted = DeepLinking.extractDeeplinkUrlParam(url);

      deeplinkStep('E1', 3, 'Assert destination only (no magic_link)');
      expect(extracted, destination);
      expect(extracted, isNot(contains('magic_link=')));
    });

    /// E8: nested fragment query must not truncate at `&`.
    test('E8 nested fragment query is not truncated', () {
      deeplinkScenario('E8', 'extract nested fragment query intact');
      deeplinkStep('E8', 1, 'Build destination with fragment query');
      final destination =
          '$kDeeplinkBaseUrl/app/#/${AppRouter.insightsDetail}/123?showBackButton=false';
      final url = buildMagicAuthUrl(deeplinkUrl: destination);

      deeplinkStep('E8', 2, 'Assert full destination extracted');
      expect(DeepLinking.extractDeeplinkUrlParam(url), destination);
    });

    /// E9: relative plugin path extracts as-is.
    test('E9 extract relative plugin path', () {
      deeplinkScenario('E9', 'extract relative externalplugin path');
      deeplinkStep('E9', 1, 'Build magic URL with relative deeplink_url');
      const destination = 'externalplugin/dynamic_dvc';
      final url = buildMagicAuthUrl(deeplinkUrl: destination);

      deeplinkStep('E9', 2, 'Assert relative path extracted');
      expect(DeepLinking.extractDeeplinkUrlParam(url), destination);
    });

    /// S1: stash stores cleansed full feature URL on Sharpsell.deepLinkPath.
    test('S1 stash full courses URL', () {
      deeplinkScenario('S1', 'stash full feature URL');
      deeplinkStep('S1', 1, 'stashPostLoginDeepLink(courses)');
      final input = featureDeepLink(AppRouter.courses);
      DeepLinking.stashPostLoginDeepLink(input);

      deeplinkStep('S1', 2, 'Assert deepLinkPath equals cleansed input');
      expect(
        Sharpsell().deepLinkPath,
        DeepLinking.cleanseDeepLinkUrl(input),
      );
    });

    /// S5: relative path stash keeps the relative form.
    test('S5 stash relative path', () {
      deeplinkScenario('S5', 'stash relative /courses');
      deeplinkStep('S5', 1, 'stashPostLoginDeepLink(/courses)');
      const input = '/courses';
      DeepLinking.stashPostLoginDeepLink(input);

      deeplinkStep('S5', 2, 'Assert deepLinkPath is /courses');
      expect(Sharpsell().deepLinkPath, input);
    });

    /// S6: extract-then-stash stores feature dest, not authenticate wrapper.
    test('S6 extract-then-stash stores feature destination', () {
      deeplinkScenario('S6', 'extract then stash feature dest');
      deeplinkStep('S6', 1, 'Build magic wrapper + extract');
      final destination = featureDeepLink(AppRouter.courses);
      final magicUrl = buildMagicAuthUrl(deeplinkUrl: destination);
      final extracted = DeepLinking.extractDeeplinkUrlParam(magicUrl)!;

      deeplinkStep('S6', 2, 'stashPostLoginDeepLink(extracted)');
      DeepLinking.stashPostLoginDeepLink(extracted);

      deeplinkStep('S6', 3, 'Assert stashed path is feature URL only');
      expect(
        Sharpsell().deepLinkPath,
        DeepLinking.cleanseDeepLinkUrl(destination),
      );
      expect(Sharpsell().deepLinkPath, isNot(contains('authenticate')));
    });
  });

  // ===========================================================================
  // L / Q — lifecycle + query helpers
  // ===========================================================================

  group('L / Q — persist / takePending / clear / query params', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await SharpsellPreference().init();
      Sharpsell().deepLinkPath = null;
      await SharpsellPreference().clearPendingPostLoginDeepLink();
    });

    tearDown(() async {
      Sharpsell().deepLinkPath = null;
      await SharpsellPreference().clearPendingPostLoginDeepLink();
    });

    /// L1: persistDeepLinkForGoogleOAuth writes feature URL + company to prefs.
    test('L1 persistDeepLinkForGoogleOAuth writes feature URL to prefs',
        () async {
      deeplinkScenario('L1', 'persist for Google OAuth');
      deeplinkStep('L1', 1, 'Set deepLinkPath + companyCode');
      final dest = featureDeepLink(AppRouter.courses);
      Sharpsell().deepLinkPath = dest;
      SharpsellPreference().setCompanyCode('qa');

      deeplinkStep('L1', 2, 'persistDeepLinkForGoogleOAuth');
      await DeepLinking.persistDeepLinkForGoogleOAuth();

      deeplinkStep('L1', 3, 'Assert pending URL + company in prefs');
      expect(SharpsellPreference().getPendingPostLoginDeepLink(), dest);
      expect(
        SharpsellPreference().getPendingPostLoginDeepLinkCompanyCode(),
        'qa',
      );
    });

    /// L3: takePending restores when company matches and clears prefs.
    test('L3 takePendingDeepLinkFromPrefs restores when company matches',
        () async {
      deeplinkScenario('L3', 'takePending when company matches');
      deeplinkStep('L3', 1, 'Seed pending prefs for company qa');
      final dest = featureDeepLink(AppRouter.potd);
      await SharpsellPreference().setPendingPostLoginDeepLink(
        url: dest,
        companyCode: 'qa',
      );
      SharpsellPreference().setCompanyCode('qa');
      Sharpsell().deepLinkPath = null;

      deeplinkStep('L3', 2, 'takePendingDeepLinkFromPrefs');
      DeepLinking.takePendingDeepLinkFromPrefs();

      deeplinkStep('L3', 3, 'Assert memory set and prefs cleared');
      expect(Sharpsell().deepLinkPath, dest);
      expect(SharpsellPreference().getPendingPostLoginDeepLink(), isNull);
    });

    /// L6: clearDeepLinkPath clears memory + prefs.
    test('L6 clearDeepLinkPath clears memory and prefs', () async {
      deeplinkScenario('L6', 'clearDeepLinkPath');
      deeplinkStep('L6', 1, 'Seed memory + pending prefs');
      Sharpsell().deepLinkPath = featureDeepLink(AppRouter.courses);
      await SharpsellPreference().setPendingPostLoginDeepLink(
        url: featureDeepLink(AppRouter.potd),
        companyCode: 'qa',
      );

      deeplinkStep('L6', 2, 'clearDeepLinkPath');
      DeepLinking.clearDeepLinkPath();
      await Future<void>.delayed(Duration.zero);

      deeplinkStep('L6', 3, 'Assert both cleared');
      expect(Sharpsell().deepLinkPath, isNull);
      expect(SharpsellPreference().getPendingPostLoginDeepLink(), isNull);
    });

    /// Why: after login, a leftover auth URL must not be treated as a
    /// post-login feature destination.
    ///
    /// Input: `deepLinkPath` = `{base}/core/v1/verify?token=…`
    ///
    /// Lands on: `deepLinkPath` cleared to null.
    test('L7 clearAuthDeepLinkPathIfNeeded clears stale auth pending', () {
      deeplinkScenario('L7', 'clear stale auth deepLinkPath');
      deeplinkStep('L7', 1, 'Seed auth verify?token= in memory');
      Sharpsell().deepLinkPath =
          '$kDeeplinkBaseUrl/core/v1/verify?token=jwt.example.token';

      deeplinkStep('L7', 2, 'clearAuthDeepLinkPathIfNeeded');
      DeepLinking.clearAuthDeepLinkPathIfNeeded();

      deeplinkStep('L7', 3, 'Assert deepLinkPath is null');
      expect(Sharpsell().deepLinkPath, isNull);
    });

    /// Why: a real feature pending (courses) must survive auth-path hygiene.
    ///
    /// Input: `deepLinkPath` = `{base}/app/#/courses`
    ///
    /// Lands on: same feature URL unchanged.
    test('L8 clearAuthDeepLinkPathIfNeeded keeps feature pending', () {
      deeplinkScenario('L8', 'keep feature deepLinkPath');
      deeplinkStep('L8', 1, 'Seed courses feature URL in memory');
      final dest = featureDeepLink(AppRouter.courses);
      Sharpsell().deepLinkPath = dest;

      deeplinkStep('L8', 2, 'clearAuthDeepLinkPathIfNeeded');
      DeepLinking.clearAuthDeepLinkPathIfNeeded();

      deeplinkStep('L8', 3, 'Assert feature URL unchanged');
      expect(Sharpsell().deepLinkPath, dest);
    });

    /// Why: pending OAuth prefs from another company must not apply after
    /// company switch / re-login.
    ///
    /// Input: prefs pending for company `other`, current company `qa`
    ///
    /// Lands on: memory stays empty; prefs cleared.
    test('L9 takePending skips when stored company mismatches', () async {
      deeplinkScenario('L9', 'company mismatch does not restore pending');
      deeplinkStep('L9', 1, 'Seed pending for company other; current=qa');
      final dest = featureDeepLink(AppRouter.potd);
      await SharpsellPreference().setPendingPostLoginDeepLink(
        url: dest,
        companyCode: 'other',
      );
      SharpsellPreference().setCompanyCode('qa');
      Sharpsell().deepLinkPath = null;

      deeplinkStep('L9', 2, 'takePendingDeepLinkFromPrefs');
      DeepLinking.takePendingDeepLinkFromPrefs();

      deeplinkStep('L9', 3, 'Assert memory empty and prefs cleared');
      expect(Sharpsell().deepLinkPath, isNull);
      expect(SharpsellPreference().getPendingPostLoginDeepLink(), isNull);
    });

    /// Q1: replaces `{user_id}` placeholder when logged in.
    test('Q1 replaces {user_id} when logged in', () async {
      deeplinkScenario('Q1', 'replace {user_id}');
      deeplinkStep('Q1', 1, 'Init prefs with userId=42');
      await initDeeplinkPrefs(login: fakeLoginResponse(userId: '42'));

      deeplinkStep('Q1', 2, 'checkAndReplaceQueryParams');
      final result = DeepLinking().checkAndReplaceQueryParams(
        'externalplugin/foo',
        '$kDeeplinkBaseUrl/x?{user_id}',
      );

      deeplinkStep('Q1', 3, 'Assert user_id=42');
      expect(result, '$kDeeplinkBaseUrl/x?user_id=42');
    });

    /// Q2: appends external query onto API URL that has no query.
    test('Q2 appends external query onto api URL without query', () async {
      deeplinkScenario('Q2', 'append external query');
      deeplinkStep('Q2', 1, 'Init logged-in prefs');
      await initDeeplinkPrefs(login: fakeLoginResponse());

      deeplinkStep('Q2', 2, 'Merge externalplugin?a=1&b=2 onto bare API URL');
      final result = DeepLinking().checkAndReplaceQueryParams(
        'externalplugin/foo?a=1&b=2',
        '$kDeeplinkBaseUrl/x',
      );

      deeplinkStep('Q2', 3, 'Assert query appended');
      expect(result, '$kDeeplinkBaseUrl/x?a=1&b=2');
    });

    /// Q3: merges external query onto API URL that already has query.
    test('Q3 merges external query onto api URL that already has query',
        () async {
      deeplinkScenario('Q3', 'merge external query onto existing');
      deeplinkStep('Q3', 1, 'Init logged-in prefs');
      await initDeeplinkPrefs(login: fakeLoginResponse());

      deeplinkStep('Q3', 2, 'Merge ?a=1 onto API URL with keep=1');
      final result = DeepLinking().checkAndReplaceQueryParams(
        'externalplugin/foo?a=1',
        '$kDeeplinkBaseUrl/x?keep=1',
      );

      deeplinkStep('Q3', 3, 'Assert keep=1&a=1');
      expect(result, '$kDeeplinkBaseUrl/x?keep=1&a=1');
    });
  });

  // ===========================================================================
  // R / P — skip-sync + plugin check
  // ===========================================================================

  group('R / P — checkForRedirectionWithoutSync / checkForCurrentPlugin', () {
    /// R1: pending potd allows redirect without sync.
    testWidgets('R1 potd pending allows redirect without sync', (tester) async {
      deeplinkScenario('R1', 'skip-sync for pending potd');
      deeplinkStep('R1', 1, 'Pump harness + set pending potd');
      await pumpDeeplinkHarness(tester, login: fakeLoginResponse());
      final context = tester.element(find.text('home'));
      Sharpsell().deepLinkPath = featureDeepLink(AppRouter.potd);

      deeplinkStep('R1', 2, 'checkForRedirectionWithoutSync');
      final ok = await DeepLinking().checkForRedirectionWithoutSync(context);

      deeplinkStep('R1', 3, 'Assert true');
      expect(ok, isTrue);
    });

    /// R4: pending verify?authPayload allows skip-sync.
    testWidgets('R4 verify authPayload pending allows skip-sync', (tester) async {
      deeplinkScenario('R4', 'skip-sync for verify authPayload');
      deeplinkStep('R4', 1, 'Pump harness + set pending verify URL');
      await pumpDeeplinkHarness(tester, login: fakeLoginResponse());
      final context = tester.element(find.text('home'));
      Sharpsell().deepLinkPath =
          '$kDeeplinkBaseUrl/core/v1/verify?authPayload=enc';

      deeplinkStep('R4', 2, 'checkForRedirectionWithoutSync');
      final ok = await DeepLinking().checkForRedirectionWithoutSync(context);

      deeplinkStep('R4', 3, 'Assert true');
      expect(ok, isTrue);
    });

    /// P1: checkForCurrentPlugin true when plugin enabled in login.
    testWidgets('P1 returns true for enabled plugin name in URL', (tester) async {
      deeplinkScenario('P1', 'checkForCurrentPlugin enabled');
      deeplinkStep('P1', 1, 'Pump harness with enabled dynamic_dvc plugin');
      final plugin = fakeEnabledPlugin(name: 'dynamic_dvc');
      await pumpDeeplinkHarness(
        tester,
        login: fakeLoginResponse(activePlugins: [plugin]),
      );
      final context = tester.element(find.text('home'));
      final url = '$kDeeplinkBaseUrl/app/#/externalplugin/dynamic_dvc';

      deeplinkStep('P1', 2, 'checkForCurrentPlugin');
      expect(DeepLinking().checkForCurrentPlugin(context, url), isTrue);
    });
  });

  // ===========================================================================
  // D — deepLinkRedirection widget paths
  // ===========================================================================

  group('D — deepLinkRedirection', () {
    /// D1: `#/courses` while logged in → push `/courses`.
    testWidgets('D1 logged-in courses deeplink pushes courses', (tester) async {
      deeplinkScenario('D1', 'logged-in courses push');
      deeplinkStep('D1', 1, 'Pump logged-in harness');
      final router = await pumpDeeplinkHarness(
        tester,
        login: fakeLoginResponse(),
      );
      final context = tester.element(find.text('home'));

      deeplinkStep('D1', 2, 'deepLinkRedirection(courses)');
      DeepLinking().deepLinkRedirection(
        featureDeepLink(AppRouter.courses),
        context,
      );
      await tester.pumpAndSettle();

      deeplinkStep('D1', 3, 'Assert /courses');
      expect(router.state.uri.path, '/courses');
      expect(find.text('courses'), findsOneWidget);
    });

    /// D2: `#/potd` with `isInitialRedirection` → go `/potd`.
    testWidgets('D2 initial redirection uses go for potd', (tester) async {
      deeplinkScenario('D2', 'initial redirection go potd');
      deeplinkStep('D2', 1, 'Pump logged-in harness');
      final router = await pumpDeeplinkHarness(
        tester,
        login: fakeLoginResponse(),
      );
      final context = tester.element(find.text('home'));

      deeplinkStep('D2', 2, 'deepLinkRedirection(potd, isInitialRedirection)');
      DeepLinking().deepLinkRedirection(
        featureDeepLink(AppRouter.potd),
        context,
        isInitialRedirection: true,
      );
      await tester.pumpAndSettle();

      deeplinkStep('D2', 3, 'Assert /potd');
      expect(router.state.uri.path, '/potd');
    });

    /// D3: relative `/courses` while logged in → push.
    testWidgets('D3 relative /courses path pushes while logged in',
        (tester) async {
      deeplinkScenario('D3', 'relative /courses push');
      deeplinkStep('D3', 1, 'Pump logged-in harness');
      final router = await pumpDeeplinkHarness(
        tester,
        login: fakeLoginResponse(),
      );
      final context = tester.element(find.text('home'));

      deeplinkStep('D3', 2, 'deepLinkRedirection(/courses)');
      DeepLinking().deepLinkRedirection('/courses', context);
      await tester.pumpAndSettle();

      deeplinkStep('D3', 3, 'Assert /courses');
      expect(router.state.uri.path, '/courses');
    });

    /// D4: clears matching [Sharpsell.deepLinkPath] pending.
    testWidgets('D4 clears pending deepLinkPath when URL matches',
        (tester) async {
      deeplinkScenario('D4', 'clear matching pending path');
      deeplinkStep('D4', 1, 'Pump harness + seed matching deepLinkPath');
      await pumpDeeplinkHarness(tester, login: fakeLoginResponse());
      final context = tester.element(find.text('home'));
      final url = featureDeepLink(AppRouter.courses);
      Sharpsell().deepLinkPath = url;

      deeplinkStep('D4', 2, 'deepLinkRedirection(same url)');
      DeepLinking().deepLinkRedirection(url, context);
      await tester.pumpAndSettle();

      deeplinkStep('D4', 3, 'Assert deepLinkPath cleared');
      expect(Sharpsell().deepLinkPath, isNull);
    });

    /// D5: fragment `showBackButton=false` writes prefs.
    testWidgets('D5 showBackButton=false is stored in prefs', (tester) async {
      deeplinkScenario('D5', 'showBackButton=false → prefs');
      deeplinkStep('D5', 1, 'Pump harness');
      await pumpDeeplinkHarness(tester, login: fakeLoginResponse());
      final context = tester.element(find.text('home'));
      final url =
          '$kDeeplinkBaseUrl/app/#/${AppRouter.courses}?showBackButton=false';

      deeplinkStep('D5', 2, 'deepLinkRedirection with showBackButton=false');
      DeepLinking().deepLinkRedirection(url, context);
      await tester.pumpAndSettle();

      deeplinkStep('D5', 3, 'Assert shouldShowAppBarBackButton false');
      expect(SharpsellPreference().shouldShowAppBarBackButton, isFalse);
    });

    /// D6: logged-in magic authenticate → extract nested courses → navigate.
    testWidgets('D6 logged-in magic link redirects to nested courses',
        (tester) async {
      deeplinkScenario('D6', 'logged-in magic → nested courses');
      deeplinkStep('D6', 1, 'Pump logged-in harness + build magic URL');
      final router = await pumpDeeplinkHarness(
        tester,
        login: fakeLoginResponse(),
      );
      final context = tester.element(find.text('home'));
      final magic = buildMagicAuthUrl(
        deeplinkUrl: featureDeepLink(AppRouter.courses),
      );

      deeplinkStep('D6', 2, 'deepLinkRedirection(magic)');
      DeepLinking().deepLinkRedirection(magic, context);
      await tester.pumpAndSettle();
      await flushToasts(tester);

      deeplinkStep('D6', 3, 'Assert /courses');
      expect(router.state.uri.path, '/courses');
    });

    /// D7: oauth callback while logged out → web Login route.
    testWidgets('D7 oauth callback while logged out opens Login web',
        (tester) async {
      deeplinkScenario('D7', 'logged-out oauth → Login web');
      deeplinkStep('D7', 1, 'Pump logged-out harness');
      await pumpDeeplinkHarness(tester, login: null);
      final context = tester.element(find.text('home'));
      final url = '$kDeeplinkBaseUrl/oauth/callback?code=abc&state=xyz';

      deeplinkStep('D7', 2, 'deepLinkRedirection(oauth callback)');
      DeepLinking().deepLinkRedirection(url, context);
      await tester.pumpAndSettle();

      deeplinkStep('D7', 3, 'Assert web:Login');
      expect(find.textContaining('web:Login'), findsOneWidget);
    });

    /// D9: external https + ExternalUrlConfig → internal web route.
    testWidgets('D9 external https with ExternalUrlConfig opens internal web',
        (tester) async {
      deeplinkScenario('D9', 'ExternalUrlConfig → internal web');
      deeplinkStep('D9', 1, 'Pump logged-in harness');
      await pumpDeeplinkHarness(tester, login: fakeLoginResponse());
      final context = tester.element(find.text('home'));

      deeplinkStep('D9', 2, 'deepLinkRedirection(https + ExternalUrlConfig)');
      final helpUrl = '$kDeeplinkBaseUrl/docs/help';
      DeepLinking().deepLinkRedirection(
        helpUrl,
        context,
        externalUrlConfig: const ExternalUrlConfig(
          widgetName: 'Help',
          id: 7,
        ),
      );
      await tester.pumpAndSettle();

      deeplinkStep('D9', 3, 'Assert web:Help with docs URL');
      expect(find.textContaining('web:Help'), findsOneWidget);
      expect(find.textContaining(helpUrl), findsOneWidget);
    });

    /// D10: MoEngage `gcm_webUrl` app path → navigate to courses.
    testWidgets('D10 MoEngage gcm_webUrl navigates to courses', (tester) async {
      deeplinkScenario('D10', 'MoEngage gcm_webUrl → courses');
      deeplinkStep('D10', 1, 'Pump harness + build MoEngage URL');
      final router = await pumpDeeplinkHarness(
        tester,
        login: fakeLoginResponse(),
      );
      final context = tester.element(find.text('home'));
      final gcm = Uri.encodeComponent(featureDeepLink(AppRouter.courses));
      final url =
          '$kDeeplinkBaseUrl/notify?push_from=moengage&gcm_webUrl=$gcm';

      deeplinkStep('D10', 2, 'deepLinkRedirection(moengage)');
      DeepLinking().deepLinkRedirection(url, context);
      await tester.pumpAndSettle();

      deeplinkStep('D10', 3, 'Assert /courses');
      expect(router.state.uri.path, '/courses');
    });

    /// D11: enabled externalplugin → open internal native/web URL.
    testWidgets('D11 enabled externalplugin opens internal URL route',
        (tester) async {
      deeplinkScenario('D11', 'externalplugin → internal URL');
      deeplinkStep('D11', 1, 'Pump harness with enabled plugin');
      final pluginNativeUrl = '$kDeeplinkBaseUrl/plugins/dvc';
      final plugin = fakeEnabledPlugin(
        name: 'dynamic_dvc',
        nativeUrl: pluginNativeUrl,
        isNativeOpenInternal: true,
      );
      await pumpDeeplinkHarness(
        tester,
        login: fakeLoginResponse(activePlugins: [plugin]),
      );
      final context = tester.element(find.text('home'));
      final url = '$kDeeplinkBaseUrl/app/#/externalplugin/dynamic_dvc';

      deeplinkStep('D11', 2, 'deepLinkRedirection(externalplugin)');
      DeepLinking().deepLinkRedirection(url, context);
      await tester.pumpAndSettle();

      deeplinkStep('D11', 3, 'Assert plugin native URL opened');
      expect(find.textContaining(pluginNativeUrl), findsOneWidget);
    });

    /// D15: logged-in `verify?token=` + `deeplink_url` → nested navigate.
    testWidgets('D15 logged-in verify?token with deeplink_url navigates',
        (tester) async {
      deeplinkScenario('D15', 'verify?token + deeplink_url → profile');
      deeplinkStep('D15', 1, 'Pump harness + build verify URL');
      final router = await pumpDeeplinkHarness(
        tester,
        login: fakeLoginResponse(),
      );
      final context = tester.element(find.text('home'));
      final dest = featureDeepLink(AppRouter.profile);
      final url =
          '$kDeeplinkBaseUrl/core/v1/verify?token=jwt.example.token'
          '&deeplink_url=${Uri.encodeComponent(dest)}';

      deeplinkStep('D15', 2, 'deepLinkRedirection(verify)');
      DeepLinking().deepLinkRedirection(url, context);
      await tester.pumpAndSettle();
      await flushToasts(tester);

      deeplinkStep('D15', 3, 'Assert /profile');
      expect(router.state.uri.path, '/profile');
    });

    /// D17: `magic_link` value is full `verify?token=` URL → still extracts dest.
    testWidgets(
      'D17 magic_link as full verify?token URL still extracts destination',
      (tester) async {
        deeplinkScenario('D17', 'magic_link=verify?token still extracts dest');
        deeplinkStep('D17', 1, 'Build magic with verify URL as magic_link');
        final router = await pumpDeeplinkHarness(
          tester,
          login: fakeLoginResponse(),
        );
        final context = tester.element(find.text('home'));
        final verifyMagic =
            '$kDeeplinkBaseUrl/core/v1/verify?token=jwt.example.token';
        final magic = buildMagicAuthUrl(
          magicLink: verifyMagic,
          deeplinkUrl: featureDeepLink(AppRouter.potd),
        );

        deeplinkStep('D17', 2, 'deepLinkRedirection(magic)');
        DeepLinking().deepLinkRedirection(magic, context);
        await tester.pumpAndSettle();
        await flushToasts(tester);

        deeplinkStep('D17', 3, 'Assert /potd');
        expect(router.state.uri.path, '/potd');
      },
    );
  });

  // ===========================================================================
  // AL / LA — AppLinks via mocktail on DeepLinking.appLinks
  // ===========================================================================

  group('AL / LA — AppLinks (mocktail)', () {
    late MockAppLinks mockAppLinks;
    late StreamController<Uri> uriController;

    setUp(() {
      mockAppLinks = MockAppLinks();
      uriController = StreamController<Uri>.broadcast();
      when(() => mockAppLinks.uriLinkStream)
          .thenAnswer((_) => uriController.stream);
      when(() => mockAppLinks.getLatestLinkString())
          .thenAnswer((_) async => null);
      when(() => mockAppLinks.getInitialLinkString())
          .thenAnswer((_) async => null);
      installMockAppLinks(mockAppLinks);
    });

    tearDown(() async {
      await uriController.close();
    });

    /// Why: pending feature deeplink after login must redirect without waiting
    /// on a real AppLinks emission.
    ///
    /// URL: pending `{base}/app/#/courses`
    ///
    /// Lands on: `/courses` via [DeepLinking.checkDeepLinkAndRedirect].
    testWidgets('AL1 checkDeepLinkAndRedirect redirects pending courses',
        (tester) async {
      deeplinkScenario('AL1', 'pending courses → /courses');
      deeplinkStep('AL1', 1, 'Pump logged-in + seed pending courses');
      final router = await pumpDeeplinkHarness(
        tester,
        login: fakeLoginResponse(),
      );
      Sharpsell().deepLinkPath = featureDeepLink(AppRouter.courses);
      final context = tester.element(find.text('home'));

      deeplinkStep('AL1', 2, 'checkDeepLinkAndRedirect(isInitial)');
      final future = DeepLinking().checkDeepLinkAndRedirect(
        context,
        isInitialRedirection: true,
      );
      await tester.pump(const Duration(milliseconds: 500));
      await future;
      await tester.pumpAndSettle();

      deeplinkStep('AL1', 3, 'Assert /courses');
      expect(router.state.uri.path, '/courses');
    });

    /// Why: resume must pick up the latest AppLinks feature URL and stash it.
    ///
    /// URL: `{base}/app/#/potd` from getLatestLinkString
    ///
    /// Lands on: [Sharpsell.deepLinkPath] = cleansed potd URL.
    testWidgets('AL2 resume stashes feature deeplink from AppLinks',
        (tester) async {
      deeplinkScenario('AL2', 'resume → stash potd');
      deeplinkStep('AL2', 1, 'Pump + stub getLatestLinkString(potd)');
      await pumpDeeplinkHarness(
        tester,
        login: null,
        useGlobalNavigatorKey: true,
      );
      final feature = featureDeepLink(AppRouter.potd);
      when(() => mockAppLinks.getLatestLinkString())
          .thenAnswer((_) async => feature);

      deeplinkStep('AL2', 2, 'handleLoginAuthDeeplinkOnResume');
      await DeepLinking.handleLoginAuthDeeplinkOnResume();
      await tester.pumpAndSettle();

      deeplinkStep('AL2', 3, 'Assert deepLinkPath stashed');
      expect(
        Sharpsell().deepLinkPath,
        DeepLinking.cleanseDeepLinkUrl(feature),
      );
    });

    /// Why: authenticate magic link on the login URI stream opens Login web.
    ///
    /// URL: `{base}/static/authenticate?magic_link=…&deeplink_url=…`
    ///
    /// Lands on: web `Login`.
    testWidgets('LA0 login stream authenticate opens Login web',
        (tester) async {
      deeplinkScenario('LA0', 'authenticate stream → Login web');
      deeplinkStep('LA0', 1, 'Pump logged-out + setupLoginAuthUriListener');
      await pumpDeeplinkHarness(
        tester,
        login: null,
        useGlobalNavigatorKey: true,
      );
      DeepLinking.setupLoginAuthUriListener();
      final magic = buildMagicAuthUrl(
        deeplinkUrl: featureDeepLink(AppRouter.courses),
      );

      deeplinkStep('LA0', 2, 'Emit authenticate URI');
      uriController.add(Uri.parse(magic));
      await tester.pumpAndSettle();
      await flushToasts(tester);

      deeplinkStep('LA0', 3, 'Expect web:Login');
      expect(find.textContaining('web:Login'), findsOneWidget);
      DeepLinking.cancelLoginAuthUriListener();
    });

    /// Why: verify?token= opens Login web while logged out.
    ///
    /// URL: `{base}/core/v1/verify?token=jwt.example.token`
    ///
    /// Lands on: web `Login`.
    testWidgets('LA1 logged-out verify?token= opens Login web', (tester) async {
      deeplinkScenario('LA1', 'verify?token= → Login web');
      deeplinkStep('LA1', 1, 'Pump logged-out + login URI listener');
      await pumpDeeplinkHarness(
        tester,
        login: null,
        useGlobalNavigatorKey: true,
      );
      DeepLinking.setupLoginAuthUriListener();

      final url = '$kDeeplinkBaseUrl/core/v1/verify?token=jwt.example.token';
      deeplinkStep('LA1', 2, 'Emit $url');
      uriController.add(Uri.parse(url));
      await tester.pumpAndSettle();
      await flushToasts(tester);

      deeplinkStep('LA1', 3, 'Expect web:Login');
      expect(find.textContaining('web:Login'), findsOneWidget);
      DeepLinking.cancelLoginAuthUriListener();
    });

    /// Why: app-to-app login opens AppLogin and stashes the fragment URL.
    ///
    /// URL: `{base}/app/#/appToAppLogin?authPayload=encClientData123`
    ///
    /// Lands on: `/appToAppLogin`; full URL on [Sharpsell.deepLinkPath].
    testWidgets('LA2 logged-out appToAppLogin opens AppLogin', (tester) async {
      deeplinkScenario('LA2', 'appToAppLogin → AppLogin');
      deeplinkStep('LA2', 1, 'Pump logged-out + login URI listener');
      await pumpDeeplinkHarness(
        tester,
        login: null,
        useGlobalNavigatorKey: true,
      );
      DeepLinking.setupLoginAuthUriListener();

      const payload = 'encClientData123';
      final url =
          '$kDeeplinkBaseUrl/app/#/appToAppLogin?authPayload=$payload';
      deeplinkStep('LA2', 2, 'Emit $url');
      uriController.add(Uri.parse(url));
      await tester.pumpAndSettle();
      await flushToasts(tester);

      deeplinkStep('LA2', 3, 'Expect AppLogin + stashed URL');
      expect(find.textContaining('appToApp:'), findsOneWidget);
      expect(Sharpsell().deepLinkPath, DeepLinking.cleanseDeepLinkUrl(url));
      expect(Sharpsell().deepLinkPath, contains('authPayload=$payload'));
      DeepLinking.cancelLoginAuthUriListener();
    });

    /// Why: verify?authPayload= opens AppLogin while logged out.
    ///
    /// URL: `{base}/core/v1/verify?authPayload=encClientData123`
    ///
    /// Lands on: `/appToAppLogin` with authPayload.
    testWidgets('LA3 logged-out verify?authPayload= opens AppLogin',
        (tester) async {
      deeplinkScenario('LA3', 'verify?authPayload= → AppLogin');
      deeplinkStep('LA3', 1, 'Pump logged-out + login URI listener');
      await pumpDeeplinkHarness(
        tester,
        login: null,
        useGlobalNavigatorKey: true,
      );
      DeepLinking.setupLoginAuthUriListener();

      const payload = 'encClientData123';
      final url =
          '$kDeeplinkBaseUrl/core/v1/verify?authPayload=$payload';
      deeplinkStep('LA3', 2, 'Emit $url');
      uriController.add(Uri.parse(url));
      await tester.pumpAndSettle();
      await flushToasts(tester);

      deeplinkStep('LA3', 3, 'Expect appToApp:$payload');
      expect(find.textContaining('appToApp:$payload'), findsOneWidget);
      DeepLinking.cancelLoginAuthUriListener();
    });

    /// Why: SSO deep link continues into processSso.
    ///
    /// URL: `{base}/app/#/processSso?token=sso-access-token`
    ///
    /// Lands on: `/processSso?token=sso-access-token`.
    testWidgets('LA4 logged-out processSso goes to SSO location',
        (tester) async {
      deeplinkScenario('LA4', 'processSso → /processSso');
      deeplinkStep('LA4', 1, 'Pump logged-out + login URI listener');
      final router = await pumpDeeplinkHarness(
        tester,
        login: null,
        useGlobalNavigatorKey: true,
      );
      DeepLinking.setupLoginAuthUriListener();

      final url =
          '$kDeeplinkBaseUrl/app/#/processSso?token=sso-access-token';
      deeplinkStep('LA4', 2, 'Emit $url');
      uriController.add(Uri.parse(url));
      await tester.pumpAndSettle();
      await flushToasts(tester);

      deeplinkStep('LA4', 3, 'Expect /processSso with token');
      expect(router.state.uri.path, '/processSso');
      expect(find.textContaining('processSso:sso-access-token'), findsOneWidget);
      DeepLinking.cancelLoginAuthUriListener();
    });

    /// Why: logged-in verify?authPayload= still opens AppLogin + stashes URL.
    ///
    /// URL: `{base}/core/v1/verify?authPayload=encClientData123`
    ///
    /// Lands on: stash + `/appToAppLogin`.
    testWidgets('LA5 logged-in verify?authPayload= stashes and opens AppLogin',
        (tester) async {
      deeplinkScenario('LA5', 'logged-in verify authPayload → AppLogin');
      deeplinkStep('LA5', 1, 'Pump logged-in + login URI listener');
      await pumpDeeplinkHarness(
        tester,
        login: fakeLoginResponse(),
        useGlobalNavigatorKey: true,
      );
      DeepLinking.setupLoginAuthUriListener();

      const payload = 'encClientData123';
      final url =
          '$kDeeplinkBaseUrl/core/v1/verify?authPayload=$payload';
      deeplinkStep('LA5', 2, 'Emit $url');
      uriController.add(Uri.parse(url));
      await tester.pumpAndSettle();
      await flushToasts(tester);

      deeplinkStep('LA5', 3, 'Expect stash + appToApp');
      expect(Sharpsell().deepLinkPath, DeepLinking.cleanseDeepLinkUrl(url));
      expect(find.textContaining('appToApp:$payload'), findsOneWidget);
      DeepLinking.cancelLoginAuthUriListener();
    });

    /// Why: feature deeplink during login is stashed, not opened as Login web.
    ///
    /// URL: `{base}/app/#/courses`
    ///
    /// Lands on: stashed courses URL; stay on `/home`.
    testWidgets('LA6 logged-out feature URL stashes only', (tester) async {
      deeplinkScenario('LA6', 'feature courses → stash only');
      deeplinkStep('LA6', 1, 'Pump logged-out + login URI listener');
      final router = await pumpDeeplinkHarness(
        tester,
        login: null,
        useGlobalNavigatorKey: true,
      );
      DeepLinking.setupLoginAuthUriListener();

      final url = featureDeepLink(AppRouter.courses);
      deeplinkStep('LA6', 2, 'Emit $url');
      uriController.add(Uri.parse(url));
      await tester.pumpAndSettle();
      await flushToasts(tester);

      deeplinkStep('LA6', 3, 'Expect stash + still /home');
      expect(
        Sharpsell().deepLinkPath,
        DeepLinking.cleanseDeepLinkUrl(url),
      );
      expect(router.state.uri.path, '/home');
      expect(find.textContaining('web:Login'), findsNothing);
      DeepLinking.cancelLoginAuthUriListener();
    });
  });

  // ===========================================================================
  // PL — plugin / MoEngage / YouTube (public APIs only)
  // ===========================================================================

  group('PL — plugin / MoEngage / YouTube', () {
    /// Why: cold-start / initial redirection must open an enabled plugin via
    /// goNamed so the back stack does not trap the user on a prior route.
    ///
    /// URL: `{base}/app/#/externalplugin/dynamic_dvc`
    /// with `isInitialRedirection: true` and internal native URL
    /// `{base}/plugins/dvc`.
    ///
    /// Lands on: webview for the plugin (goNamed — stack does not pop to home).
    testWidgets(
      'PL1 initial externalplugin uses goNamed web',
      (tester) async {
        deeplinkScenario('PL1', 'initial plugin → goToURL');
        deeplinkStep('PL1', 1, 'Pump with enabled dynamic_dvc plugin');
        final pluginNativeUrl = '$kDeeplinkBaseUrl/plugins/dvc';
        final plugin = fakeEnabledPlugin(
          name: 'dynamic_dvc',
          nativeUrl: pluginNativeUrl,
          isNativeOpenInternal: true,
        );
        final router = await pumpDeeplinkHarness(
          tester,
          login: fakeLoginResponse(activePlugins: [plugin]),
        );
        final context = tester.element(find.text('home'));
        final url = '$kDeeplinkBaseUrl/app/#/externalplugin/dynamic_dvc';

        deeplinkStep('PL1', 2, 'deepLinkRedirection(url, isInitialRedirection)');
        DeepLinking().deepLinkRedirection(
          url,
          context,
          isInitialRedirection: true,
        );
        await tester.pumpAndSettle();

        deeplinkStep('PL1', 3, 'Expect plugin URL + goNamed (cannot pop)');
        expect(find.textContaining(pluginNativeUrl), findsOneWidget);
        expect(router.canPop(), isFalse);
      },
    );

    /// Why: MoEngage push payloads often wrap a plugin URL in `gcm_webUrl`;
    /// that must open the enabled plugin, not a bare feature path.
    ///
    /// URL:
    /// `{base}/notify?push_from=moengage&gcm_webUrl=`
    ///   encode(`{base}/app/#/externalplugin/dynamic_dvc`)
    ///
    /// Lands on: internal webview for `{base}/plugins/dvc`.
    testWidgets('PL2 MoEngage gcm_webUrl externalplugin opens plugin',
        (tester) async {
      deeplinkScenario('PL2', 'MoEngage → externalplugin');
      deeplinkStep('PL2', 1, 'Pump with enabled dynamic_dvc plugin');
      final pluginNativeUrl = '$kDeeplinkBaseUrl/plugins/dvc';
      final plugin = fakeEnabledPlugin(
        name: 'dynamic_dvc',
        nativeUrl: pluginNativeUrl,
        isNativeOpenInternal: true,
      );
      await pumpDeeplinkHarness(
        tester,
        login: fakeLoginResponse(activePlugins: [plugin]),
      );
      final context = tester.element(find.text('home'));
      final gcm = Uri.encodeComponent(
        '$kDeeplinkBaseUrl/app/#/externalplugin/dynamic_dvc',
      );
      final url =
          '$kDeeplinkBaseUrl/notify?push_from=moengage&gcm_webUrl=$gcm';

      deeplinkStep('PL2', 2, 'deepLinkRedirection(MoEngage plugin URL)');
      DeepLinking().deepLinkRedirection(url, context);
      await tester.pumpAndSettle();

      deeplinkStep('PL2', 3, 'Expect plugin native URL opened');
      expect(find.textContaining(pluginNativeUrl), findsOneWidget);
    });

    /// Why: when an enabled external plugin's native + web URLs both point at
    /// YouTube and the caller sets [isYoutubeRedirection],
    /// [DeepLinking.externalPluginRedirection] must open an in-app
    /// [FullScreenPopup] player instead of a normal web/native launch.
    ///
    /// URL under test:
    /// `{base}/app/#/externalplugin/yt_plugin`
    /// with plugin `nativeUrl` / `webUrl` =
    /// `https://www.youtube.com/watch?v=abc`.
    ///
    /// Lands on: [FullScreenPopup] over the current route (home stays underneath).
    testWidgets(
      'PL3 YouTube externalplugin opens FullScreenPopup player',
      (tester) async {
        deeplinkScenario(
          'PL3',
          'YouTube plugin → FullScreenPopup (not web/native launch)',
        );
        deeplinkStep(
          'PL3',
          1,
          'Login with yt_plugin whose native+web URLs are youtube.com',
        );
        final plugin = fakeEnabledPlugin(
          name: 'yt_plugin',
          nativeUrl: 'https://www.youtube.com/watch?v=abc',
          webUrl: 'https://www.youtube.com/watch?v=abc',
        );
        await pumpDeeplinkHarness(
          tester,
          login: fakeLoginResponse(activePlugins: [plugin]),
        );
        final context = tester.element(find.text('home'));
        final url = '$kDeeplinkBaseUrl/app/#/externalplugin/yt_plugin';

        deeplinkStep(
          'PL3',
          2,
          'externalPluginRedirection($url, isYoutubeRedirection: true)',
        );
        DeepLinking().externalPluginRedirection(
          context,
          url,
          false,
          isYoutubeRedirection: true,
        );
        await tester.pump();

        deeplinkStep(
          'PL3',
          3,
          'Expect FullScreenPopup (YouTube player) then dismiss',
        );
        expect(find.byType(FullScreenPopup), findsOneWidget);
        Navigator.of(context, rootNavigator: false).pop();
        await tester.pumpAndSettle();
      },
    );
  });
}
