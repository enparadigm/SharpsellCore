/// Shared utilities for [DeepLinking] (`deeplink_redirection.dart`) tests.
///
/// Provides:
/// - URL builders (`featureDeepLink`, `buildMagicAuthUrl`)
/// - Fake login / plugin data
/// - Widget harness (`pumpDeeplinkHarness`)
/// - Step logger (`deeplinkStep`) for readable `flutter test -r expanded` output
/// - mocktail [MockAppLinks] swapped onto public [DeepLinking.appLinks]
///   (no production debug seams required)
library;

import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sharpsell/router/app_router.dart' show AppRouter, globalNavigationKey;
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/deeplink_redirection.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_app_theme.dart';
import 'package:sharpsell/smartsell/models/network/app_link_response.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/models/network/new_home_screen_layout.dart';

// ---------------------------------------------------------------------------
// Constants
// ---------------------------------------------------------------------------

/// QA automation host used across deeplink tests.
const kDeeplinkBaseUrl = 'https://qa-automation-dev.sharpselltech.com';

/// Placeholder magic-link token (not a real credential).
const kMagicToken = 'test-magic-token';

// ---------------------------------------------------------------------------
// Step logging
// ---------------------------------------------------------------------------

/// Prints a numbered scenario step (visible with `flutter test -r expanded`).
void deeplinkStep(String scenarioId, int step, String message) {
  // ignore: avoid_print
  print('[$scenarioId] step $step — $message');
}

/// Prints the scenario title before steps begin.
void deeplinkScenario(String scenarioId, String title) {
  // ignore: avoid_print
  print('\n═══ $scenarioId: $title ═══');
}

// ---------------------------------------------------------------------------
// URL builders
// ---------------------------------------------------------------------------

/// Builds a full in-app feature deeplink: `{base}/app/#/{route}`.
String featureDeepLink(String route) => '$kDeeplinkBaseUrl/app/#/$route';

/// Builds a valid magic-link authenticate URL with encoded `deeplink_url`.
///
/// Shape: `{base}/static/authenticate?magic_link=…&deeplink_url=…`
String buildMagicAuthUrl({
  required String deeplinkUrl,
  String magicLink = kMagicToken,
  bool encodeMagic = true,
}) {
  final magicValue =
      encodeMagic ? Uri.encodeComponent(magicLink) : magicLink;
  return '$kDeeplinkBaseUrl/static/authenticate'
      '?magic_link=$magicValue'
      '&deeplink_url=${Uri.encodeComponent(deeplinkUrl)}';
}

// ---------------------------------------------------------------------------
// Fakes
// ---------------------------------------------------------------------------

/// Minimal logged-in user for redirection / query-param tests.
LoginResponseData fakeLoginResponse({
  List<ActivePlugin?> activePlugins = const [],
  String userId = 'user-1',
}) {
  return LoginResponseData(
    accessToken: 'access-token',
    refreshToken: 'refresh-token',
    user: User(id: userId, firstName: 'Test'),
    metaRules: [],
    activePlugins: activePlugins,
    homeScreenLayout: NewHomeScreenLayout(
      appBar: HomeScreenAppBar(
        actions: [],
        companyName: 'TestCo',
        companyLogoUrl: '',
        isBackButtonVisible: true,
        isSyncButtonVisible: true,
      ),
      tabs: [],
    ),
  );
}

/// Enabled plugin with internal native/web URLs for externalplugin tests.
ActivePlugin fakeEnabledPlugin({
  String name = 'dynamic_dvc',
  String nativeUrl = '$kDeeplinkBaseUrl/native',
  String webUrl = '$kDeeplinkBaseUrl/web',
  bool isNativeOpenInternal = true,
  bool isWebOpenInternal = true,
}) {
  return ActivePlugin(
    id: 1,
    name: name,
    heading: name,
    description: '',
    hint: '',
    iconUrl: '',
    adminUrl: '',
    appUrl: '',
    isEnabled: true,
    appLinkId: 42,
    appLink: AppLinkResponse(
      appLinkId: 42,
      appLinkCode: name,
      name: name,
      displayName: name,
      createdAt: DateTime.utc(2024, 1, 1),
      createdBy: 'test',
      nativeUrl: nativeUrl,
      isNativeSameDomain: false,
      isNativeOpenInternal: isNativeOpenInternal,
      isNativeShareEnabled: false,
      isNativeShareProspectDataEnabled: false,
      nativeShareText: '',
      isWebSameAsNative: false,
      webUrl: webUrl,
      isWebSameDomain: false,
      isWebOpenInternal: isWebOpenInternal,
      isAllowTopUrlRedirection: false,
      isWebShareEnabled: false,
      isWebShareProspectDataEnabled: false,
      webShareText: '',
    ),
  );
}

// ---------------------------------------------------------------------------
// Prefs + widget harness
// ---------------------------------------------------------------------------

/// Initializes mocked prefs (+ optional login) for deeplink tests.
Future<void> initDeeplinkPrefs({
  LoginResponseData? login,
  String companyCode = 'qa',
  Config? config,
}) async {
  SharedPreferences.setMockInitialValues({});
  await SharpsellPreference().init();
  SharpsellPreference().setCompanyCode(companyCode);
  SharpsellPreference().setConfig(
    config ??
        Config(
          baseUrl: kDeeplinkBaseUrl,
          env: 'dev',
        ),
  );
  if (login != null) {
    SharpsellPreference().setLoginNewResponse(login);
  }
  Sharpsell().deepLinkPath = null;
}

/// Lightweight GoRouter + providers so [DeepLinking.deepLinkRedirection] can navigate.
Future<GoRouter> pumpDeeplinkHarness(
  WidgetTester tester, {
  LoginResponseData? login,
  String initialLocation = '/home',
  bool useGlobalNavigatorKey = false,
}) async {
  await initDeeplinkPrefs(login: login);

  final router = GoRouter(
    navigatorKey: useGlobalNavigatorKey ? globalNavigationKey : null,
    initialLocation: initialLocation,
    routes: [
      GoRoute(
        path: '/home',
        name: AppRouter.home,
        builder: (_, __) => const Scaffold(body: Text('home')),
      ),
      GoRoute(
        path: '/courses',
        name: AppRouter.courses,
        builder: (_, __) => const Scaffold(body: Text('courses')),
      ),
      GoRoute(
        path: '/potd',
        name: AppRouter.potd,
        builder: (_, __) => const Scaffold(body: Text('potd')),
      ),
      GoRoute(
        path: '/profile',
        name: AppRouter.profile,
        builder: (_, __) => const Scaffold(body: Text('profile')),
      ),
      GoRoute(
        path: '/${AppRouter.dpeProductListing}',
        name: AppRouter.dpeProductListing,
        builder: (_, __) => const Scaffold(body: Text('dpeProducts')),
      ),
      GoRoute(
        path: '/${AppRouter.dpeFeatureListing}',
        name: AppRouter.dpeFeatureListing,
        builder: (_, state) => Scaffold(
          body: Text(
            'dpeFeatures:${state.uri.queryParameters[AppRouter.argProductId]}',
          ),
        ),
      ),
      GoRoute(
        path: '/${AppRouter.webView}/:${AppRouter.argName}',
        name: AppRouter.webView,
        builder: (context, state) => Scaffold(
          body: Text(
            'web:${state.pathParameters[AppRouter.argName]}'
            '|${state.uri.queryParameters[AppRouter.argAppUrl]}',
          ),
        ),
      ),
      GoRoute(
        path: '/${AppRouter.appToAppLogin}',
        name: AppRouter.appToAppLogin,
        builder: (context, state) => Scaffold(
          body: Text(
            'appToApp:${state.uri.queryParameters[AppRouter.argAuthPayload]}',
          ),
        ),
      ),
      GoRoute(
        path: '/${AppRouter.processSso}',
        name: AppRouter.processSso,
        builder: (context, state) => Scaffold(
          body: Text(
            'processSso:${state.uri.queryParameters['token']}',
          ),
        ),
      ),
    ],
  );

  await tester.pumpWidget(
    MultiProvider(
      providers: [
        Provider<SharpsellPreference>.value(value: SharpsellPreference()),
        ChangeNotifierProvider<SmartsellAppTheme>(
          create: (_) => SmartsellAppTheme(),
        ),
      ],
      child: MaterialApp.router(
        routerConfig: router,
      ),
    ),
  );
  await tester.pumpAndSettle();
  return router;
}

/// Flushes FToast timers so widget tests do not fail on pending timers.
Future<void> flushToasts(WidgetTester tester) async {
  Toast.removeAllExistingToasts();
  ToastNew.removeAllExistingToasts();
  await tester.pump(const Duration(seconds: 3));
}

// ---------------------------------------------------------------------------
// mocktail — mock public [DeepLinking.appLinks] (no prod seams)
// ---------------------------------------------------------------------------

/// mocktail double for [AppLinks], assigned to [DeepLinking.appLinks].
class MockAppLinks extends Mock implements AppLinks {}

AppLinks? _previousAppLinks;

/// Installs [mock] on [DeepLinking.appLinks]. Call [restoreDeeplinkAppLinks] in tearDown.
void installMockAppLinks(MockAppLinks mock) {
  _previousAppLinks ??= DeepLinking.appLinks;
  DeepLinking.appLinks = mock;
}

/// Restores the previous [DeepLinking.appLinks] instance after tests.
void restoreDeeplinkAppLinks() {
  if (_previousAppLinks != null) {
    DeepLinking.appLinks = _previousAppLinks!;
    _previousAppLinks = null;
  }
}
