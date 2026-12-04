import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sharpsell/components/share_buttons.dart';
import 'package:sharpsell/constants/icons.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/native_channel.dart';
import 'package:sharpsell/smartsell/app/common_tasks/string_helper.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_widgets/cached_image.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/common_widgets/configurable_image.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/navigation/plugin_bootstrap.dart';
import 'package:sharpsell/smartsell/app/plugin/plugin_type.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/commwiz_share.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell/smartsell/features/private_share/private_share_bottom_sheet.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/context_extensions.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/language.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/video.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/route_args/mc_video_data.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/content_item.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/directory_with_info.dart';
import 'package:sharpsell/smartsell/features/sync/screens/base_sync_screen.dart'
    show PluginSyncOutcome;
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/standard_components/breadcrums.dart';
import 'package:sharpsell/standard_components/fullscreen_popup.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/standard_layout.dart';
import 'package:sharpsell/standard_components/standard_mobile_app_bar.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:sharpsell_design_library/app/app.dart';

class VideoViewPage extends StatefulWidget {
  final int videoId;
  final int directoryId;

  const VideoViewPage({
    Key? key,
    required this.videoId,
    required String contentSource,
    required this.directoryId,
  }) : super(key: key);

  @override
  _VideoViewPageState createState() => _VideoViewPageState();
}

class _VideoViewPageState extends State<VideoViewPage> {
  //region Property Declaration
  MethodChannel iosSecureScreenShotChannel = const MethodChannel('secureScreenshotChannel');
  McVideoData? mcVideoData;
  bool isPluginSyncDone = false;

  /// True while [FullScreenPopup] is on the stack. Share overlays do not
  /// unmount it, so the player keeps playing unless we pop this first.
  bool _isVideoPopupOpen = false;
  bool get _isCommwizShareEnabled => CommwizShareConfigHelper.isShareEnabled;

  //endregion Property Declaration

  //region Override Declaration
  @override
  void initState() {
    super.initState();
    _onPluginSyncEnded(null);
  }

  void _onPluginSyncEnded(PluginSyncOutcome? _) {
    getVideoData().then((_) {
      if (!mounted) return;
      context.analytics.sendEvent(Analytics.eventViewContent, getAnalyticsProperties(isView: true));
    });
  }

  @override
  void dispose() {
    // this method to the user can take screenshots of your application
    iosSecureScreenShotChannel.invokeMethod("unSecureiOS");
    // TODO: implement dispose
    super.dispose();
  }

  //endregion Override Declaration

  //region Widgets Declaration
  Widget _pluginBody({required BuildContext context, required WidgetBuilder bodyBuilder}) {
    if (isPluginSyncDone) {
      return bodyBuilder(context);
    }
    return PluginBootstrapBody(
      parentContext: context,
      pluginType: PluginType.enablement,
      onSyncEnded: (outcome) {
        if (!mounted) return;
        setState(() => isPluginSyncDone = true);
        _onPluginSyncEnded(outcome);
      },
      bodyBuilder: bodyBuilder,
    );
  }

  @override
  Widget build(BuildContext context) {
    if ([BreakPoint.mobile].contains(context.getBreakPoint)) {
      if (mcVideoData?.isScreenshotEnabled ?? false) {
        NativeChannel.enableScreenShotBasedOnGlobalValue();
      } else {
        NativeChannel.disableScreenShot();
      }
      return Scaffold(
        backgroundColor: context.theme.white,
        appBar: StandardMobileAppBar(
          title: mcVideoData?.video.name ?? "",
          actions: [
            if (mcVideoData != null &&
                (context.preferences.getCompanyInfo()?.global.allowDownloadMarketingContent ??
                    false) &&
                !mcVideoData!.isConfidential &&
                mcVideoData!.video.isS3Video() &&
                !context.isDesktopBrowser)
              buildDownloadButton(),
          ],
        ),
        body: _pluginBody(
          context: context,
          bodyBuilder: (_) =>
              (mcVideoData != null) ? mobileScreenBody() : const Center(child: CircularLoader()),
        ),
      );
    } else {
      return Scaffold(
        body: SafeArea(
          child: StandardLayout(
            currentRoute: AppRouter.mcDirectory,
            settings: PageHeaderSettings(
              title: mcVideoData?.video.name ?? "",
              isBackVisible: true,
              iconButton2:
                  (mcVideoData != null &&
                      _isCommwizShareEnabled &&
                      (context.preferences.getCompanyInfo()?.global.allowDownloadMarketingContent ??
                          false) &&
                      !mcVideoData!.isConfidential &&
                      (mcVideoData?.video.isS3Video() ?? false) &&
                      !SharpsellPreference().isPrivateShareEnabled())
                  ? buildDownloadButton()
                  : null,
              deprecatedFilledButton: !_isCommwizShareEnabled &&
                      (mcVideoData != null && (!mcVideoData!.isConfidential)) &&
                      !context.isBrowser &&
                      !SharpsellPreference().isPrivateShareEnabled()
                  ? SharpsellButtonSettings(
                      text: SharpsellStringConstants.whatsappButtonText,
                      prefix: AppIcons.whatsApp,
                      onTap: () => _onVideoShared(isWhatsapp: true),
                    )
                  : null,
              filledButton: (mcVideoData != null && (!mcVideoData!.isConfidential))
                  ? SharpsellButtonSettings(
                      text: _shareButtonText(context),
                      prefix: _shareButtonPrefix(context),
                      onTap: _onVideoShared,
                    )
                  : null,
            ),
            breadcrumbs: [
              Breadcrum(title: 'Home', function: () => RouterCommands.goToHome(context)),
              Breadcrum(
                title: context.homeScreenWidgetInfo
                    .getWidgetInfo(WidgetName.marketing_collateral)
                    .heading,
                function: () => RouterCommands.pop(context),
              ),
              Breadcrum(title: mcVideoData?.video.name ?? "", function: () => null),
            ],
            child: _pluginBody(
              context: context,
              bodyBuilder: (_) {
                if (mcVideoData == null) {
                  return const Center(child: CircularLoader());
                }
                return LayoutBuilder(
                  builder: (context, constraints) {
                    return Padding(
                      padding: EdgeInsets.only(
                        right: constraints.maxWidth > SmartsellSpacingConstants.maxWidthConstant
                            ? constraints.maxWidth - SmartsellSpacingConstants.maxWidthConstant
                            : 0,
                      ),
                      child: Column(
                        children: [
                          Container(
                            constraints: const BoxConstraints(maxWidth: 720),
                            child: Padding(
                              padding: EdgeInsets.only(left: SmartsellSpacingConstants.spacing16),
                              child: _getVideoCard(),
                            ),
                          ),
                          SizedBox(height: SmartsellSpacingConstants.spacing24),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: SmartsellSpacingConstants().m,
                            ),
                            child: Text(
                              mcVideoData?.video.description ?? "",
                              maxLines: 6,
                              style: context.theme.textTheme.paragraph3Dark,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ),
      );
    }
  }

  IconButton buildDownloadButton() => IconButton(
    onPressed: () {
      downloadFile();
    },
    icon: Icon(Icons.download_outlined, color: context.theme.black),
  );

  void downloadFile() {
    if (mcVideoData!.video.videoUrl.contains('mp4')) {
      final HashMap<String, dynamic> eventProperty = getAnalyticsProperties(isView: true);
      context.analytics.sendEvent(Analytics.eventDownloadContent, eventProperty);
      Utility().downloadFiles(
        context: context,
        fileName: mcVideoData!.video.name,
        url: mcVideoData!.video.videoUrl,
        fileType: '.mp4',
      );
    } else {
      Toast.show(context: context, text: 'We can only download mp4 files. Please contact admin.');
    }
  }

  Widget mobileScreenBody() {
    return Column(
      children: [
        SizedBox(height: SmartsellSpacingConstants().doubleXL),
        Padding(padding: EdgeInsets.all(SmartsellSpacingConstants().l1), child: _getVideoCard()),
        const Expanded(child: SizedBox()),
        if (mcVideoData!.isConfidential || context.getBreakPoint != BreakPoint.mobile)
          const SizedBox()
        else
          Padding(
            padding: EdgeInsets.only(
              left: SmartsellSpacingConstants.spacing12,
              right: SmartsellSpacingConstants.spacing12,
            ),
            child: _isCommwizShareEnabled
                ? SizedBox(
                    width: double.infinity,
                    child: SharpsellButton(
                      hierarchy: ButtonHierarchy.filled,
                      leftIcon: const Icon(Icons.share_outlined),
                      label: SharpsellStringConstants.privateShareText,
                      onPressed: () => _onVideoShared(),
                    ),
                  )
                : ShareButtons(
                    onTapShare: (isWhatsappShare) => _onVideoShared(isWhatsapp: isWhatsappShare),
                    showCopyUrlButton: context.isDesktopBrowser,
                    shouldExpandInWidth: true,
                    isHorizontalStack: true,
                    showOnlyCopyButton: context.isDesktopBrowser,
                  ),
          ),
        SizedBox(height: SmartsellSpacingConstants().l1),
      ],
    );
  }

  Widget _getVideoCard() {
    return Container(
      decoration: BoxDecoration(
        color: context.theme.white,
        borderRadius: BorderRadius.all(
          Radius.circular([BreakPoint.mobile].contains(context.getBreakPoint) ? 16 : 8),
        ),
        boxShadow: [
          BoxShadow(color: context.theme.black.withOpacity(0.15), spreadRadius: 0.5, blurRadius: 2),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.all(
          Radius.circular([BreakPoint.mobile].contains(context.getBreakPoint) ? 16 : 8),
        ),
        child: GestureDetector(
          onTap: () {
            final HashMap<String, dynamic> eventProperty = HashMap();
            eventProperty.putIfAbsent(Analytics.propertyVideoName, () {
              return mcVideoData!.video.name;
            });
            eventProperty[Analytics.propertyPluginHeader] = Utility().getPluginHeader(
              WidgetName.marketing_collateral.name,
            );
            eventProperty[Analytics.propertyPluginName] = Utility().getPluginName(
              WidgetName.marketing_collateral.name,
            );
            context.analytics.sendEvent(Analytics.eventPlayVideo, eventProperty);
            eventProperty.putIfAbsent(Analytics.propertyVideoId, () {
              return mcVideoData!.video.id.toString();
            });
            if (context.getBreakPoint != BreakPoint.mobile) {
              _openVideoPopup(
                builder: (_) => OrientationBuilder(
                  builder: (context, _) {
                    return FullScreenPopup(
                      videoUrl: mcVideoData!.video.videoUrl,
                      heading: mcVideoData!.video.name,
                      isVideoPopup: true,
                      isScreenshotEnabled: mcVideoData?.isScreenshotEnabled ?? false,
                      accentButton: !mcVideoData!.isConfidential
                          ? SharpsellButtonSettings(
                              text: _shareButtonText(context),
                              prefix: _shareButtonPrefix(context),
                              onTap: () {
                                _onVideoShared();
                              },
                            )
                          : null,
                    );
                  },
                ),
              );
            } else {
              _openVideoPopup(
                builder: (_) => OrientationBuilder(
                  builder: (context, _) {
                    return FullScreenPopup(
                      heading: mcVideoData!.video.name,
                      isVideoPopup: true,
                      videoUrl: mcVideoData!.video.videoUrl,
                      shouldAllowVideoRotation: true,
                      isScreenshotEnabled: mcVideoData!.isScreenshotEnabled,
                    );
                  },
                ),
              );
            }
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Flexible(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: CachedImage(
                        imageUrl: mcVideoData!.video.getThumbnailUrl(),
                        height: [BreakPoint.mobile].contains(context.getBreakPoint) ? 227 : 360,
                        fit: BoxFit.cover,
                        cacheManager: FileStore.contentCache,
                        errorWidget: ConfigurableImage(
                          imageName: 'assets/images/Video_thumbnail-min.png',
                          height: [BreakPoint.mobile].contains(context.getBreakPoint) ? 227 : 360,
                          boxFit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Wrap(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.all(Radius.circular(4)),
                            color: context.theme.brandPrimaryLight,
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(SmartsellSpacingConstants().xS),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.preview_outlined, color: context.theme.white),
                                SizedBox(width: SmartsellSpacingConstants().xS),
                                Text(
                                  "Click to View Video",
                                  style: context.theme.textTheme.heading5Light,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if ([BreakPoint.mobile].contains(context.getBreakPoint))
                SizedBox(height: SmartsellSpacingConstants().m),
              if ([BreakPoint.mobile].contains(context.getBreakPoint))
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants().m),
                  child: Text(
                    mcVideoData!.video.name,
                    maxLines: 2,
                    style: context.theme.textTheme.heading2Dark,
                  ),
                ),
              if ((mcVideoData!.video.description ?? "").isNotEmpty &&
                  [BreakPoint.mobile].contains(context.getBreakPoint))
                SizedBox(
                  height: context.getBreakPoint == BreakPoint.mobile
                      ? SmartsellSpacingConstants().s
                      : SmartsellSpacingConstants.spacing24,
                ),
              if ((mcVideoData!.video.description ?? "").isNotEmpty &&
                  [BreakPoint.mobile].contains(context.getBreakPoint))
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: context.getBreakPoint == BreakPoint.mobile
                        ? SmartsellSpacingConstants().m
                        : SmartsellSpacingConstants.spacing24,
                  ),
                  child: Text(
                    mcVideoData!.video.description ?? "",
                    maxLines: context.getBreakPoint == BreakPoint.mobile ? 2 : null,
                    style: context.getBreakPoint == BreakPoint.mobile
                        ? context.theme.textTheme.heading4Dark
                        : context.theme.textTheme.paragraph3Dark,
                    textAlign: context.getBreakPoint == BreakPoint.mobile ? null : TextAlign.center,
                  ),
                ),
              if ([BreakPoint.mobile].contains(context.getBreakPoint))
                SizedBox(height: SmartsellSpacingConstants().m),
            ],
          ),
        ),
      ),
    );
  }

  //endregion Widgets Declaration

  //region Functions Declaration
  HashMap<String, dynamic> getAnalyticsProperties({required bool isView}) {
    // AnalyticEvent :
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty.putIfAbsent(Analytics.propertyContentName, () {
      return mcVideoData?.video.name ?? '';
    });
    eventProperty.putIfAbsent(Analytics.propertyContentType, () {
      return Analytics.contentTypeVideo;
    });
    eventProperty.putIfAbsent(Analytics.propertyContentLanguage, () {
      return mcVideoData?.language ?? '';
    });
    eventProperty.putIfAbsent(
      isView ? Analytics.propertyViewContentSource : Analytics.propertyShareContentSource,
      () {
        return mcVideoData?.contentSource ?? '';
      },
    );
    eventProperty.putIfAbsent(Analytics.propertyContentId, () {
      return mcVideoData?.video.id.toString();
    });
    eventProperty[Analytics.propertyPluginHeader] = Utility().getPluginHeader(
      WidgetName.marketing_collateral.name,
    );
    eventProperty[Analytics.propertyPluginName] = Utility().getPluginName(
      WidgetName.marketing_collateral.name,
    );

    return eventProperty;
  }

  String _shareButtonText(BuildContext context) {
    if (_isCommwizShareEnabled || SharpsellPreference().isPrivateShareEnabled()) {
      return SharpsellStringConstants.privateShareText;
    }
    if (context.isDesktopBrowser) {
      return SharpsellStringConstants.copyUrlButtonText;
    }
    return SharpsellStringConstants.getShareButtonText();
  }

  IconData _shareButtonPrefix(BuildContext context) {
    if (_isCommwizShareEnabled || SharpsellPreference().isPrivateShareEnabled()) {
      return Icons.share_outlined;
    }
    if (context.isDesktopBrowser) {
      return Icons.content_copy_outlined;
    }
    return Icons.share_outlined;
  }

  Future<void> _closeVideoPopupIfOpen() async {
    if (!_isVideoPopupOpen || !mounted) return;
    _isVideoPopupOpen = false;
    Log.i('Sharpsell - Closing directory video popup before CommWiz share');
    Navigator.of(context).pop();
    // Dispose the player before the share overlay is inserted.
    await Future<void>.delayed(Duration.zero);
  }

  void _openVideoPopup({required WidgetBuilder builder}) {
    _isVideoPopupOpen = true;
    showDialog<void>(context: context, useRootNavigator: false, builder: builder).whenComplete(() {
      _isVideoPopupOpen = false;
    });
  }

  Future<void> _onVideoShared({bool isWhatsapp = false}) async {
    if (_isCommwizShareEnabled) {
      if (mcVideoData == null) return;
      await _closeVideoPopupIfOpen();
      if (!mounted) return;
      final pluginProperties = getAnalyticsProperties(isView: false);
      pluginProperties.addAll({Analytics.propertyShareMedium: Analytics.analyticsShareViaCommwiz});
      await CommwizShare.show(
        context,
        content: CommwizShareContent(
          pluginName: Utility().getPluginName(WidgetName.marketing_collateral.name),
          contentType: CommwizShareContentType.video,
          contentTypeUrl: mcVideoData!.video.videoUrl,
          thumbnailUrl: mcVideoData!.video.getThumbnailUrl(),
          shareText: StringHelper.appendShareUrl(
            StringHelper.getFormattedTextForSharing(mcVideoData!.video.shareText ?? ''),
            mcVideoData!.video.videoUrl,
            separator: ' : ',
          ),
          shareVideoAsLink: true,
        ),
        pluginSuffix: Analytics.commwizPluginSuffixMarketingCollateral,
        pluginProperties: pluginProperties,
      );
      return;
    }

    if (SharpsellPreference().isPrivateShareEnabled()) {
      String shareText = StringHelper.getFormattedTextForSharing(
        mcVideoData!.video.shareText ?? "",
      );

      if (shareText.isNotEmpty) {
        shareText += " : ";
      }
      shareText += mcVideoData!.video.videoUrl;
      String fileName = mcVideoData?.video.name ?? "video.mp4";
      if (!fileName.endsWith(".mp4")) {
        fileName = '$fileName.mp4';
      }
      if (!mounted) return;
      PrivateShareUtility().showShareBottomSheet(
        analyticsModel: PrivateShareAnalyticModel(
          pluginDisplayName: Utility().getPluginHeader(WidgetName.marketing_collateral.name),
          pluginName: Utility().getPluginName(WidgetName.marketing_collateral.name),
          shareType: "private",
          contentType: Analytics.contentTypeVideo,
          contentName: fileName,
          categoryName: "",
          subCategoryName: "",
          directoryName: mcVideoData?.contentSource ?? "",
          productName: "",
          pageName: "",
          pageType: "",
          pageIsDefault: "",
          // Passing null for boolean
          contentLanguage: mcVideoData?.language ?? "",
          clickSource: "",
          applinkName: "",
          applinkId: "",
        ),
        context: context,
        file: null,
        fileName: fileName,
        text: shareText,
        url: mcVideoData!.video.videoUrl,
      );
    } else {
      final bool isTrackableContentUrlEnabled = Sharpsell().getTrackContentEnabled();
      String? shareText = StringHelper.getFormattedTextForSharing(
        mcVideoData!.video.shareText ?? "",
      );
      if (!isWhatsapp && !isTrackableContentUrlEnabled) {
        if (shareText.isNotEmpty) {
          shareText += " : ";
        }
        shareText += mcVideoData!.video.videoUrl;
      }

      // AnalyticEvent :
      final HashMap<String, dynamic> eventProperty = getAnalyticsProperties(isView: false);

      if (!context.isDesktopBrowser) {
        eventProperty.putIfAbsent(Analytics.propertyShareMedium, () {
          return isWhatsapp
              ? Analytics.analyticsWhatsappUnsavedContactID
              : Analytics.analyticsShareViaAppsID;
        });
      }

      if (!isTrackableContentUrlEnabled) {
        Analytics().sendEvent(
          context.isDesktopBrowser
              ? Analytics.eventDownloadContent
              : isWhatsapp
              ? Analytics.eventContentIntentShareViaWhatsapp
              : Analytics.eventContentIntentShareViaApps,
          eventProperty,
        );
      }

      if (!context.isBrowser) {
        if (!(SharpsellPreference()
                    .getProspectCollectionConfig()
                    .collectProspectDataMarketingCollateral ||
                isWhatsapp) &&
            !context.isDesktopBrowser &&
            !isTrackableContentUrlEnabled) {
          Analytics().sendEvent(Analytics.eventShareContent, eventProperty);
        }
      }

      Utility().shareOrDownload(
        isContainsFile: false,
        isClipboardContent: true,
        urlOrClipboardContent: isWhatsapp || isTrackableContentUrlEnabled
            ? mcVideoData!.video.videoUrl
            : shareText,
        context: context,
        isWhatsAppShare: isWhatsapp,
        featureName: context.homeScreenWidgetInfo
            .getWidgetInfo(WidgetName.marketing_collateral)
            .heading,
        isProspectDataEnabled: SharpsellPreference()
            .getProspectCollectionConfig()
            .collectProspectDataMarketingCollateral,
        shareText: shareText,
        analyticsEventData: eventProperty,
        eventName: context.isDesktopBrowser
            ? Analytics.eventDownloadContent
            : isWhatsapp
            ? Analytics.eventContentIntentShareViaWhatsapp
            : Analytics.eventShareContent,
        featureHeading: WidgetName.marketing_collateral.name,
      );
    }
  }

  Future<void> getVideoData() async {
    final db = context.db;

    final Video? video = await db.directoryDao.getVideoById(videoId: widget.videoId);
    if (video != null) {
      final Language? language = await db.directoryDao.getLanguageById(
        languageId: video.getLanguageId(),
      );
      final DirectoryWithInfo? directoryWithInfo = widget.directoryId > 0
          ? await db.directoryDao.getDirectoryById(directoryId: widget.directoryId)
          : await db.directoryDao.getDirectoryForContentId(
              contentId: video.id,
              contentTypeId: ContentItem.video,
            );
      if (language != null && directoryWithInfo != null) {
        mcVideoData = McVideoData(
          video: video,
          isConfidential: directoryWithInfo.directory.isConfidential,
          isScreenshotEnabled: directoryWithInfo.directory.isScreenshotEnabled,
          contentSource: directoryWithInfo.directory.name,
          language: language.language,
        );
      }
    }
    setState(() {});
  }

  //endregion Functions Declaration
}
