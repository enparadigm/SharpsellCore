import 'dart:async';
import 'dart:ui';

// import 'package:device_preview/device_preview.dart';
import 'package:event_bus/event_bus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/components/draggable_action_button.dart';
import 'package:sharpsell/module/module_name.dart';
import 'package:sharpsell/module/module_registry.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/web_message_event.dart';
import 'package:sharpsell/smartsell/app/common_widgets/co_pilot_floating_button.dart';
import 'package:sharpsell/smartsell/app/common_widgets/watermark_widget.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/models/app_model.dart';
import 'package:sharpsell/smartsell/app/providers/lead_context_notifier.dart';
import 'package:sharpsell/smartsell/app/providers/watermark_state_notifier.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/home_screen_body_widget_details.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_app_texts.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_app_theme.dart';
import 'package:sharpsell/smartsell/database/analytics_events.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:universal_platform/universal_platform.dart';

final globalParentKey = GlobalKey<ScaffoldMessengerState>();
final EventBus sharpSellEventBus = EventBus();

class SmartsellApp extends StatefulWidget {
  final String? route;
  final String? arg;

  const SmartsellApp({Key? key, this.route, this.arg}) : super(key: key);

  @override
  State<SmartsellApp> createState() => _SmartsellAppState();
}

class _SmartsellAppState extends State<SmartsellApp> {
  @override
  void initState() {
    super.initState();
    // For debug & profile mode
    if (!kReleaseMode) {
      AppRouter().init(route: widget.route, arg: widget.arg);
    }
  }

  @override
  Widget build(BuildContext context) {
    // This is added so that in case of hot reload the app stays on the same page
    if (kReleaseMode || Config.isSdk) {
      AppRouter().init(route: widget.route, arg: widget.arg);
    }
    return MultiProvider(
      providers: [
        Provider<SharpsellPreference>(create: (_) => SharpsellPreference()),
        ChangeNotifierProvider<SmartsellAppTheme>(
          create: (c) =>
              SmartsellAppTheme(companyInfo: c.preferences.getCompanyInfo()),
        ),
        ChangeNotifierProvider<HomeScreenBodyWidgetDetails>(
          create: (c) => HomeScreenBodyWidgetDetails(
              c.preferences.getLoginNewData()?.homeScreenLayout),
        ),
        ChangeNotifierProvider<SmartsellAppTexts>(
          create: (c) => SmartsellAppTexts(c),
        ),
        Provider<SmartsellDatabase>(create: (_) => OpenSmartSellDb.db),
        Provider<AnalyticsDb>(create: (_) => OpenAnalyticsDb.db),
        Provider<SharpsellApiService>(create: (_) => SharpsellApiService()),
        Provider<Analytics>(create: (_) => Analytics()),
        Provider<AppRouter>(create: (_) => AppRouter()),
        ChangeNotifierProvider<WatermarkStateNotifier>(
            create: (context) =>
                WatermarkStateNotifier(context.read<SharpsellPreference>())),
        ChangeNotifierProvider<LeadContextNotifier>(
          create: (context) => LeadContextNotifier(),
        ),
        Provider<AppModel>(create: (_) => AppModel()),
        ...ModuleRegistry.allProviders,
      ],
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Consumer<WatermarkStateNotifier>(builder: (context, watermarkNotifier, _) {
          return Stack(
            fit: StackFit.expand,
            children: [
              _MyApp(route: widget.route, arg: widget.arg),
              if (watermarkNotifier.showWatermark) const WatermarkWidget(),
              const DraggableActionButton(),
              if (ModuleRegistry.isAvailable(SharpsellModuleName.copilot))
                const CoPilotFloatingButton(),
            ],
          );
        }),
      ),
    );
  }
}

class _MyApp extends StatefulWidget {
  final String? route;
  final String? arg;

  const _MyApp({Key? key, this.route, this.arg}) : super(key: key);

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<_MyApp> {
  late StreamSubscription _backEventStreamSub;

  @override
  void initState() {
    super.initState();
    WebMessageEventStream().initialise();
    _backEventStreamSub = WebMessageEventStream().listen(
      onMessageEvent: (data) async {
        if (data == 'goBack') {
          Future.delayed(Duration.zero, () {
            try {
              RouterCommands.pop(context);
            } on Exception catch (e) {
              Log.e("Sharpsell - Cannot go back : $e");
            }
          });
        }
      },
    );
  }

  @override
  void dispose() {
    _backEventStreamSub.cancel();
    WebMessageEventStream().dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final SmartsellAppTheme appTheme = context.watch<SmartsellAppTheme>();
    // if (UniversalPlatform.isWeb && kDebugMode) {
    //   return DevicePreview(
    //     builder: (context) => MaterialApp.router(
    //       title: const String.fromEnvironment('appName'),
    //       locale: DevicePreview.locale(context),
    //       builder: DevicePreview.appBuilder,
    //       scaffoldMessengerKey: globalParentKey,
    //       useInheritedMediaQuery: true,
    //       scrollBehavior: AppScrollBehavior(),
    //       theme: appTheme.themeData,
    //       routeInformationProvider: AppRouter().router.routeInformationProvider,
    //       routeInformationParser: AppRouter().router.routeInformationParser,
    //       routerDelegate: AppRouter().router.routerDelegate,
    //     ),
    //   );
    // } else {
    return SafeArea(
      top: false,
      child: MaterialApp.router(
        locale: const Locale('en', ''),
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('en', 'GB'), // English, UK// Arabic, UAE
          Locale('en', 'IN'), // English, India
        ],
        scaffoldMessengerKey: globalParentKey,
        scrollBehavior: AppScrollBehavior(),
        debugShowCheckedModeBanner: false,
        theme: appTheme.themeData.copyWith(
          colorScheme: appTheme.themeData.colorScheme
              .copyWith(secondary: appTheme.brandPrimaryLight),
          pageTransitionsTheme: !UniversalPlatform.isWeb
              ? const PageTransitionsTheme(
                  builders: <TargetPlatform, PageTransitionsBuilder>{
                    TargetPlatform.android: ZoomPageTransitionsBuilder(),
                    TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
                  },
                )
              : null,
        ),
        builder: (context, child) {
          return ModuleRegistry.wrapApp(
            context,
            child ?? const SizedBox.shrink(),
          );
        },
        routeInformationProvider: AppRouter().router.routeInformationProvider,
        routeInformationParser: AppRouter().router.routeInformationParser,
        routerDelegate: AppRouter().router.routerDelegate,
      ),
    );
    // }
  }
}

class AppScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
      };
}
