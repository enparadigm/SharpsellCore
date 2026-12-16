import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:mime/mime.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sharpsell/components/share_buttons.dart';
import 'package:sharpsell/components/sharpsell_bottom_sheet.dart';
import 'package:sharpsell/components/sharpsell_easy_debounce/easy_debounce.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/action_intent.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/native_channel.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_tasks/web_message_event.dart';
import 'package:sharpsell/smartsell/app/common_widgets/cached_image.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/common_widgets/empty_state_widget.dart';
import 'package:sharpsell/smartsell/app/config/config.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/navigation/plugin_bootstrap.dart';
import 'package:sharpsell/smartsell/app/plugin/plugin_type.dart';
import 'package:sharpsell/smartsell/app/providers/lead_context_notifier.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/commwiz_share.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell/smartsell/features/private_share/private_share_bottom_sheet.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/context_extensions.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/directory/poster_personalisation/poster_editable_image.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/directory/poster_personalisation/poster_editable_text.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/directory/poster_personalisation/poster_iframe_helper.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/language.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/poster_text_element.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';
import 'package:sharpsell/smartsell/models/network/company_response.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/models/profile_pic_info.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';
import 'package:sharpsell/standard_components/breadcrums.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/standard_layout.dart';
import 'package:sharpsell/standard_components/standard_mobile_app_bar.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:sharpsell/util/aes_util.dart';
import 'package:sharpsell/util/get_saved_profile_image_command.dart';
import 'package:sharpsell/util/sentry_monitring.dart';
import 'package:sharpsell_design_library/app/tokens/app_spacing.dart';
import 'package:universal_platform/universal_platform.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webviewx_plus/webviewx_plus.dart';

class PersonaliseAndSharePage extends StatefulWidget {
  final int id;
  final String comingFrom;
  final bool onlyForPersonalisation;
  final int directoryId;
  final bool onlyForSharing;
  final bool onlyForDownload;
  final String contentSource;

  const PersonaliseAndSharePage({
    required this.id,
    required this.comingFrom,
    required this.onlyForPersonalisation,
    required this.directoryId,
    required this.onlyForSharing,
    required this.onlyForDownload,
    required this.contentSource,
    Key? key,
  }) : super(key: key);

  @override
  _PersonaliseAndSharePageState createState() => _PersonaliseAndSharePageState();
}

class _PersonaliseAndSharePageState extends State<PersonaliseAndSharePage> {
  double heightMultiplier = 1.0;
  double widthMultiplier = 1.0;
  bool isEditingEnabled = false;
  PosterTextElement? signatureElement;
  bool showPosterElements = false;
  String leftButtonText = "Personalise";
  bool canPersonalise = false;
  String posterUrl = "";
  ScreenshotController screenshotController = ScreenshotController();
  ProfilePicInfo? _profilePicInfo;
  bool canSendPersonalisationEvent = true;
  String trigger = "";
  MethodChannel iosSecureScreenShotChannel = const MethodChannel('secureScreenshotChannel');
  PosterPersonalisationInfo? posterInfo;
  WebViewXController? webViewController;
  InAppWebViewController? mobileViewController;
  bool showButtonsInWebView = false;
  bool showOnlyCancel = false;
  late StreamSubscription _shareEventStreamSub;
  String baseUrlHost = "";

  /// One-shot: the next iframe payload should be saved, not shared.
  /// Set by the app-bar download button or POTD auto-download. Always
  /// cleared in [_consumeDownloadIntent] so a later Share click cannot
  /// inherit it. Do not OR this with [widget.onlyForDownload] — that
  /// constructor flag stays true for the whole page and made Share save.
  bool shouldDownloadFile = false;

  /// Share and download both arrive as a blob / webview1 post / window
  /// `poster-share`. Ignore the second copy so one tap does not save
  /// *and* open CommWiz.
  DateTime? _lastIncomingPosterFileAt;
  String? directoryName;
  bool isSyncDone = false;
  bool isPluginSyncDone = false;
  bool get _isCommwizShareEnabled => CommwizShareConfigHelper.isShareEnabled;

  Widget _pluginBody({required BuildContext context, required WidgetBuilder bodyBuilder}) {
    if (isPluginSyncDone) {
      return bodyBuilder(context);
    }
    return PluginBootstrapBody(
      parentContext: context,
      pluginType: PluginType.enablement,
      onSyncEnded: (_) {
        if (!mounted) return;
        setState(() => isPluginSyncDone = true);
        getPosterInfo(isFromInit: true);
      },
      bodyBuilder: bodyBuilder,
    );
  }

  @override
  void initState() {
    super.initState();
    baseUrlHost = Sharpsell().getBaseHostUrl();
    posterUrl = SharpsellPreference().getConfig()!.posterUrl;
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      AndroidInAppWebViewController.setWebContentsDebuggingEnabled(true);
    }
    showOnlyCancel = widget.onlyForPersonalisation && !widget.onlyForSharing;
    _addEventListenerForWeb();
    showButtonsInWebView = false;
    // POTD download navigates here with onlyForDownload. The iframe
    // auto-starts as "share" (it ignores trigger=download), so arm the
    // one-shot flag for that first payload only.
    shouldDownloadFile =
        (widget.onlyForDownload) &&
        widget.comingFrom == AppRouter.potd &&
        context.preferences.getCompanyInfo()!.global.allowDownloadMarketingContent;
    if (ActionIntent.isMobileOrTabletBrowser() && widget.onlyForDownload) {
      final eventProperties = _getAnalyticsEventProperties(
        isFromPotd: widget.comingFrom == AppRouter.potd,
      );
      // TODO:: Why propertyLanguageId after ?
      eventProperties.putIfAbsent(
        Analytics.propertyLanguageId,
        () => context.preferences.getPotdLanguageId(),
      );
      Analytics().sendEvent(Analytics.eventDownloadContent, eventProperties);
    }
  }

  @override
  Widget build(BuildContext context) {
    if ([BreakPoint.mobile].contains(context.getBreakPoint)) {
      showButtonsInWebView = true;
      return Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: context.theme.white,
        appBar: StandardMobileAppBar(
          title: posterInfo?.poster.getName() ?? "",
          actions: [
            if ((context.preferences.getCompanyInfo()!.global.allowDownloadMarketingContent) &&
                !context.isDesktopBrowser &&
                posterInfo != null &&
                !posterInfo!.isConfidential &&
                !SharpsellPreference().isPrivateShareEnabled())
              buildDownloadButton(),
          ],
        ),
        body: _pluginBody(
          context: context,
          bodyBuilder: (_) => posterInfo != null
              ? mobileScreenBody()
              : _SyncDoneEmptyStateOrLoader(isSyncDone: isSyncDone),
        ),
      );
    } else {
      return Scaffold(
        resizeToAvoidBottomInset: false,
        body: SafeArea(
          child: StandardLayout(
            currentRoute: widget.comingFrom == AppRouter.potd ? AppRouter.potd : AppRouter.mcPoster,
            settings: PageHeaderSettings(
              isBackVisible: true,
              title: posterInfo?.poster.getName() ?? "",
              // Shown only when the accent button is Share, so the icon is the download.
              iconButton2:
                  posterInfo != null &&
                      _isCommwizShareEnabled &&
                      (context.preferences
                          .getCompanyInfo()!
                          .global
                          .allowDownloadMarketingContent) &&
                      !posterInfo!.isConfidential &&
                      !SharpsellPreference().isPrivateShareEnabled()
                  ? buildDownloadButton()
                  : null,
              filledButton: posterInfo != null && !posterInfo!.isConfidential
                  ? SharpsellButtonSettings(
                      text: _shareButtonText(context),
                      prefix: _shareButtonPrefix(context),
                      onTap: () async {
                        if (_isCommwizShareEnabled) {
                          await _openCommwizShare();
                          return;
                        }
                        setState(() {
                          showOnlyCancel = false;
                          getPosterInfo();
                        });
                        final String action = context.preferences.isPrivateShareEnabled()
                            ? "share"
                            : (context.isDesktopBrowser ? "download" : "share");
                        if (UniversalPlatform.isWeb) {
                          await postActionToVisibleIframe(action: action, posterUrl: posterUrl);
                        } else {
                          await mobileViewController!.evaluateJavascript(
                            source:
                                "window.postMessage('$action', 'https://${Uri.parse(posterUrl).host}')",
                          );
                        }
                        if (mounted && context.isBrowser) {
                          final eventProperties = _getAnalyticsEventProperties(
                            isFromPotd: widget.comingFrom == AppRouter.potd,
                          );
                          // TODO:: Why propertyLanguageId after ?
                          eventProperties.putIfAbsent(Analytics.propertyLanguageId, () {
                            return context.preferences.getPotdLanguageId();
                          });
                          Analytics().sendEvent(
                            context.isDesktopBrowser
                                ? Analytics.eventDownloadContent
                                : Analytics.eventShareContent,
                            eventProperties,
                          );
                        }
                      },
                    )
                  : null,
              deprecatedFilledButton: posterInfo != null &&
                      !posterInfo!.isConfidential &&
                      canPersonalise &&
                      !showOnlyCancel
                  ? SharpsellButtonSettings(
                      text: "Personalize",
                      prefix: Icons.auto_fix_normal_outlined,
                      onTap: () async {
                        if (UniversalPlatform.isWeb) {
                          await postActionToVisibleIframe(
                            action: 'personalise',
                            posterUrl: posterUrl,
                          );
                        } else {
                          await mobileViewController!.evaluateJavascript(
                            source:
                                "window.postMessage('personalise', 'https://${Uri.parse(posterUrl).host}')",
                          );
                        }
                        setState(() {
                          showOnlyCancel = true;
                          canPersonalise = false;
                        });
                      },
                    )
                  : null,
              textButton: posterInfo != null && showOnlyCancel && !posterInfo!.isConfidential
                  ? SharpsellButtonSettings(
                      text: "Cancel",
                      onTap: () async {
                        if (UniversalPlatform.isWeb) {
                          await postActionToVisibleIframe(action: 'cancel', posterUrl: posterUrl);
                        } else {
                          await mobileViewController!.evaluateJavascript(
                            source:
                                "window.postMessage('cancel', 'https://${Uri.parse(posterUrl).host}')",
                          );
                        }
                        setState(() {
                          showOnlyCancel = false;
                          getPosterInfo();
                        });
                      },
                    )
                  : null,
            ),
            breadcrumbs: [
              Breadcrum(title: 'Home', function: () => RouterCommands.goToHome(context)),
              Breadcrum(
                title: widget.comingFrom == AppRouter.potd
                    ? context.homeScreenWidgetInfo
                          .getWidgetInfo(WidgetName.poster_of_the_day)
                          .heading
                    : context.homeScreenWidgetInfo
                          .getWidgetInfo(WidgetName.marketing_collateral)
                          .heading,
                function: () => RouterCommands.pop(context),
              ),
              Breadcrum(title: posterInfo?.poster.getName() ?? "", function: () => null),
            ],
            child: _pluginBody(
              context: context,
              bodyBuilder: (_) => posterInfo == null
                  ? _SyncDoneEmptyStateOrLoader(isSyncDone: isSyncDone)
                  : mobileScreenBody(),
            ),
          ),
        ),
      );
    }
  }

  IconButton buildDownloadButton() => IconButton(
    onPressed: () async {
      // Arm the next iframe payload as a save. Share does not set this,
      // so the same blob path can open CommWiz instead.
      shouldDownloadFile = true;
      // Desktop web has no InAppWebView controller. Every browser posts
      // into the poster iframe, matching the accent Download button.
      if (UniversalPlatform.isWeb) {
        await postActionToVisibleIframe(action: 'download', posterUrl: posterUrl);
      } else {
        await mobileViewController!.evaluateJavascript(
          source: "window.postMessage('download', 'https://${Uri.parse(posterUrl).host}')",
        );
      }
      final eventProperties = _getAnalyticsEventProperties(
        isFromPotd: widget.comingFrom == AppRouter.potd,
      );
      eventProperties.putIfAbsent(
        Analytics.propertyLanguageId,
        () => context.preferences.getPotdLanguageId(),
      );
      Analytics().sendEvent(Analytics.eventDownloadContent, eventProperties);
    },
    icon: Icon(Icons.download_outlined, color: context.theme.black),
  );

  Widget universalWebView(BoxConstraints constraint) {
    final Config? config = SharpsellPreference().getConfig();
    final LoginResponseData? loginResponse = SharpsellPreference().getLoginNewData();
    final CompanyInfo? companyInfo = SharpsellPreference().getCompanyInfo();
    var webUrl = '';
    final bool shouldInitialise = config != null && loginResponse != null && companyInfo != null;
    if (shouldInitialise) {
      webUrl =
          "$posterUrl${posterInfo!.poster.id}?version=v2&screenType=${widget.comingFrom}&trigger=$trigger&baseUrl=${Uri.encodeFull("https://${Uri.parse(SharpsellPreference().getConfig()!.baseUrl).host}")}&fromPwa=${ActionIntent.isPWA()}&showButtons=$showButtonsInWebView&contentAsUrlEnabled=${Sharpsell().getTrackContentEnabled()}&platform=${UniversalPlatform.isWeb
              ? ActionIntent.isMobileOrTabletBrowser()
                    ? "mobile-web"
                    : "web"
              : "mobile"}";
    }
    if (UniversalPlatform.isWeb) {
      return WebViewX(
        height: constraint.maxHeight,
        width: constraint.maxWidth,
        initialContent: webUrl,
        initialSourceType: SourceType.url,
        webSpecificParams: const WebSpecificParams(webAllowFullscreenContent: false),
        onWebViewCreated: (controller) async {
          webViewController = controller;
          if (shouldInitialise) {
            await initialiseWebView(config, loginResponse, companyInfo);
          }
        },
      );
    } else {
      return InAppWebView(
        key: Key(posterInfo!.poster.id.toString()),
        initialUrlRequest: URLRequest(
          url: WebUri.uri(
            Uri.parse(
              "$posterUrl${posterInfo!.poster.id}?version=v2&screenType=${widget.comingFrom}&showButtons=$showButtonsInWebView&trigger=$trigger&platform=mobile&baseUrl=${Uri.encodeFull("https://${Uri.parse(SharpsellPreference().getConfig()!.baseUrl).host}")}",
            ),
          ),
        ),
        initialOptions: InAppWebViewGroupOptions(
          android: AndroidInAppWebViewOptions(
            useHybridComposition: true,
            clearSessionCache: ActionIntent.disableWebviewCacheFlags() ? false : true,
            cacheMode: ActionIntent.disableWebviewCacheFlags()
                ? AndroidCacheMode.LOAD_DEFAULT
                : AndroidCacheMode.LOAD_NO_CACHE,
          ),
          crossPlatform: InAppWebViewOptions(
            useOnDownloadStart: true,
            javaScriptEnabled: true,
            clearCache: ActionIntent.disableWebviewCacheFlags()
                ? false
                : true, // TODO setting default values for these flags, as it was causing issue of clearing cookie on parent (react native) app
            cacheEnabled: ActionIntent.disableWebviewCacheFlags() ? true : false,
          ),
        ),
        onConsoleMessage: (InAppWebViewController controller, ConsoleMessage consoleMessage) {},
        onWebViewCreated: (controller) async {
          mobileViewController = controller;

          /// To refresh access token from react app (poster app), (NOTE: Copied from manager_dashboard.dart to keep it same)
          controller.addJavaScriptHandler(
            handlerName: 'refreshHandler',
            callback: (args) async {
              var loginResponse = context.preferences.getLoginNewData();

              await SharpsellApiService().restClient
                  .refreshToken({
                    RestClient.propRefreshToken: loginResponse!.refreshToken,
                    RestClient.propClientData: context.preferences.getClientDataJson(),
                  })
                  .then((refreshTokenApiResponse) async {
                    context.preferences.setRefreshToken(refreshTokenApiResponse.data.refreshToken);
                    context.preferences.setAccessToken(refreshTokenApiResponse.data.accessToken);
                    // Update access and refresh token on login stored preference
                    final LoginResponseData? loginResponseData = SharpsellPreference()
                        .getLoginNewData();
                    if (loginResponseData != null) {
                      SharpsellPreference().setLoginNewResponse(
                        LoginResponseData(
                          accessToken: refreshTokenApiResponse.data.accessToken,
                          homeScreenLayout: loginResponseData.homeScreenLayout,
                          refreshToken: refreshTokenApiResponse.data.refreshToken,
                          metaRules: loginResponseData.metaRules,
                          user: loginResponseData.user,
                          activePlugins: loginResponseData.activePlugins,
                        ),
                      );
                    }
                  });

              loginResponse = context.preferences.getLoginNewData();

              ///Data which will be stored in cookies
              final Map<String, dynamic> loginData = {
                RestClient.propAccessToken: loginResponse!.accessToken,
                RestClient.propRefreshToken: loginResponse.refreshToken,
              };

              final String data = json.encode(loginData).replaceAll("\\\\", "\\");
              return data;
            },
          );

          if (shouldInitialise) {
            await initialiseWebView(config, loginResponse, companyInfo);
          }
          await mobileViewController!.addWebMessageListener(
            WebMessageListener(
              jsObjectName: "webview1",
              onPostMessage: (message, sourceOrigin, isMainFrame, replyProxy) {
                EasyDebounce.debounce(
                  'mobileViewPostMessage',
                  const Duration(milliseconds: 500),
                  () async {
                    final Map<String, dynamic> shareData =
                        jsonDecode(message!.data.toString()) as Map<String, dynamic>;
                    var base64 = (shareData["data"] as String?)?.split(',')[1];
                    var mimeType = (shareData["data"] as String?)?.split(',')[0];
                    final bytes = base64Decode(base64!.replaceAll('\n', ''));
                    final bool isGif = mimeType.toString().toLowerCase().contains("gif");
                    // iframe Share used to always save here. Route like the
                    // blob handler: download only when the flag is armed.
                    final _PosterFileIntent intent = await _handleIncomingPosterFile(
                      bytes: bytes,
                      isGif: isGif,
                    );
                    if (intent == _PosterFileIntent.nativeShare) {
                      await _saveDownloadedPosterBytes(bytes: bytes, isGif: isGif);
                    }
                    return;
                  },
                );
              },
            ),
          );
        },
        androidOnPermissionRequest: (controller, origin, resources) async {
          return PermissionRequestResponse(
            resources: resources,
            action: PermissionRequestResponseAction.GRANT,
          );
        },
        onDownloadStartRequest:
            (InAppWebViewController controller, DownloadStartRequest downloadStartRequest) async {
              String jsContent = await rootBundle.loadString(
                "packages/sharpsell/assets/js/base64.js",
              );
              await controller.evaluateJavascript(
                source: jsContent.replaceAll(
                  "blobUrlPlaceholder",
                  downloadStartRequest.url.toString(),
                ),
              );
            },
        onLoadError: (controller, url, code, message) {},
        onLoadHttpError: (controller, url, code, message) {},
        shouldOverrideUrlLoading: (controller, navigationAction) async {
          final uri = navigationAction.request.url!;

          if (![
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
          }

          return NavigationActionPolicy.ALLOW;
        },
        gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{}
          ..add(Factory<DragGestureRecognizer>(() => VerticalDragGestureRecognizer())),
      );
    }
  }

  Widget mobileScreenBody() {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Padding(
          padding: EdgeInsets.only(
            right: constraints.maxWidth > SmartsellSpacingConstants.maxWidthConstant
                ? constraints.maxWidth - SmartsellSpacingConstants.maxWidthConstant
                : 0,
          ),
          child: universalWebView(constraints),
        );
      },
    );
  }

  Widget getPersonalisationElement() {
    final List<Widget> textList = [];
    bool isDialogShown = false;

    for (final element in posterInfo!.poster.posterTextElements) {
      if (element.defaultValue.toLowerCase() != "#signature#") {
        if (showPosterElements) {
          textList.add(
            PosterEditableText(
              heightMultiplier: heightMultiplier,
              widthMultiplier: widthMultiplier,
              textElement: element,
              isEditingEnabled: isEditingEnabled,
              onlyForPersonalisation: posterInfo!.onlyForPersonalisation,
              onPersonalise: () {
                if (canSendPersonalisationEvent) {
                  canSendPersonalisationEvent = false;
                }
              },
              showDialog: !isDialogShown,
              hidePosterElements: () {
                setState(() {
                  leftButtonText = "Personalise";
                  isEditingEnabled = false;
                  showPosterElements = false;
                });
              },
            ),
          );
          if (!isDialogShown) {
            isDialogShown = true;
          }
        }
      } else {
        setState(() {
          signatureElement = element;
        });
      }
    }

    for (final element in posterInfo!.poster.posterImageElements) {
      if (showPosterElements) {
        textList.add(
          PosterEditableImage(
            heightMultiplier: heightMultiplier,
            widthMultiplier: widthMultiplier,
            imageElement: element,
            isEditingEnabled: isEditingEnabled,
          ),
        );
      }
    }
    return Stack(children: textList);
  }

  Widget getSignature(PosterTextElement? posterTextElement) {
    if (posterTextElement == null) {
      return const SizedBox();
    }
    final ProfilePicInfo? profilePicInfo = _profilePicInfo;
    final bool showProfilePic = profilePicInfo != null && profilePicInfo.profilePicExists;

    return Positioned(
      top: posterTextElement.signaturePadding.top * heightMultiplier,
      left: posterTextElement.signaturePadding.left,
      right: posterTextElement.signaturePadding.right,
      child: Row(
        mainAxisAlignment: posterTextElement.signatureAlignment,
        children: [
          if (showProfilePic)
            if (profilePicInfo.isLocalPath)
              ClipOval(
                child: Image.file(
                  File(profilePicInfo.path),
                  height: 40.0,
                  width: 40.0,
                  fit: BoxFit.cover,
                ),
              )
            else
              ClipOval(
                child: CachedImage(
                  height: 40.0,
                  width: 40.0,
                  fit: BoxFit.cover,
                  imageUrl: profilePicInfo.path,
                  cacheManager: FileStore.cache,
                  errorWidget: Container(
                    color: context.theme.backgroundGreyDeprecated,
                    child: Icon(Icons.error_outline, color: context.theme.white),
                  ),
                  placeHolder: SvgPicture.asset(
                    'assets/images/ic_profile_pic_default.svg',
                    package: 'sharpsell',
                  ),
                ),
              )
          else
            const SizedBox(),
          if (showProfilePic) const SizedBox(width: AppSpacing.spacing8),
          Flexible(
            child: ValueListenableBuilder<UserSignature?>(
              valueListenable: context.appModel.userSignature,
              builder: (_, signature, __) {
                return Text(
                  signature?.getFormattedSignature() ?? "",
                  style: TextStyle(
                    fontSize: posterTextElement.fontSize * widthMultiplier,
                    color: posterTextElement.color,
                    fontFamily: posterTextElement.fontFamily,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<void> initialiseWebView(
    Config config,
    LoginResponseData loginResponse,
    CompanyInfo companyInfo,
  ) async {
    // final Config? config = SharpsellPreference().getConfig();
    // final LoginResponseData? loginResponse =
    //     SharpsellPreference().getLoginNewData();
    // final CompanyInfo? companyInfo = SharpsellPreference().getCompanyInfo();
    // if (config != null && loginResponse != null && companyInfo != null) {
    final UserSignature userSignature = context.preferences.getSignature();

    _profilePicInfo = await GetSavedProfileImageCommand().run(userSignature);

    Log.i("Loading WebView in loadContent URL");
    Log.i(
      "$posterUrl${posterInfo!.poster.id}?version=v2&screenType=${widget.comingFrom}&trigger=$trigger&baseUrl=${Uri.encodeFull("https://${Uri.parse(SharpsellPreference().getConfig()!.baseUrl).host}")}&contentAsUrlEnabled=${Sharpsell().getTrackContentEnabled()}&platform=${UniversalPlatform.isWeb
          ? ActionIntent.isMobileOrTabletBrowser()
                ? "mobile-web"
                : "web"
          : "mobile"}",
    );

    if (UniversalPlatform.isWeb) {
      final webUrl =
          "$posterUrl${posterInfo!.poster.id}?version=v2&screenType=${widget.comingFrom}&trigger=$trigger&baseUrl=${Uri.encodeFull("https://${Uri.parse(SharpsellPreference().getConfig()!.baseUrl).host}")}&fromPwa=${ActionIntent.isPWA()}&showButtons=$showButtonsInWebView&contentAsUrlEnabled=${Sharpsell().getTrackContentEnabled()}&platform=${UniversalPlatform.isWeb
              ? ActionIntent.isMobileOrTabletBrowser()
                    ? "mobile-web"
                    : "web"
              : "mobile"}";
      await webViewController!.loadContent(webUrl).then((value) async {
        var signatureEncrypted = '';
        try {
          signatureEncrypted = AESUtil().encrypt(
            context.appModel.userSignature.value!.getFormattedSignature().replaceAll("\n", "\\n"),
          );
        } catch (e) {
          await SentryService().captureMessage('Poster signature_encrypted Failing');
          await SentryService().captureException(e, tag: FeatureTag.potd);
        }
        final Map<String, dynamic> posterMeta = {
          "signature_encrypted": signatureEncrypted,
          "branding": {
            "color": [companyInfo.branding?.companyColorsV2.brandSecondaryLightColor],
            "accent": [companyInfo.branding?.companyColorsV2.brandPrimaryLightColor],
            "fonts": {
              "primary": companyInfo.branding?.companyColorsV2.primaryFontFamily,
              "primary_url": companyInfo.branding?.companyColorsV2.primaryFontFamilyUrl,
              "secandary_url": companyInfo.branding?.companyColorsV2.secondaryFontFamilyUrl,
              "secandary": companyInfo.branding?.companyColorsV2.secondaryFontFamily,
            },
          },
          "profile_pic": _profilePicInfo != null ? _profilePicInfo!.path : "",
          "platform": context.isMobileOrTabletBrowser ? "mobile-web" : "web",
          "isConfidential": posterInfo!.isConfidential,
          "base_url": "https://${Uri.parse(SharpsellPreference().getConfig()!.baseUrl).host}",
          "company_id": loginResponse.user.id,
          "has_custom_signature":
              SharpsellPreference().getSmartsellConfigsData()?.hasCustomSignature ?? false,
        };

        // Store posterMeta in SharedPreferences which can be access in react app
        SharpsellPreference().setPosterMeta(posterMeta);
        Log.i("Poster URL - $webUrl");
        webViewController!.loadContent(webUrl);
        // final String meta = json.encode(posterMeta).replaceAll("\"", "\\\"");
        // await webViewController!.evalRawJavascript(
        //   "document.cookie = 'app_poster_meta=$meta; domain=$baseUrlHost; path=/; secure';",
        // );

        // Map<String, dynamic> loginData = {
        //   "access_token": loginResponse.accessToken,
        //   "refresh_token": loginResponse.refreshToken,
        // };
        // String data = json.encode(loginData).replaceAll("\"", "\\\"");

        // await webViewController!
        //     .evalRawJavascript(
        //   "document.cookie = 'login_response=$data; domain=$baseUrlHost; path=/; secure'",
        // )
        //     .then((value) async {
        //   Log.i("Poster URL - $webUrl",);
        //   webViewController!.loadContent(webUrl,);
        // });
      });
    } else {
      final Map<String, dynamic> posterInfoMap = {
        "id": posterInfo!.poster.poster.id,
        "name": posterInfo!.poster.poster.name,
        "description": posterInfo!.poster.poster.description,
        "share_text": posterInfo!.poster.poster.shareText,
        "reg_name": posterInfo!.poster.poster.regName,
        "reg_description": posterInfo!.poster.poster.regDescription,
        "reg_share_text": posterInfo!.poster.poster.regShareText,
        "thumbnail_url": posterInfo!.poster.poster.thumbnailUrl,
        "image_url": posterInfo!.poster.poster.imageUrl,
        "image_version": posterInfo!.poster.poster.imageVersion,
        "language_id": posterInfo!.poster.poster.languageId,
        "version": posterInfo!.poster.poster.version,
        "json_v2": posterInfo!.poster.poster.posterMeta,
        "created_at": posterInfo!.poster.poster.createdAt,
        "updated_at": posterInfo!.poster.poster.updatedAt,
        "poster_text_elements": posterInfo!.poster.posterTextElements,
        "poster_image_elements": posterInfo!.poster.posterImageElements,
      };
      final Map<String, dynamic> posterMeta = {
        "access_token": loginResponse.accessToken,
        "refresh_token": loginResponse.refreshToken,
        "signature_encrypted": AESUtil().encrypt(
          context.appModel.userSignature.value!.getFormattedSignature(),
        ),
        "branding": {
          "color": [companyInfo.branding?.companyColorsV2.brandSecondaryLightColor],
          "accent": [companyInfo.branding?.companyColorsV2.brandPrimaryLightColor],
          "fonts": {
            "primary": companyInfo.branding?.companyColorsV2.primaryFontFamily,
            "primary_url": companyInfo.branding?.companyColorsV2.primaryFontFamilyUrl,
            "secandary_url": companyInfo.branding?.companyColorsV2.secondaryFontFamilyUrl,
            "secandary": companyInfo.branding?.companyColorsV2.secondaryFontFamily,
          },
        },
        "profile_pic": _profilePicInfo != null ? _profilePicInfo!.path : "",
        "platform": "mobile",
        "isConfidential": posterInfo!.isConfidential,
        "base_url": "https://${Uri.parse(SharpsellPreference().getConfig()!.baseUrl).host}",
        "company_id": loginResponse.user.id,
        "poster_info": posterInfoMap,
        "is_poster_data": true,
        "has_custom_signature":
            SharpsellPreference().getSmartsellConfigsData()?.hasCustomSignature ?? false,
      };

      final String data = json.encode(posterMeta).replaceAll("\\\\", "\\");
      mobileViewController!.addJavaScriptHandler(
        handlerName: "blobToBase64Handler",
        callback: (data) async {
          if (data.isNotEmpty) {
            final String receivedFileDataInBase64 = data[3].toString();
            final receivedDecodedFileInBase64 = data[0].toString();
            String message = data[2].toString();
            message = message.replaceAll('\\"', '"');
            final Map<String, dynamic> shareData = Map<String, dynamic>();
            shareData["data"] = receivedFileDataInBase64;
            shareData["type"] = "base64";
            String mimeType = "png";
            try {
              mimeType = data[1].toString();
            } catch (e) {
              Log.e("Sharpsell - Unable to get data type of poster : $e");
            }
            String fileName = DateTime.now().toIso8601String();
            String extension = mimeType.toLowerCase().contains("gif") ? '.gif' : '.png';
            fileName = fileName + extension;
            final bytes = base64Decode(receivedDecodedFileInBase64.replaceAll('\n', ''));
            // Download and in-webview Share both land here as a blob.
            // Save only if the download button armed the flag.
            final _PosterFileIntent intent = await _handleIncomingPosterFile(
              bytes: bytes,
              isGif: extension == '.gif',
            );
            if (intent != _PosterFileIntent.nativeShare) {
              return;
            }
            if (SharpsellPreference().isPrivateShareEnabled()) {
              XFile file = XFile.fromData(
                bytes,
                name: fileName,
                mimeType: lookupMimeType(fileName),
              );
              PrivateShareUtility().showShareBottomSheet(
                analyticsModel: PrivateShareAnalyticModel(
                  pluginDisplayName: Utility().getPluginHeader(
                    widget.comingFrom == AppRouter.mcDirectory
                        ? WidgetName.marketing_collateral.name
                        : WidgetName.poster_of_the_day.name,
                  ),
                  pluginName: Utility().getPluginName(
                    widget.comingFrom == AppRouter.mcDirectory
                        ? WidgetName.marketing_collateral.name
                        : WidgetName.poster_of_the_day.name,
                  ),
                  shareType: "private",
                  contentType: Analytics.contentTypePoster,
                  contentName: posterInfo?.poster.getName() ?? "",
                  categoryName: "",
                  subCategoryName: "",
                  directoryName: directoryName,
                  productName: "",
                  pageName: "",
                  pageType: "",
                  pageIsDefault: "",
                  // Passing null for boolean
                  contentLanguage: posterInfo?.posterLanguage,
                  clickSource: "",
                  applinkName: "",
                  applinkId: "",
                ),
                context: context,
                file: file,
                fileName: fileName,
                text: posterInfo!.poster.poster.shareText ?? "",
              );
            } else {
              SharpsellBottomSheet.show(
                context: context,
                children: [
                  ShareButtons(
                    onTapShare: (isWhatsappShare) => _createFileFromBase64(
                      receivedDecodedFileInBase64,
                      fileName,
                      extension,
                      jsonEncode(shareData),
                      isWhatsappShare: isWhatsappShare,
                    ),
                  ),
                ],
              );
            }
          }
        },
      );
      mobileViewController!.addJavaScriptHandler(
        handlerName: 'posterHandler',
        callback: (args) {
          // return data to the JavaScript side!
          return data;
        },
      );
      mobileViewController!.addJavaScriptHandler(
        handlerName: "poster-personalise-event",
        callback: (args) {
          final HashMap<String, dynamic> eventProperty = HashMap();
          eventProperty[Analytics.propertyContentName] = posterInfo!.poster.getName();
          eventProperty[Analytics.propertyShareContentSource] = widget.contentSource;
          eventProperty[Analytics.propertyPluginHeader] = Utility().getPluginHeader(
            widget.comingFrom == AppRouter.mcDirectory
                ? WidgetName.marketing_collateral.name
                : WidgetName.poster_of_the_day.name,
          );
          eventProperty[Analytics.propertyPluginName] = Utility().getPluginName(
            widget.comingFrom == AppRouter.mcDirectory
                ? WidgetName.marketing_collateral.name
                : WidgetName.poster_of_the_day.name,
          );
          context.analytics.sendEvent(Analytics.eventPersonalizePoster, eventProperty);
        },
      );
    }
  }

  bool get isProspectDataCollectionEnabled =>
      SharpsellPreference().getProspectCollectionConfig().collectProspectDataMarketingCollateral &&
      !context.isDesktopBrowser;

  @override
  void dispose() {
    // this method to the user can take screenshots of your application
    if (UniversalPlatform.isIOS) {
      iosSecureScreenShotChannel.invokeMethod("unSecureiOS");
    }
    _removeEventListenerForWeb();
    super.dispose();
  }

  Future<void> _createFileFromBase64(
    String base64content,
    String fileName,
    String yourExtension,
    String message, {
    bool isWhatsappShare = false,
  }) async {
    final bytes = base64Decode(base64content.replaceAll('\n', ''));
    final output = UniversalPlatform.isIOS
        ? await getApplicationDocumentsDirectory()
        : await getExternalStorageDirectory();
    final file = File("${output!.path}/$fileName.$yourExtension");
    await file.writeAsBytes(bytes.buffer.asUint8List());
    final Map<String, dynamic> shareData = jsonDecode(message) as Map<String, dynamic>;
    String data = shareData["data"] as String;
    final eventProperties = _getAnalyticsEventProperties(
      isFromPotd: widget.comingFrom == AppRouter.potd,
    );
    if (!context.isDesktopBrowser) {
      eventProperties.putIfAbsent(Analytics.propertyShareMedium, () {
        return isWhatsappShare
            ? Analytics.analyticsWhatsappUnsavedContactID
            : Analytics.analyticsShareViaAppsID;
      });
    }

    Analytics().sendEvent(
      context.isDesktopBrowser
          ? Analytics.eventDownloadContent
          : isWhatsappShare
          ? Analytics.eventContentIntentShareViaWhatsapp
          : Analytics.eventContentIntentShareViaApps,
      eventProperties,
    );

    if (!(SharpsellPreference()
                .getProspectCollectionConfig()
                .collectProspectDataMarketingCollateral ||
            isWhatsappShare) &&
        !context.isDesktopBrowser) {
      Analytics().sendEvent(Analytics.eventShareContent, eventProperties);
    }

    Utility().shareOrDownload(
      fileName: "$fileName.$yourExtension",
      base64ExternalData: data,
      isBase64File: true,
      analyticsEventData: eventProperties,
      context: context,
      filePathOrBase64File: base64content,
      shareText: posterInfo!.poster.poster.shareText,
      isProspectDataEnabled: isProspectDataCollectionEnabled,
      isWhatsAppShare: isWhatsappShare,
      eventName: context.isDesktopBrowser
          ? Analytics.eventDownloadContent
          : isWhatsappShare
          ? Analytics.eventContentIntentShareViaWhatsapp
          : Analytics.eventShareContent,
      featureName: widget.comingFrom == AppRouter.potd
          ? context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.poster_of_the_day).heading
          : context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.marketing_collateral).heading,
      featureHeading: widget.comingFrom == AppRouter.potd
          ? WidgetName.poster_of_the_day.name
          : WidgetName.marketing_collateral.name,
    );
    setState(() {});
  }

  Future<void> getPosterInfo({bool isFromInit = false}) async {
    final db = context.db;
    final PosterWithInfo? posterWithInfo = await db.directoryDao.getPosterById(posterId: widget.id);
    if (posterWithInfo != null) {
      final Language? language = await db.directoryDao.getLanguageById(
        languageId: posterWithInfo.getLanguageId(),
      );
      final DirectoryWithInfo? directoryWithInfo = widget.directoryId > 0
          ? await db.directoryDao.getDirectoryById(directoryId: widget.directoryId)
          : await db.directoryDao.getDirectoryForContentId(
              contentId: posterWithInfo.id,
              contentTypeId: ContentItem.poster,
            );
      directoryName = directoryWithInfo?.getName();
      if (language != null) {
        if (widget.comingFrom == AppRouter.mcDirectory && directoryWithInfo != null) {
          posterInfo = PosterPersonalisationInfo(
            poster: posterWithInfo,
            onlyForSharing: widget.onlyForSharing,
            onlyForPersonalisation: widget.onlyForPersonalisation,
            posterLanguage: language.language,
            contentSource: widget.contentSource,
            isConfidential: directoryWithInfo.directory.isConfidential,
            isScreenshotEnabled: directoryWithInfo.directory.isScreenshotEnabled,
          );
        } else {
          posterInfo = PosterPersonalisationInfo(
            poster: posterWithInfo,
            onlyForSharing: widget.onlyForSharing,
            onlyForPersonalisation: widget.onlyForPersonalisation,
            posterLanguage: language.language,
            contentSource: widget.contentSource,
            isConfidential: false,
            isScreenshotEnabled: true,
          );
        }

        if (posterInfo!.onlyForPersonalisation) {
          trigger = "presentation";
        }
        if (posterInfo!.onlyForSharing || widget.onlyForDownload) {
          // Do not set trigger to "download" when onlyForDownload is true.
          // The poster web app ignores that value, so the page opens and
          // never starts. It auto-starts on "share". initState already set
          // shouldDownloadFile so the first payload is saved; later Share
          // clicks open CommWiz instead.
          trigger = "share";
        }
        if (posterInfo!.isScreenshotEnabled) {
          NativeChannel.enableScreenShotBasedOnGlobalValue();
        } else {
          NativeChannel.disableScreenShot();
        }

        for (final element in posterInfo!.poster.posterTextElements) {
          if (element.defaultValue.toLowerCase() == "#signature#") {
            // not required
            // signatureTextColor = element.color;
          } else {
            canPersonalise = true;
          }
        }
        if (posterInfo!.onlyForSharing) leftButtonText = "Cancel";
        if (posterInfo!.onlyForPersonalisation) {
          leftButtonText = "Cancel";
          isEditingEnabled = true;
          showPosterElements = true;
        }

        if (isFromInit && widget.comingFrom == AppRouter.mcDirectory) {
          context.analytics.sendEvent(
            Analytics.eventViewContent,
            _getAnalyticsEventProperties(
              isFromPotd: widget.comingFrom == AppRouter.potd,
              isView: true,
            ),
          );
        }
        setState(() {});
      } else {
        Log.e("Sharpsell - Language is null in poster personalize and share");
      }
    }
    setState(() {
      isSyncDone = true;
    });
  }

  HashMap<String, dynamic> _getAnalyticsEventProperties({
    bool isView = false,
    bool isFromPotd = false,
    bool shouldAddProspectData = true,
  }) {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty.putIfAbsent(Analytics.propertyContentName, () {
      return posterInfo?.poster.getName();
    });
    eventProperty.putIfAbsent(Analytics.propertyContentType, () {
      return Analytics.contentTypePoster;
    });
    eventProperty.putIfAbsent(Analytics.propertyContentLanguage, () {
      return isFromPotd
          ? SharpsellPreference().getPotdCurrentLanguage()
          : posterInfo?.posterLanguage;
    });
    eventProperty.putIfAbsent(
      isView ? Analytics.propertyViewContentSource : Analytics.propertyShareContentSource,
      () {
        return isFromPotd ? Analytics.contentFromPosterOfTheDay : posterInfo?.contentSource;
      },
    );
    eventProperty.putIfAbsent(Analytics.propertyContentId, () {
      return posterInfo?.poster.id.toString();
    });
    eventProperty[Analytics.propertyPluginHeader] = Utility().getPluginHeader(
      isFromPotd ? WidgetName.poster_of_the_day.name : WidgetName.marketing_collateral.name,
    );
    eventProperty[Analytics.propertyPluginName] = Utility().getPluginName(
      isFromPotd ? WidgetName.poster_of_the_day.name : WidgetName.marketing_collateral.name,
    );

    if (shouldAddProspectData) {
      try {
        String prospectNumber = context.read<LeadContextNotifier>().contextPayload?.phone ?? "";
        String prospectName = context.read<LeadContextNotifier>().contextPayload?.displayName ?? "";

        if (prospectNumber.isNotEmpty) {
          eventProperty[Analytics.propertyProspectNumber] = prospectNumber;
        }
        if (prospectName.isNotEmpty) {
          eventProperty[Analytics.propertyProspectName] = prospectName;
        }
      } catch (e) {
        Log.e("Sharpsell - Error getting prospect data - $e");
      }
    }

    return eventProperty;
  }

  String _shareButtonText(BuildContext context) {
    if (_isCommwizShareEnabled || SharpsellPreference().isPrivateShareEnabled()) {
      return SharpsellStringConstants.privateShareText;
    }
    if (context.isDesktopBrowser) {
      return Sharpsell().getTrackContentEnabled()
          ? SharpsellStringConstants.copyUrlButtonText
          : SharpsellStringConstants.downloadButtonText;
    }
    return SharpsellStringConstants.getShareButtonText();
  }

  IconData _shareButtonPrefix(BuildContext context) {
    if (_isCommwizShareEnabled || SharpsellPreference().isPrivateShareEnabled()) {
      return Icons.share_outlined;
    }
    if (context.isDesktopBrowser) {
      return Sharpsell().getTrackContentEnabled()
          ? Icons.content_copy_outlined
          : Icons.download_outlined;
    }
    return Icons.share_outlined;
  }

  String get _commwizPluginName {
    return Utility().getPluginName(
      widget.comingFrom == AppRouter.potd
          ? WidgetName.poster_of_the_day.name
          : WidgetName.marketing_collateral.name,
    );
  }

  /// Returns whether this payload is a download, then clears the flag so
  /// the next Share cannot save. Do not keep [widget.onlyForDownload] in
  /// the save condition — it is sticky for the route lifetime.
  bool _consumeDownloadIntent() {
    final bool isDownload = shouldDownloadFile;
    shouldDownloadFile = false;
    return isDownload;
  }

  /// webview1, blobToBase64Handler, and the web window `poster-share`
  /// listener can all fire more than once for one tap.
  bool _isDuplicateIncomingPosterFile() {
    final DateTime now = DateTime.now();
    final DateTime? previous = _lastIncomingPosterFileAt;
    _lastIncomingPosterFileAt = now;
    if (previous == null) return false;
    return now.difference(previous) < const Duration(milliseconds: 800);
  }

  /// [WebMessageEventStream] is a process-wide broadcast. Skip events
  /// when this page is covered or already disposed so a leftover
  /// listener cannot consume the download flag / open CommWiz.
  bool get _isActiveWebPosterShareListener {
    if (!mounted) return false;
    final ModalRoute<dynamic>? route = ModalRoute.of(context);
    return route == null || route.isCurrent;
  }

  /// Mobile iframe payload: save only for a download click / POTD
  /// auto-download. Otherwise open CommWiz when enabled.
  Future<_PosterFileIntent> _handleIncomingPosterFile({
    required Uint8List bytes,
    required bool isGif,
  }) async {
    if (_isDuplicateIncomingPosterFile()) {
      return _PosterFileIntent.ignored;
    }
    if (_consumeDownloadIntent()) {
      await _saveDownloadedPosterBytes(bytes: bytes, isGif: isGif);
      return _PosterFileIntent.download;
    }
    if (_isCommwizShareEnabled) {
      await _openCommwizShare(previewBytes: bytes);
      return _PosterFileIntent.commwizShare;
    }
    return _PosterFileIntent.nativeShare;
  }

  Future<void> _saveDownloadedPosterBytes({required Uint8List bytes, required bool isGif}) async {
    try {
      if (UniversalPlatform.isWeb) {
        // Mobile web `shareOrDownload` opens the share sheet. Download
        // must use the browser save path on every breakpoint.
        final String fileName = isGif
            ? "${posterInfo?.poster.getName()}_${DateTime.now().toIso8601String()}.gif"
            : "${posterInfo?.poster.getName()}_${DateTime.now().toIso8601String()}.png";
        await ActionIntent.downloadLocalFileForWeb(
          context: context,
          file: bytes,
          fileName: fileName,
        );
      } else if (isGif) {
        Utility().downloadFiles(
          context: context,
          fileName: "${posterInfo?.poster.getName()}",
          url: posterUrl,
          fileType: ".gif",
          fileBytes: bytes,
        );
      } else if (UniversalPlatform.isAndroid) {
        NativeChannel.downloadFileFromBytesForAndroid(
          "${posterInfo?.poster.getName()}_${DateTime.now().toIso8601String()}.png",
          bytes,
          context,
        );
      } else {
        final result = await ImageGallerySaverPlus.saveImage(
          bytes,
          name: "${posterInfo?.poster.getName()}_${DateTime.now().toIso8601String()}",
          isReturnImagePathOfIOS: UniversalPlatform.isApple,
        );
        if (result is Map && result["isSuccess"] as bool) {
          ToastNew.show(context: context, title: 'File downloaded successfully');
        } else {
          throw Exception("Failed to save image");
        }
      }
    } on Exception catch (e) {
      Log.e("Sharpsell - Unable to save poster file - $e");
      ToastNew.show(context: context, title: 'Unable to save poster file', type: ToastType.error);
    }
    final eventProperties = _getAnalyticsEventProperties(
      isFromPotd: widget.comingFrom == AppRouter.potd,
    );
    eventProperties.putIfAbsent(
      Analytics.propertyLanguageId,
      () => context.preferences.getPotdLanguageId(),
    );
    Analytics().sendEvent(Analytics.eventDownloadContent, eventProperties);
  }

  Future<void> _openCommwizShare({Uint8List? previewBytes}) async {
    if (posterInfo == null || !mounted) return;
    final bool isFromPotd = widget.comingFrom == AppRouter.potd;
    final pluginProperties = _getAnalyticsEventProperties(
      isFromPotd: isFromPotd,
      shouldAddProspectData: false,
    );
    pluginProperties.addAll({Analytics.propertyShareMedium: Analytics.analyticsShareViaCommwiz});
    await CommwizShare.show(
      context,
      content: CommwizShareContent(
        pluginName: _commwizPluginName,
        contentType: CommwizShareContentType.image,
        contentTypeUrl: posterInfo!.poster.poster.imageUrl,
        previewBytes: previewBytes,
        thumbnailUrl: posterInfo!.poster.poster.thumbnailUrl,
        shareText: posterInfo!.poster.poster.shareText ?? '',
      ),
      pluginSuffix: isFromPotd
          ? Analytics.commwizPluginSuffixPosterOfTheDay
          : Analytics.commwizPluginSuffixMarketingCollateral,
      pluginProperties: pluginProperties,
    );
  }

  void _addEventListenerForWeb() {
    if (UniversalPlatform.isWeb) {
      _shareEventStreamSub = WebMessageEventStream().listen(
        onMessageEvent: (data) async {
          try {
            final Map<String, dynamic> shareData = jsonDecode(data) as Map<String, dynamic>;
            if (shareData["method"] == "poster-share") {
              if (!_isActiveWebPosterShareListener) {
                return;
              }
              // Same payload for Share and Download. Do not consume the
              // one-shot flag on empty / duplicate callbacks — that is
              // what opened CommWiz on the second poster-share.
              final List<String> dataParts = (shareData["data"] as String? ?? '').split(',');
              final String encoded = dataParts.length > 1 ? dataParts.sublist(1).join(',') : '';
              if (encoded.isEmpty) {
                return;
              }
              final Uint8List bytes = base64Decode(encoded);
              final bool isGif = Utility().getFileExtensionFromBase64(data).contains("gif");
              final _PosterFileIntent intent = await _handleIncomingPosterFile(
                bytes: bytes,
                isGif: isGif,
              );
              if (intent != _PosterFileIntent.nativeShare || !mounted) {
                return;
              }
              if (context.isPWA) {
                ActionIntent.shareFile(
                  filePathOrBase64File: encoded,
                  text: posterInfo!.poster.poster.shareText,
                  fileName: '${DateTime.now().toIso8601String()}.png',
                );
              } else if (SharpsellPreference().isPrivateShareEnabled()) {
                XFile file = XFile.fromData(
                  bytes,
                  name: "${DateTime.now().toIso8601String()}.png",
                  mimeType: lookupMimeType("${DateTime.now().toIso8601String()}.png"),
                );
                PrivateShareUtility().showShareBottomSheet(
                  analyticsModel: PrivateShareAnalyticModel(
                    pluginDisplayName: Utility().getPluginHeader(WidgetName.poster_of_the_day.name),
                    pluginName: Utility().getPluginName(WidgetName.poster_of_the_day.name),
                    shareType: "private",
                    contentType: Analytics.contentTypePoster,
                    contentName: posterInfo?.poster.getName() ?? "",
                    categoryName: "",
                    subCategoryName: "",
                    directoryName: directoryName,
                    productName: "",
                    pageName: "",
                    pageType: "",
                    pageIsDefault: "",
                    // Passing null for boolean
                    contentLanguage: posterInfo?.posterLanguage ?? "",
                    clickSource: "",
                    applinkName: "",
                    applinkId: "",
                  ),
                  context: context,
                  file: file,
                  fileName: "${DateTime.now().toIso8601String()}.png",
                  text: posterInfo!.poster.poster.shareText ?? "",
                );
              } else {
                try {
                  final fileType = Utility().getFileExtensionFromBase64(data);
                  final eventProperties = _getAnalyticsEventProperties(
                    isFromPotd: widget.comingFrom == AppRouter.potd,
                  );

                  Utility().shareOrDownload(
                    fileName: fileType.contains("gif")
                        ? "${DateTime.now().toIso8601String()}.gif"
                        : "${DateTime.now().toIso8601String()}.png",
                    base64ExternalData: shareData["data"] as String?,
                    isBase64File: true,
                    analyticsEventData: eventProperties,
                    context: context,
                    filePathOrBase64File: (shareData["data"] as String?)?.split(',')[1],
                    shareText: posterInfo!.poster.poster.shareText,
                    isProspectDataEnabled: isProspectDataCollectionEnabled,
                    eventName: context.isDesktopBrowser
                        ? Analytics.eventDownloadContent
                        : Analytics.eventShareContent,
                    featureName: widget.comingFrom == AppRouter.potd
                        ? context.homeScreenWidgetInfo
                              .getWidgetInfo(WidgetName.poster_of_the_day)
                              .heading
                        : context.homeScreenWidgetInfo
                              .getWidgetInfo(WidgetName.marketing_collateral)
                              .heading,
                    featureHeading: widget.comingFrom == AppRouter.potd
                        ? WidgetName.poster_of_the_day.name
                        : WidgetName.marketing_collateral.name,
                  );
                } catch (e) {
                  ToastNew.show(context: context, title: e.toString(), type: ToastType.error);
                }
              }
            } else if (shareData["method"] == "poster-personalise-event") {
              final HashMap<String, dynamic> eventProperty = HashMap();
              eventProperty[Analytics.propertyContentName] = posterInfo!.poster.getName();
              eventProperty[Analytics.propertyShareContentSource] = widget.contentSource;
              eventProperty[Analytics.propertyPluginHeader] = Utility().getPluginHeader(
                widget.comingFrom == AppRouter.mcDirectory
                    ? WidgetName.marketing_collateral.name
                    : WidgetName.poster_of_the_day.name,
              );
              eventProperty[Analytics.propertyPluginName] = Utility().getPluginName(
                widget.comingFrom == AppRouter.mcDirectory
                    ? WidgetName.marketing_collateral.name
                    : WidgetName.poster_of_the_day.name,
              );
              context.analytics.sendEvent(Analytics.eventPersonalizePoster, eventProperty);
            }
          } on Exception catch (e) {
            Log.e("Sharpsell - Poster message event error - $e");
          }
        },
      );
    }
  }

  void _removeEventListenerForWeb() {
    if (UniversalPlatform.isWeb) {
      _shareEventStreamSub.cancel();
    }
  }
}

/// How [_handleIncomingPosterFile] routed one iframe payload.
enum _PosterFileIntent { ignored, download, commwizShare, nativeShare }

class _SyncDoneEmptyStateOrLoader extends StatelessWidget {
  const _SyncDoneEmptyStateOrLoader({required this.isSyncDone});
  final bool isSyncDone;

  @override
  Widget build(BuildContext context) {
    return isSyncDone
        ? Center(
            child: const EmptyStateWidget(
              errorImage: 'assets/images/no_content.svg',
              errorHeading: 'No content found',
              errorSubHeading: 'Please try again later',
            ),
          )
        : const Center(child: CircularLoader());
  }
}
