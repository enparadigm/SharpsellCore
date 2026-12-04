import 'dart:async';
import 'dart:collection';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'package:sharpsell/components/sharpsell_easy_debounce/easy_debounce.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:sharpsell/smartsell/app/common_tasks/action_intent.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/deeplink_redirection.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/string_helper.dart';
import 'package:sharpsell/smartsell/app/common_tasks/logout.dart';
import 'package:sharpsell/smartsell/app/common_tasks/native_channel.dart';
import 'package:sharpsell/smartsell/app/common_tasks/sharpsell_analytics/device_info.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_tasks/web_message_event.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/commwiz_share.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell/smartsell/features/sharpsell_web_view/applink_web_blob_converter.dart';
import 'package:sharpsell/smartsell/models/network/app_link_response.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/standard_components/breadcrums.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/standard_layout.dart';
import 'package:sharpsell/standard_components/standard_mobile_app_bar.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:sharpsell/util/aes_util.dart';
import 'package:universal_platform/universal_platform.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webviewx_plus/webviewx_plus.dart';

class SharpsellWebView extends StatefulWidget {
  String url;
  final String widgetName;
  final String id;
  AppLinkResponse? appLinkResponse;

  SharpsellWebView({
    required this.url,
    required this.widgetName,
    required this.id,
    this.appLinkResponse,
    Key? key,
  }) : super(key: key);

  @override
  State<SharpsellWebView> createState() => _SharpsellWebViewState();
}

class _SharpsellWebViewState extends State<SharpsellWebView> {
  bool isLoading = false;
  WebViewXController? webViewController;
  InAppWebViewController? mobileViewController;
  StreamSubscription? _tokenExpiryStreamSub;
  String baseUrlHost = "";

  bool get isLoginScreen => widget.widgetName == "Login";

  @override
  void dispose() {
    if (UniversalPlatform.isWeb) {
      if (_tokenExpiryStreamSub != null) {
        _tokenExpiryStreamSub!.cancel();
      }
      webViewController!.dispose();
    }

    super.dispose();
  }

  @override
  void initState() {
    super.initState();

    Future.delayed(Duration.zero, () {
      if (mounted) {
        if (widget.appLinkResponse == null && !isLoginScreen) {
          context.api.getAppLinkDetails(int.tryParse(widget.id) ?? 0).then((value) {
            if (value.data.appLinks.isNotEmpty) {
              widget.appLinkResponse = value.data.appLinks[0];
              if (UniversalPlatform.isWeb) {
                setState(() {});
              }
            }
          });
        }
      }
    });

    baseUrlHost = Sharpsell().getBaseHostUrl();
    if (UniversalPlatform.isAndroid) {
      AndroidInAppWebViewController.setWebContentsDebuggingEnabled(true);
    }

    if (!isLoginScreen) {
      final String platform = UniversalPlatform.isWeb
          ? ActionIntent.isMobileOrTabletBrowser()
                ? "mobile-web"
                : "web"
          : "mobile";
      final String separator = widget.url.contains("?") ? "&" : "?";
      final String commwizShareParam = widget.url.toLowerCase().contains("reactdpe")
          ? "&isCommwizShareEnabled=${CommwizShareConfigHelper.isShareEnabled}"
          : "";
      widget.url =
          "${widget.url}${separator}platform=$platform&applink_id=${widget.id}$commwizShareParam";
    }
  }

  /// Camera and microphone need a runtime grant. Anything else, including
  /// geolocation, is denied. The file picker does not come through here.
  ///
  /// permission_handler does not prompt correctly inside the iOS SDK, so that
  /// case goes through [NativeChannel]. Android (app and SDK) and the iOS app
  /// stay on permission_handler.
  Future<PermissionResponse> _onPermissionRequest(
    InAppWebViewController controller,
    PermissionRequest request,
  ) async {
    final resources = request.resources;
    final wantsCamera = resources.contains(PermissionResourceType.CAMERA) ||
        resources.contains(PermissionResourceType.CAMERA_AND_MICROPHONE);
    final wantsMicrophone = resources.contains(PermissionResourceType.MICROPHONE) ||
        resources.contains(PermissionResourceType.CAMERA_AND_MICROPHONE);
    final bool isIosSdk = Config.isSdk && UniversalPlatform.isIOS;

    final bool isGranted;
    if (wantsCamera) {
      final bool cameraGranted = isIosSdk
          ? await NativeChannel.requestCameraPermissionForIOS()
          : (await Permission.camera.request()).isGranted;
      if (wantsMicrophone) {
        final bool microphoneGranted = isIosSdk
            ? await NativeChannel.requestMicrophonePermissionForIOS()
            : (await Permission.microphone.request()).isGranted;
        isGranted = cameraGranted && microphoneGranted;
      } else {
        isGranted = cameraGranted;
      }
    } else if (wantsMicrophone) {
      isGranted = isIosSdk
          ? await NativeChannel.requestMicrophonePermissionForIOS()
          : (await Permission.microphone.request()).isGranted;
    } else {
      return PermissionResponse(
        resources: resources,
        action: PermissionResponseAction.DENY,
      );
    }

    return PermissionResponse(
      resources: resources,
      action: isGranted ? PermissionResponseAction.GRANT : PermissionResponseAction.DENY,
    );
  }

  BuildContext? buildContext;

  @override
  Widget build(BuildContext context) {
    buildContext = context;
    if (context.getBreakPoint == BreakPoint.mobile) {
      return Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: StandardMobileAppBar(title: widget.widgetName),
        body: SizedBox(
          width: MediaQuery.of(context).size.width,
          height:
              MediaQuery.of(context).size.height -
              MediaQuery.of(context).padding.top -
              kToolbarHeight, // 56 is app bar height + 24 appbar
          child: Stack(
            children: [
              LayoutBuilder(
                builder: (context, constraint) {
                  return getUniversalWebView(
                    webURL: widget.url,
                    onPageFinished: (_) {
                      // setState(() => isLoading = false);
                      // super.dispose();
                    },
                    constraint: constraint,
                  );
                },
              ),
              if (isLoading) const Center(child: CircularLoader()),
            ],
          ),
        ),
      );
    } else {
      return Scaffold(
        body: SafeArea(
          child: StandardLayout(
            currentRoute: widget.widgetName,
            settings: PageHeaderSettings(title: widget.widgetName, isBackVisible: true),
            breadcrumbs: [
              Breadcrum(title: 'Home', function: () => RouterCommands.goToHome(context)),
              Breadcrum(title: widget.widgetName, function: () => null),
            ],
            child: LayoutBuilder(
              builder: (context, constraint) {
                return getUniversalWebView(
                  webURL: widget.url,
                  onPageFinished: (_) {
                    // setState(() => isLoading = false);
                    // super.dispose();
                  },
                  constraint: constraint,
                );
              },
            ),
          ),
        ),
      );
    }
  }

  Widget getUniversalWebView({
    required Function(String src) onPageFinished,
    required BoxConstraints constraint,
    required String webURL,
  }) {
    final loginResponse = context.preferences.getLoginNewData();
    if (loginResponse != null ||
        webURL.contains("/verify") ||
        webURL.contains("/authenticate?magic_link=") ||
        webURL.contains("/oauth/callback") ||
        webURL.contains("/processSso")) {
      Log.i("Sharpsell - Loading WebView for $webURL");

      if (webURL.contains("/authenticate?magic_link=")) {
        webURL = webURL.replaceAll(
          "authenticate?magic_link=",
          "authenticate?is_mobile=true&magic_link=",
        );
      }

      ///Data which will be stored in cookies
      Map<String, dynamic> clientData = {};
      if (!UniversalPlatform.isWeb) {
        clientData = loginResponse?.clientMetaData ?? {};
        var deviceInfo = DeviceInfo();
        deviceInfo.getDeviceInfo();
        if (clientData.keys.isEmpty) {
          clientData = SharpsellPreference().getClientDataJson() ?? {};
        }
        clientData["deviceId"] = deviceInfo.deviceId;
      }
      final Map<String, dynamic> loginData = {
        "access_token": loginResponse?.accessToken,
        "refresh_token": loginResponse?.refreshToken,
        "user_data": loginResponse != null
            ? AESUtil().encrypt(
                jsonEncode({
                  "designation": "",
                  "first_name": loginResponse.user.firstName ?? "empty",
                  "last_name": loginResponse.user.lastName ?? "empty",
                  "profile_image_url": loginResponse.user.profileImageUrl ?? "",
                  "country_code": loginResponse.user.countryCode ?? "",
                  "external_unique_id": loginResponse.user.externalUniqueId ?? "",
                  "id": loginResponse.user.id,
                  "reporting_to": loginResponse.user.reportingTo,
                  "email": loginResponse.user.email,
                  "phone": loginResponse.user.phone,
                }),
              )
            : null,
        "is_web_platform": UniversalPlatform.isWeb,
        "client_data": clientData,
      };
      // print(loginResponse?.clientMetaData ?? {});
      if (UniversalPlatform.isWeb) {
        return WebViewX(
          webSpecificParams: WebSpecificParams(
            webAllowFullscreenContent: false,
            additionalAllowOptions: const [
              'accelerometer',
              'clipboard-write',
              'encrypted-media',
              'gyroscope',
              'picture-in-picture',
              'camera',
              'microphone',
            ],
            additionalSandboxOptions: [
              'allow-downloads',
              'allow-forms',
              'allow-modals',
              'allow-orientation-lock',
              'allow-pointer-lock',
              'allow-popups',
              'allow-popups-to-escape-sandbox',
              'allow-presentation',
              'allow-same-origin',
              if (widget.appLinkResponse?.isAllowTopUrlRedirection ?? true) 'allow-top-navigation',
              if (widget.appLinkResponse?.isAllowTopUrlRedirection ?? true)
                'allow-top-navigation-by-user-activation',
            ],
          ),
          height: constraint.maxHeight,
          width: constraint.maxWidth,
          onPageFinished: onPageFinished,
          initialContent: "$webURL&user_id=${SharpsellPreference().getLoginNewData()?.user.id}",
          onPageStarted: (src) {
            final Config? config = SharpsellPreference().getConfig();
            if (src.contains("${config?.baseUrl}/app")) {
              _deepLinkRedirection(src);
            }
          },
          onWebViewCreated: (controller) async {
            webViewController = controller;
            await initialiseWebView(
              webURL: "$webURL&user_id=${SharpsellPreference().getLoginNewData()?.user.id}",
              loginData: loginData,
            );
          },
        );
      } else {
        // Do not Uri.decodeFull the full URL: nested magic_link / deeplink_url
        // percent-encoding (%23, %3F, %26) must stay encoded or Android truncates at #.
        final String url = "$webURL&user_id=${SharpsellPreference().getLoginNewData()?.user.id}";

        return InAppWebView(
          initialUrlRequest: URLRequest(url: WebUri.uri(Uri.parse(url))),
          onLoadResource: (controller, resource) {
            print(resource.url);
          },
          initialOptions: InAppWebViewGroupOptions(
            ios: IOSInAppWebViewOptions(
                sharedCookiesEnabled: true,
                minimumZoomScale: 1.0,
                maximumZoomScale: 1.0,
                allowsInlineMediaPlayback: true),
            android: AndroidInAppWebViewOptions(
              useHybridComposition: true,
            ),
            crossPlatform: InAppWebViewOptions(
              javaScriptEnabled: true,
              mediaPlaybackRequiresUserGesture: false,
              useShouldOverrideUrlLoading: true,
              supportZoom: true,
              useOnDownloadStart: true,
            ),
          ),
          onConsoleMessage: (InAppWebViewController controller, ConsoleMessage consoleMessage) {
            print(consoleMessage.message);
          },
          onWebViewCreated: (controller) async {
            mobileViewController = controller;

            mobileViewController!.addJavaScriptHandler(
              handlerName: 'authHandler',
              callback: (args) {
                final String data = json.encode(loginData).replaceAll("\\\\", "\\");
                // return data to the JavaScript side!
                return data;
              },
            );

            mobileViewController!.addJavaScriptHandler(
              handlerName: "blobToBase64Handler",
              callback: (data) async {
                if (data.isNotEmpty) {
                  final String receivedFileInBase64 = data[0].toString();
                  String message = data[2].toString();
                  message = message.replaceAll('\\"', '"');
                  final Map<String, dynamic> shareData =
                      jsonDecode(message) as Map<String, dynamic>;
                  shareData["data"] = receivedFileInBase64;
                  shareData["type"] = "base64";
                  handlePostMessage(jsonEncode(shareData));
                }
              },
            );
            mobileViewController!.removeJavaScriptHandler(handlerName: "postMessage");

            mobileViewController!.addJavaScriptHandler(
              handlerName: "postMessage",
              callback: (data) async {
                print("handlerName:${data[0]}");
                EasyDebounce.debounce('webviewPostMessage', const Duration(milliseconds: 500),
                    () async {
                  handlePostMessage(data[0] as String);
                });
              },
            );

            await mobileViewController!.addWebMessageListener(
              WebMessageListener(
                jsObjectName: "webview1",
                onPostMessage: (message, sourceOrigin, isMainFrame, replyProxy) {
                  print("message${message}");
                  EasyDebounce.debounce(
                    'webviewPostMessage',
                    const Duration(milliseconds: 500),
                    () async {
                      handlePostMessage(message?.data.toString() ?? "{}");
                    },
                  );
                },
              ),
            );

            mobileViewController!.addJavaScriptHandler(
              handlerName: 'tokenExpiryLogout',
              callback: (args) {
                Logout.logout(context);
              },
            );
          },
          onPermissionRequest: _onPermissionRequest,
          onDownloadStartRequest:
              (InAppWebViewController controller, DownloadStartRequest downloadStartRequest) async {
                final jsContent = await rootBundle.loadString(
                  "packages/sharpsell/assets/js/base64.js",
                );
                await controller.evaluateJavascript(
                  source: jsContent.replaceAll(
                    "blobUrlPlaceholder",
                    downloadStartRequest.url.toString(),
                  ),
                );
              },
          onLoadStart: (controller, url) async {
            final CookieManager cookie = CookieManager.instance();
            await cookie.setCookie(
              url: WebUri.uri(
                Uri.parse("$webURL&user_id=${SharpsellPreference().getLoginNewData()?.user.id}"),
              ),
              name: 'login_response',
              value: json.encode(loginData),
            );
          },
          onLoadStop: (controller, url) async {
            onPageFinished("");
          },
          onLoadError: (controller, url, code, message) {},
          onLoadHttpError: (controller, url, code, message) {},
          shouldOverrideUrlLoading: (controller, navigationAction) async {
            final uri = navigationAction.request.url!;
            String url = uri.toString();
            url = url.replaceAll("sharpsell://", "https://");
            final Config? config = SharpsellPreference().getConfig();
            if (url.startsWith("${config?.baseUrl}/app")) {
              final RouteMatch lastMatch = GoRouter.of(
                buildContext!,
              ).routerDelegate.currentConfiguration.last;
              final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
                  ? lastMatch.matches
                  : GoRouter.of(buildContext!).routerDelegate.currentConfiguration;
              final String location = matchList.uri.toString();
              if (location.contains("/web")) {
                _deepLinkRedirection(uri.toString());
              }
              return NavigationActionPolicy.CANCEL;
            } else if (![
              "http",
              "https",
              "file",
              "chrome",
              "data",
              "javascript",
              "about",
            ].contains(uri.scheme)) {
              if (await canLaunchUrl(uri)) {
                // Launch the App
                await launchUrl(uri);
                // and cancel the request
                return NavigationActionPolicy.CANCEL;
              }
            } else if (uri.queryParameters['external'] == 'true') {
              await ActionIntent.openUrl(context: context, url: uri.toString());
              return NavigationActionPolicy.CANCEL;
            }
            return NavigationActionPolicy.ALLOW;
          },
          gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{}
            ..add(Factory<DragGestureRecognizer>(() => VerticalDragGestureRecognizer())),
        );
      }
    } else {
      Log.e("Sharpsell - Config or loginResponse or company info are null");
      return Container();
    }
  }

  Future<void> handlePostMessage(String message) async {
    try {
      final Map<String, dynamic> shareData = jsonDecode(message) as Map<String, dynamic>;
      bool isWhatsapp = shareData["method"] == "dynamo-whatsapp";
      print('surya : shareData string: ${shareData.toString()}');
      print('surya : shareData: ${shareData["method"]}');

      if ([
        "dynamo-share-via",
        "dynamo-download",
        "dynamo-whatsapp",
        "dynamo-analytics",
        "open-third-party-app",
      ].contains(shareData["method"])) {
        if ((UniversalPlatform.isWeb && (widget.appLinkResponse?.isWebShareEnabled ?? false)) ||
            (!UniversalPlatform.isWeb && (widget.appLinkResponse?.isNativeShareEnabled ?? false)) ||
            shareData["method"] == "dynamo-analytics" ||
            _shouldOpenCommwizShare(shareData["method"] as String?)) {
          bool isProspectDataEnabled =
              (UniversalPlatform.isWeb
                  ? widget.appLinkResponse?.isWebShareProspectDataEnabled
                  : widget.appLinkResponse?.isNativeShareProspectDataEnabled) ??
              false;

          String type = shareData["type"] as String;
          String data = shareData["data"] as String;
          String shareText = (shareData["shareText"] as String?) ?? "";

          if (shareText.isEmpty) {
            shareText = widget.appLinkResponse?.nativeShareText ?? "";
          }

          shareText = context.appModel.userSignature.value!.replaceSignaturePlaceHolders(shareText);
          HashMap<String, dynamic> analyticsEventData = HashMap();

          String eventName = "";
          try {
            Map<String, dynamic> analyticsData =
                (shareData["analytics"] as Map<String, dynamic>) ?? Map();
            if (analyticsData.isNotEmpty) {
              analyticsEventData.addAll(analyticsData);
              if (analyticsData.containsKey("analytics_event_name")) {
                if (analyticsData["analytics_event_name"] != null) {
                  String name = analyticsData["analytics_event_name"].toString();
                  if (name.isNotEmpty) {
                    eventName = name;
                  }
                }
              }
            }
          } catch (e) {
            print(e);
          }

          if (eventName.isEmpty) {
            if (shareData["method"] == "dynamo-download") {
              eventName = Analytics.eventApplinkDownloadEvent;
            } else if (shareData["method"] == "dynamo-share-via") {
              eventName = context.isDesktopBrowser
                  ? Analytics.eventApplinkDownloadEvent
                  : Analytics.eventApplinkShareViaEvent;
            } else if (shareData["method"] == "dynamo-whatsapp") {
              eventName = context.isDesktopBrowser
                  ? Analytics.eventApplinkDownloadEvent
                  : context.isMobileOrTabletBrowser
                  ? Analytics.eventApplinkShareViaEvent
                  : Analytics.eventApplinkWhatsappEvent;
            } else if (shareData["method"] == "dynamo-analytics") {
              eventName = Analytics.eventApplinkAnalyticsEvent;
            }
          }
          if (widget.appLinkResponse != null) {
            Map<String, dynamic> appLinkMap = widget.appLinkResponse?.toJson() ?? {};
            appLinkMap[Analytics.propertyAppLinkName] = widget.appLinkResponse?.name ?? "";
            appLinkMap[Analytics.propertyAppLinkDisplayName] =
                widget.appLinkResponse?.displayName ?? "";
            analyticsEventData.addAll(appLinkMap);
          }

          analyticsEventData.addAll({
            "IsContactNameEmpty": (shareData["prospectName"] ?? "").toString().isEmpty,
            "IsContactNumberNumberEmpty": (shareData["prospectNumber"] ?? "").toString().isEmpty,
            "prospect_name": (shareData["prospectName"] ?? "").toString(),
            "prospect_number": (shareData["prospectNumber"] ?? "").toString(),
            "ShareText": UniversalPlatform.isWeb ? "" : shareText,
            "ShareVia": context.isDesktopBrowser
                ? "download"
                : isWhatsapp && !context.isMobileOrTabletBrowser
                ? "Whatsapp"
                : "ShareTray",
          });
          if (type == "event") {
            analyticsEventData.remove("ShareText");
            analyticsEventData.remove("ShareVia");
            context.analytics.sendEvent(eventName, analyticsEventData);
          } else {
            if (_shouldOpenCommwizShare(shareData["method"] as String?)) {
              final String fileName = (shareData["name"] as String?) ?? '';
              final String? prospectName = isProspectDataEnabled
                  ? shareData["prospectName"] as String?
                  : null;
              final String? prospectNumber = isProspectDataEnabled
                  ? shareData["prospectNumber"] as String?
                  : null;

              // Web `blob:` URLs are not Dart-fetchable in every browser.
              // Convert to a data-URL, then open CommWiz as `type=base64`.
              if (type == "blob" && UniversalPlatform.isWeb && !_isHttpUrl(data)) {
                final String? converted = await convertApplinkBlobToBase64(blobUrl: data);
                if (converted == null || converted.isEmpty) {
                  Log.e(
                    "Sharpsell - CommWiz web blob conversion failed; opening sheet without file bytes",
                  );
                  await _openCommwizShareWithoutFile(
                    fileName: fileName,
                    prospectName: prospectName,
                    prospectNumber: prospectNumber,
                    pluginProperties: analyticsEventData,
                    shareText: shareText,
                  );
                  return;
                }
                type = "base64";
                data = converted;
              }

              // Native blob must be converted via JS first; skip until
              // blobToBase64Handler calls this again with base64.
              if (!(type == "blob" && !UniversalPlatform.isWeb)) {
                final bool opened = await _openCommwizShare(
                  type: type,
                  data: data,
                  fileName: fileName,
                  prospectName: prospectName,
                  prospectNumber: prospectNumber,
                  pluginProperties: analyticsEventData,
                  shareText: shareText,
                );
                if (opened) return;
                Log.e("Sharpsell - CommWiz could not open share for type=$type");
                return;
              }
            }
            if (type == "blob") {
              if (UniversalPlatform.isWeb) {

                await Utility().shareOrDownload(
                  context: context,
                  prospectNumber: shareData["prospectNumber"] as String,
                  prospectName: shareData["prospectName"] as String,
                  isProspectDataEnabled: isProspectDataEnabled,
                  fileName: shareData["name"] as String,
                  urlOrClipboardContent: data,
                  analyticsEventData: analyticsEventData,
                  eventName: eventName,
                  isBlobUrl: true,
                  isPdfContent: (shareData["name"] as String).endsWith(".pdf"),
                  shareText: shareText,
                  featureName: "external_plugin",
                  isWhatsAppShare: isWhatsapp,
                );
              } else {
                final jsContent = await rootBundle.loadString(
                  "packages/sharpsell/assets/js/base64_postmessage.js",
                );
                await mobileViewController!.evaluateJavascript(
                  source: jsContent
                      .replaceAll("blobUrlPlaceholder", data)
                      .replaceAll("postMessagePlaceholder", message.replaceAll('"', '\\"')),
                );
              }
            } else if (type == "base64") {
              await Utility().shareOrDownload(
                context: context,
                prospectNumber: shareData["prospectNumber"] as String,
                prospectName: shareData["prospectName"] as String,
                isProspectDataEnabled: isProspectDataEnabled,
                base64ExternalData: data,
                fileName: shareData["name"] as String,
                analyticsEventData: analyticsEventData,
                isBase64File: true,
                shareText: shareText,
                eventName: eventName,
                featureName: "external_plugin",
                isWhatsAppShare: isWhatsapp,
              );
            } else if (type == "text") {
            
              await Utility().shareOrDownload(
                context: context,
                prospectNumber: shareData["prospectNumber"] as String,
                prospectName: shareData["prospectName"] as String,
                isProspectDataEnabled: isProspectDataEnabled,
                onlyStep1Required: true,
                urlOrClipboardContent: Sharpsell().getTrackContentEnabled()
                    ? data
                    : "$shareText $data",
                isContainsFile: false,
                analyticsEventData: analyticsEventData,
                fileName: shareData["name"] as String,
                isClipboardContent: true,
                shareText: Sharpsell().getTrackContentEnabled() ? shareText : "$shareText $data",
                eventName: eventName,
                featureName: "external_plugin",
                isWhatsAppShare: isWhatsapp,
              );
            }
          }
        } else if (shareData["method"] == "open-third-party-app") {
          if (!UniversalPlatform.isWeb) {
            String? packageName = shareData["packageName"] as String?;
            String? urlScheme = shareData["urlScheme"] as String?;
            Map<String, dynamic>? params = (shareData["params"] as Map?)?.map(
              (key, value) => MapEntry(key.toString(), value.toString()),
            );
            if (params != null && params.containsKey("web_url")) {
              params.remove("web_url");
            }

            if (params != null && params.containsKey("encrypted_properties")) {
              final encryptedPropsRaw = params["encrypted_properties"];
              if (encryptedPropsRaw is String) {
                try {
                  String jsonString = encryptedPropsRaw;
                  if (jsonString.startsWith('[') && jsonString.endsWith(']')) {
                    if (!jsonString.contains('"')) {
                      jsonString = jsonString
                          .replaceAll('[', '["')
                          .replaceAll(']', '"]')
                          .replaceAll(',', '","');
                    }
                  }
                  final decoded = jsonDecode(jsonString);
                  if (decoded is List) {
                    params["encrypted_properties"] = decoded;
                  }
                } catch (e) {
                  try {
                    String rawString = encryptedPropsRaw.trim();
                    if (rawString.startsWith('[') && rawString.endsWith(']')) {
                      rawString = rawString.substring(1, rawString.length - 1);
                      List<String> items = rawString.split(',').map((item) => item.trim()).toList();
                      params["encrypted_properties"] = items;
                    }
                  } catch (fallbackError) {
                    print("Fallback parsing also failed: $fallbackError");
                  }
                }
              }
            }
            if (params != null && params.containsKey("encrypted_properties")) {
              for (final key in params["encrypted_properties"] as List<dynamic>) {
                params[key.toString()] = AESUtil().decrypt(
                  params[key] as String? ?? "",
                  useSubdomainKey: true,
                );
              }
            }

            String? storeUrl = UniversalPlatform.isAndroid
                ? (shareData["storeUrl"] is Map
                      ? shareData["storeUrl"]["android"] as String?
                      : null)
                : (shareData["storeUrl"] is Map ? shareData["storeUrl"]["ios"] as String? : null);

            Map<String, String>? stringParams;
            if (params != null) {
              stringParams = params.map(
                (key, value) => MapEntry(key.toString(), value?.toString() ?? ''),
              );
            }
            Navigator.pop(context);
            await NativeChannel.openThirdPartyApp(
              packageName: packageName,
              urlScheme: urlScheme,
              params: stringParams,
              storeUrl: storeUrl,
            );
          } else {
            Map<String, String>? params = (shareData["params"] as Map?)?.map(
              (key, value) => MapEntry(key.toString(), value.toString()),
            );
            final webUrl = params?["web_url"];
            if (webUrl != null && webUrl.isNotEmpty) {
              ActionIntent.openUrl(context: context, url: webUrl);
            } else {
              ToastNew.show(
                context: context,
                title: 'Web URL is not provided.',
                type: ToastType.error,
              );
              return;
            }
          }
        } else {
          ToastNew.show(
            context: context,
            title: 'This option has been disabled by an admin.',
            type: ToastType.error,
          );
        }
      }
    } on Exception catch (e) {
      Log.e("Sharpsell - Poster message event error - $e");
    }
  }

  Future<void> initialiseWebView({
    required String webURL,
    required Map<String, dynamic> loginData,
  }) async {
    Log.i("Sharpsell - Loading WebView for $webURL");

    _tokenExpiryStreamSub = WebMessageEventStream().listen(
      onMessageEvent: (data) async {
        // print("getting data from postmessage");
        // print(data);
        if (data == "rd-token-expiry-logout") {
          Logout.logout(context);
        } else {
          handlePostMessage(data);
        }
      },
    );

    String data = json.encode(loginData).replaceAll("\n", "\\n");
    data = json.encode(loginData).replaceAll('"', '\\"');
    Log.i("Sharpsell - Data to be set on Cookie - $data");
    if (UniversalPlatform.isWeb) {
      await webViewController!.loadContent(webURL).then((value) async {
        await webViewController!.loadContent(webURL).then((value) async {
          await webViewController!
              .evalRawJavascript(
                "document.cookie = 'login_response=$data;domain=$baseUrlHost;path=/;secure'",
              )
              .then((value) async {
                Log.i("Sharpsell - Cookie set successfully and value is $value");
                webViewController!.loadContent(webURL);
              });
        });
      });
    }
  }

  /// Whether this Dynamo postMessage should open CommWiz instead of native
  /// share / download.
  ///
  /// Only `dynamo-share-via`, `dynamo-download`, and `dynamo-whatsapp` are
  /// intercepted, and only when CommWiz share is enabled. Analytics and
  /// third-party-app messages keep the original path.
  bool _shouldOpenCommwizShare(String? method) {
    if (!CommwizShareConfigHelper.isShareEnabled) return false;
    return method == 'dynamo-share-via' ||
        method == 'dynamo-download' ||
        method == 'dynamo-whatsapp';
  }

  bool _isHttpUrl(String value) {
    final String trimmed = value.trim().toLowerCase();
    return trimmed.startsWith('http://') || trimmed.startsWith('https://');
  }

  /// Opens CommWiz when the applink file cannot be read (web `blob:`).
  Future<void> _openCommwizShareWithoutFile({
    required String fileName,
    String? prospectName,
    String? prospectNumber,
    required Map<String, dynamic> pluginProperties,
    String shareText = '',
  }) async {
    if (!mounted) return;
    final Map<String, dynamic> properties = Map<String, dynamic>.from(pluginProperties);
    properties[Analytics.propertyShareMedium] = Analytics.analyticsShareViaCommwiz;
    await CommwizShare.show(
      context,
      content: CommwizShareContent(
        pluginName: 'dynamic-presentation',
        contentType: CommwizShareContent.typeFromFileName(
          fileName,
          fallback: CommwizShareContentType.document,
        ),
        shareText: shareText,
      ),
      pluginSuffix: Analytics.commwizPluginSuffixAppLink,
      pluginProperties: properties,
      prospectName: prospectName,
      prospectNumber: prospectNumber,
    );
  }

  /// Opens the CommWiz share sheet for an applink payload.
  ///
  /// Returns `false` when content cannot be built. Native `blob` payloads
  /// must be converted to base64 via JS first; this is not called for
  /// those until the second pass. Web `blob:` URLs are converted to a
  /// data-URL by [convertApplinkBlobToBase64] before this runs.
  Future<bool> _openCommwizShare({
    required String type,
    required String data,
    required String fileName,
    String? prospectName,
    String? prospectNumber,
    required Map<String, dynamic> pluginProperties,
    String shareText = '',
  }) async {
    if (!mounted) return false;
    final CommwizShareContent? content = _commwizContent(
      type: type,
      data: data,
      fileName: fileName,
      shareText: shareText,
    );
    if (content == null) return false;

    final Map<String, dynamic> properties = Map<String, dynamic>.from(pluginProperties);
    properties[Analytics.propertyShareMedium] = Analytics.analyticsShareViaCommwiz;

    await CommwizShare.show(
      context,
      content: content,
      pluginSuffix: Analytics.commwizPluginSuffixAppLink,
      pluginProperties: properties,
      prospectName: prospectName,
      prospectNumber: prospectNumber,
    );
    return true;
  }

  /// Maps a Dynamo postMessage payload into [CommwizShareContent].
  ///
  /// `pluginName` is always `dynamic-presentation` so templates, upload,
  /// and analytics treat dynamic-presentation share as that plugin.
  ///
  /// - `base64`: decode file bytes for upload / preview.
  /// - `text`: URL or clipboard string; type comes from [fileName], else text.
  /// - `blob`: only http(s) URLs. In-page `blob:` URLs are converted to
  ///   a data-URL first (web: [convertApplinkBlobToBase64], native: JS).
  CommwizShareContent? _commwizContent({
    required String type,
    required String data,
    required String fileName,
    String shareText = '',
  }) {
    switch (type) {
      case 'base64':
        final Uint8List? bytes = _bytesFromBase64(data);
        if (bytes == null || bytes.isEmpty) return null;
        return CommwizShareContent(
          pluginName: 'dynamic-presentation',
          contentType: CommwizShareContent.typeFromFileName(fileName),
          previewBytes: bytes,
          shareText: shareText,
        );
      case 'text':
        // Shareable link: native sends "$shareText $cdnUrl". Keep this as
        // text so the 24h path posts copy+URL, not a media message.
        return CommwizShareContent(
          pluginName: 'dynamic-presentation',
          contentType: CommwizShareContentType.text,
          contentTypeUrl: data,
          shareText: StringHelper.appendShareUrl(shareText, data, separator: ' '),
        );
      case 'blob':
        if (!_isHttpUrl(data)) {
          return null;
        }
        return CommwizShareContent(
          pluginName: 'dynamic-presentation',
          contentType: CommwizShareContent.typeFromFileName(fileName),
          contentTypeUrl: data,
          shareText: shareText,
        );
      default:
        return null;
    }
  }

  /// Decodes Dynamo file bytes. Strips a `data:<mime>;base64,` prefix if
  /// present so both raw and data-URL payloads work.
  Uint8List? _bytesFromBase64(String data) {
    String encoded = data.trim();
    if (encoded.contains(',')) {
      encoded = encoded.split(',').last;
    }
    if (encoded.isEmpty) return null;
    try {
      return base64Decode(encoded);
    } catch (_) {
      return null;
    }
  }

  showAlertDialog(BuildContext context, Function func, String message) {
    // set up the button
    Widget okButton = SharpsellButton(
      label: 'OK',
      hierarchy: ButtonHierarchy.text,
      onPressed: () {
        func.call();
      },
    );

    // set up the AlertDialog
    AlertDialog alert = AlertDialog(
      title: Text("My title"),
      content: Text(message),
      actions: [okButton],
    );

    // show the dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return PointerInterceptor(child: alert);
      },
    );
  }

  void _deepLinkRedirection(String url) {
    Log.d("Sharpsell Deeplink Redirection2 - $url");
    String? path;
    final List<String> pathList = url.split("app/#");
    if (pathList.isNotEmpty && pathList.length > 1) {
      path = pathList[1];
    }
    if (path != null && path.isNotEmpty && !UniversalPlatform.isWeb) {
      Log.d("Sharpsell Deeplink Redirection Final PATH2 - $url");
      final LoginResponseData? loginResponse = SharpsellPreference().getLoginNewData();

      if (path.contains("/processSso") && mounted) {
        RouterCommands.pushToLocation(context: context, location: path);
      } else if (loginResponse != null && mounted) {
        DeepLinking().deepLinkRedirection(url, context);
      }
    }
  }
}
