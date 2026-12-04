import 'dart:collection';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:mime/mime.dart';
import 'package:provider/provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sharpsell/components/share_buttons.dart';
import 'package:sharpsell/constants/icons.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/app/common_tasks/screenshot_capture.dart';
import 'package:sharpsell/smartsell/app/common_widgets/cached_image.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/common_widgets/empty_state_widget.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/commwiz_share.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell/smartsell/features/private_share/private_share_bottom_sheet.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/digital_visiting_card/dvc_view_model.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/smartsell/models/profile_pic_info.dart';
import 'package:sharpsell/standard_components/breadcrums.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/standard_layout.dart';
import 'package:sharpsell/standard_components/standard_mobile_app_bar.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:universal_platform/universal_platform.dart';

class DvcPage extends StatefulWidget {
  const DvcPage({Key? key}) : super(key: key);

  @override
  _DvcPageState createState() => _DvcPageState();
}

class _DvcPageState extends State<DvcPage> {
  late DvcViewModel viewModel;
  late ScreenshotController screenshotController;
  bool isTrackableContentUrlEnabled = false;
  bool get _isCommwizShareEnabled => CommwizShareConfigHelper.isShareEnabled;

  @override
  void initState() {
    super.initState();
    screenshotController = ScreenshotController();
    viewModel = context.read<DvcViewModel>();
    viewModel.loadDvcData();
    HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyPluginHeader] = Utility().getPluginHeader(
      WidgetName.digital_visiting_card.name,
    );
    eventProperty[Analytics.propertyPluginName] = Utility().getPluginName(
      WidgetName.digital_visiting_card.name,
    );
    viewModel.sendDigitalVisitingCardEvent(Analytics.eventDVCViewCard, eventProperty);
    context.appModel.userSignature.addListener(() {
      viewModel.refreshOnProfileEdit();
    });
    isTrackableContentUrlEnabled = Sharpsell().getTrackContentEnabled();
  }

  @override
  Widget build(BuildContext context) {
    if (context.getBreakPoint == BreakPoint.mobile) {
      return Scaffold(
        backgroundColor: context.theme.white,
        appBar: StandardMobileAppBar(
          title: context.homeScreenWidgetInfo
              .getWidgetInfo(WidgetName.digital_visiting_card)
              .heading,
          // shadowColor: context.theme.smallShadow.color,
          actions: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: SmartsellSpacingConstants.spacing8,
                vertical: SmartsellSpacingConstants.spacing4,
              ),
              child: IconButton(
                onPressed: () {
                  HashMap<String, dynamic> eventProperty = HashMap();
                  eventProperty[Analytics.propertyPluginHeader] = Utility().getPluginHeader(
                    WidgetName.digital_visiting_card.name,
                  );
                  eventProperty[Analytics.propertyPluginName] = Utility().getPluginName(
                    WidgetName.digital_visiting_card.name,
                  );
                  viewModel.sendDigitalVisitingCardEvent(
                    Analytics.eventDVCPersonalizeCard,
                    eventProperty,
                  );
                  context.pushNamed(AppRouter.dvcProfileDetails);
                },
                icon: Icon(Icons.edit_outlined, color: context.theme.black),
              ),
            ),
          ],
        ),
        body: ValueListenableBuilder<DvcPageState>(
          valueListenable: viewModel.state,
          builder: (_, state, __) {
            switch (state) {
              case DvcPageState.loading:
                return const Center(child: CircularLoader());
              case DvcPageState.fail:
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Couldn't fetch data.\nPlease check your network and retry!!",
                        style: context.theme.textTheme.heading5Dark,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: SmartsellSpacingConstants().m),
                      SharpsellButton(
                        label: 'Retry',
                        hierarchy: ButtonHierarchy.deprecatedFilled,
                        onPressed: viewModel.loadDvcData,
                      ),
                    ],
                  ),
                );
              case DvcPageState.notFound:
                return LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      child: Container(
                        constraints: BoxConstraints(minHeight: constraints.maxHeight),
                        alignment: Alignment.center,
                        child: EmptyStateWidget(
                          errorImage: 'assets/images/no_content.svg',
                          errorHeading: 'Sorry, this is empty!',
                          errorSubHeading:
                              'Looks like there are no cards added here yet. We will notify you when they are added.',
                          showGoBackButton: true,
                          onGoBackPressed: () {
                            RouterCommands.pop(context);
                          },
                        ),
                      ),
                    );
                  },
                );
              case DvcPageState.success:
                return mobileScreenView();
            }
          },
        ),
      );
    } else {
      return ValueListenableBuilder<DvcPageState>(
        valueListenable: viewModel.state,
        builder: (_, state, __) {
          Widget child;
          switch (state) {
            case DvcPageState.loading:
              child = const Center(child: CircularLoader());
              break;
            case DvcPageState.fail:
              child = LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    child: Container(
                      constraints: BoxConstraints(minHeight: constraints.maxHeight),
                      alignment: Alignment.center,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Couldn't fetch data.\nPlease check your network and retry!!",
                            style: context.theme.textTheme.heading5Dark,
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: SmartsellSpacingConstants().m),
                          SharpsellButton(
                            label: 'Retry',
                            hierarchy: ButtonHierarchy.deprecatedFilled,
                            onPressed: viewModel.loadDvcData,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
              break;
            case DvcPageState.notFound:
              child = LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    child: Container(
                      constraints: BoxConstraints(minHeight: constraints.maxHeight),
                      alignment: Alignment.center,
                      child: EmptyStateWidget(
                        errorImage: 'assets/images/no_content.svg',
                        errorHeading: 'Sorry, this is empty!',
                        errorSubHeading:
                            'Looks like there are no cards added here yet. We will notify you when they are added.',
                        showGoBackButton: true,
                        onGoBackPressed: () {
                          RouterCommands.pop(context);
                        },
                      ),
                    ),
                  );
                },
              );
              break;
            case DvcPageState.success:
              child = LayoutBuilder(
                builder: (context, constraints) {
                  return Container(
                    padding: EdgeInsets.only(
                      right: constraints.maxWidth > SmartsellSpacingConstants.maxWidthConstant
                          ? constraints.maxWidth - SmartsellSpacingConstants.maxWidthConstant
                          : 0,
                    ),
                    child: mobileScreenView(),
                  );
                },
              );
              break;
          }
          return Scaffold(
            body: SafeArea(
              child: StandardLayout(
                breadcrumbs: [
                  Breadcrum(title: 'Home', function: () => RouterCommands.goToHome(context)),
                  Breadcrum(
                    title: context.homeScreenWidgetInfo
                        .getWidgetInfo(WidgetName.digital_visiting_card)
                        .heading,
                    function: () => null,
                  ),
                ],
                currentRoute: AppRouter.dvc,
                settings: PageHeaderSettings(
                  title: context.homeScreenWidgetInfo
                      .getWidgetInfo(WidgetName.digital_visiting_card)
                      .heading,
                  isBackVisible: true,
                  textButton: state == DvcPageState.success
                      ? SharpsellButtonSettings(
                          text: "Edit Profile",
                          onTap: () {
                            HashMap<String, dynamic> eventProperty = HashMap();
                            eventProperty[Analytics.propertyPluginHeader] = Utility()
                                .getPluginHeader(WidgetName.digital_visiting_card.name);
                            eventProperty[Analytics.propertyPluginName] = Utility().getPluginName(
                              WidgetName.digital_visiting_card.name,
                            );
                            viewModel.sendDigitalVisitingCardEvent(
                              Analytics.eventDVCPersonalizeCard,
                              eventProperty,
                            );
                            context.pushNamed(AppRouter.dvcProfileDetails);
                          },
                        )
                      : null,
                  filledButton: state == DvcPageState.success
                      ? SharpsellButtonSettings(
                          text: _dvcShareButtonText(context),
                          prefix: _dvcShareButtonPrefix(context),
                          onTap: () {
                            _shareDVC();
                          },
                        )
                      : null,
                  // CommWiz uses a single share entry point; hide WhatsApp.
                  deprecatedFilledButton:
                      !_isCommwizShareEnabled && !context.isBrowser && state == DvcPageState.success
                          ? SharpsellButtonSettings(
                              text: SharpsellStringConstants.whatsappButtonText,
                              prefix: AppIcons.whatsApp,
                              onTap: () {
                                _shareDVC(isWhatsapp: true);
                              },
                            )
                          : null,
                ),
                child: child,
              ),
            ),
          );
        },
      );
    }
  }

  Widget mobileScreenView() {
    return Column(
      children: [
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(SmartsellSpacingConstants.spacing12),
            child: LayoutBuilder(
              builder: (_, BoxConstraints constraints) {
                viewModel.calculateCardConstraints(
                  maxWidth: constraints.maxWidth,
                  maxHeight: constraints.maxHeight,
                );
                return Align(
                  alignment: (BreakPoint.mobile == context.getBreakPoint)
                      ? Alignment.center
                      : Alignment.centerLeft,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // if (BreakPoint.mobile == context.getBreakPoint) SizedBox(height: viewModel.cardTopOffset),
                      Screenshot(
                        controller: screenshotController,
                        child: Stack(
                          children: [
                            CachedImage(
                              imageUrl: viewModel.bgUrl,
                              height: viewModel.cardHeight,
                              width: viewModel.cardWidth,
                              fit: BoxFit.fill,
                              cacheManager: FileStore.contentCache,
                              placeHolder: Container(
                                height: viewModel.cardHeight,
                                width: viewModel.cardWidth,
                                color: context.theme.lightGrey,
                              ),
                              errorWidget: Container(
                                height: viewModel.cardHeight,
                                width: viewModel.cardWidth,
                                color: context.theme.lightGrey,
                              ),
                            ),
                            ..._getTextWidgets(),
                            ..._getImageWidgets(),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
        if (BreakPoint.mobile == context.getBreakPoint)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing12),
            child: _isCommwizShareEnabled
                ? SizedBox(
                    width: double.infinity,
                    child: SharpsellButton(
                      hierarchy: ButtonHierarchy.filled,
                      leftIcon: const Icon(Icons.share_outlined),
                      label: SharpsellStringConstants.privateShareText,
                      onPressed: () => _shareDVC(),
                    ),
                  )
                : ShareButtons(
                    onTapShare: (isWhatsappShare) {
                      _shareDVC(isWhatsapp: isWhatsappShare);
                    },
                  ),
          ),
        if (BreakPoint.mobile == context.getBreakPoint)
          SizedBox(height: SmartsellSpacingConstants.spacing12),
        // Tablet and web UI is not finalized
      ],
    );
  }

  List<Widget> _getTextWidgets() {
    final List<Widget> list = [];
    for (final element in viewModel.textElements) {
      list.add(
        Positioned(
          top: viewModel.getTop(element.topMargin.toDouble()),
          left: viewModel.getLeft(element.leftMargin.toDouble()),
          right: viewModel.getRight(element.rightMargin.toDouble()),
          child: Text(
            viewModel.getFormattedText(element.defaultValue),
            textAlign: element.textAlign,
            style: element.fontFamily == "primary"
                ? context.theme.textTheme.primaryStyle.copyWith(
                    color: element.color,
                    fontStyle: element.style,
                    fontWeight: element.weight,
                    fontSize: viewModel.getFont(element.fontSize.toDouble()),
                  )
                : context.theme.textTheme.secondaryStyle.copyWith(
                    color: element.color,
                    fontStyle: element.style,
                    fontWeight: element.weight,
                    fontSize: viewModel.getFont(element.fontSize.toDouble()),
                  ),
          ),
        ),
      );
    }
    return list;
  }

  List<Widget> _getImageWidgets() {
    final List<Widget> list = [];
    for (final element in viewModel.imageElements) {
      Widget widget;
      if (element.isProfileImage) {
        final ProfilePicInfo? profilePicInfo = viewModel.profilePicInfo;
        if (profilePicInfo != null && profilePicInfo.profilePicExists) {
          if (profilePicInfo.isLocalPath) {
            widget = Image.file(
              File(profilePicInfo.path),
              height: viewModel.getHeight(element.height.toDouble()),
              width: viewModel.getWidth(element.width.toDouble()),
              fit: BoxFit.fitHeight,
            );
          } else {
            widget = CachedImage(
              height: viewModel.getHeight(element.height.toDouble()),
              width: viewModel.getWidth(element.width.toDouble()),
              fit: BoxFit.fitHeight,
              imageUrl: profilePicInfo.path,
              cacheManager: FileStore.cache,
              errorWidget: ColoredBox(
                color: context.theme.backgroundGreyDeprecated,
                child: Icon(Icons.error_outline, color: context.theme.white),
              ),
              placeHolder: SvgPicture.asset(
                'assets/images/ss_content_placeholder.svg',
                package: 'sharpsell',
                fit: BoxFit.cover,
              ),
            );
          }
        } else {
          widget = SizedBox(
            height: viewModel.getHeight(element.height.toDouble()),
            width: viewModel.getWidth(element.width.toDouble()),
            child: SvgPicture.asset(
              'assets/images/ss_content_placeholder.svg',
              package: 'sharpsell',
              fit: BoxFit.cover,
            ),
          );
        }
      } else {
        widget = SizedBox(
          height: viewModel.getHeight(element.height.toDouble()),
          width: viewModel.getWidth(element.width.toDouble()),
          child: SvgPicture.asset(
            'assets/images/ss_content_placeholder.svg',
            package: 'sharpsell',
            fit: BoxFit.cover,
          ),
        );
      }
      if (element.imageShape == ImageElementShape.circle) {
        widget = ClipOval(child: widget);
      }
      list.add(
        Positioned(
          top: viewModel.getTop(element.topMargin.toDouble()),
          left: viewModel.getLeft(element.leftMargin.toDouble()),
          child: widget,
        ),
      );
    }
    return list;
  }

  String _dvcShareButtonText(BuildContext context) {
    if (_isCommwizShareEnabled) {
      return SharpsellStringConstants.privateShareText;
    }
    if (SharpsellPreference().isPrivateShareEnabled()) {
      return SharpsellStringConstants.privateShareText;
    }
    if (context.isDesktopBrowser) {
      return isTrackableContentUrlEnabled
          ? SharpsellStringConstants.copyUrlButtonText
          : SharpsellStringConstants.downloadButtonText;
    }
    return SharpsellStringConstants.privateShareText;
  }

  IconData _dvcShareButtonPrefix(BuildContext context) {
    if (_isCommwizShareEnabled || SharpsellPreference().isPrivateShareEnabled()) {
      return Icons.share_outlined;
    }
    if (context.isDesktopBrowser) {
      return isTrackableContentUrlEnabled ? Icons.content_copy_outlined : Icons.download_outlined;
    }
    return Icons.share_outlined;
  }

  // All the plugin related properties for analytics are added here
  HashMap<String, dynamic> getAnalyticsProperties() {
    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertyPluginHeader] = Utility().getPluginHeader(
      WidgetName.digital_visiting_card.name,
    );
    eventProperty[Analytics.propertyPluginName] = Utility().getPluginName(
      WidgetName.digital_visiting_card.name,
    );

    return eventProperty;
  }

  Future<void> _shareDVC({bool isWhatsapp = false}) async {
    if (_isCommwizShareEnabled) {
      final Uint8List? previewBytes = await screenshotController.capture(pixelRatio: 2);
      if (!mounted) return;
      final pluginProperties = getAnalyticsProperties();
      pluginProperties.addAll({
        Analytics.propertyShareContentSource: Analytics.analyticsShareViaCommwiz,
      });
      await CommwizShare.show(
        context,
        content: CommwizShareContent(
          pluginName: Utility().getPluginName(WidgetName.digital_visiting_card.name),
          contentType: CommwizShareContentType.image,
          contentTypeUrl: viewModel.bgUrl,
          previewBytes: previewBytes,
          shareText: viewModel.shareText ?? '',
        ),
        pluginSuffix: Analytics.commwizPluginSuffixDigitalVisitingCard,
        pluginProperties: pluginProperties,
      );
      return;
    }

    if (SharpsellPreference().isPrivateShareEnabled()) {
      const String fileName = 'digital_visiting_card.png';
      XFile? file;
      if (UniversalPlatform.isWeb && !context.isMobileOrTabletBrowser) {
        Uint8List? data = await ScreenshotCapture.captureWeb(
          controller: screenshotController,
          pixelRatio: 4,
        );

        if (!mounted || data == null) return;

        file = XFile.fromData(data, name: fileName, mimeType: lookupMimeType(fileName));
      } else {
        final String folder = await FileStore.getGeneratedPdfPath(fileName: '');
        String? path = await ScreenshotCapture.capture(
          controller: screenshotController,
          dirPath: folder,
          fileName: fileName,
        );
        if (!mounted || path == null) return;

        file = XFile(path, name: fileName, mimeType: lookupMimeType(fileName));
      }
      PrivateShareUtility().showShareBottomSheet(
        context: context,
        file: file,
        fileName: fileName,
        text: viewModel.shareText ?? "",
        analyticsModel: PrivateShareAnalyticModel(
          pluginDisplayName: Utility().getPluginHeader(WidgetName.digital_visiting_card.name),
          pluginName: Utility().getPluginName(WidgetName.digital_visiting_card.name),
          shareType: "private",
          contentType: Analytics.contentTypePoster,
          contentName: fileName,
          categoryName: "",
          subCategoryName: "",
          directoryName: "",
          productName: "",
          pageName: "",
          pageType: "",
          pageIsDefault: "",
          // Passing null for boolean
          contentLanguage: "",
          clickSource: "",
          applinkName: "",
          applinkId: "",
        ),
      );
    } else {
      const String fileName = 'digital_visiting_card.png';
      final HashMap<String, dynamic> analyticsData = getAnalyticsProperties();

      if (!(context.isDesktopBrowser)) {
        if (!isWhatsapp) {
          viewModel.sendDigitalVisitingCardEvent(Analytics.eventDVCShareViaApps);
          analyticsData[Analytics.propertyShareContentSource] = Analytics.analyticsShareViaAppsID;
        } else {
          viewModel.sendDigitalVisitingCardEvent(Analytics.eventDVCShareViaWhatsapp);
          analyticsData[Analytics.propertyShareContentSource] =
              Analytics.analyticsWhatsappUnsavedContactID;
        }

        if (!context.isBrowser) {
          if (!isTrackableContentUrlEnabled &&
              !(isWhatsapp || viewModel.prospectCollectionConfigForDvc)) {
            viewModel.sendDigitalVisitingCardEvent(Analytics.eventDVCShareCard, analyticsData);
          }
        }
      } else {
        viewModel.sendDigitalVisitingCardEvent(Analytics.eventDVCDownload, analyticsData);
      }

      Utility().shareOrDownload(
        context: context,
        isScreenshotDownload: true,
        screenshotController: screenshotController,
        isWhatsAppShare: isWhatsapp,
        fileName: fileName,
        isBase64File: context.isPWA,
        featureName: context.homeScreenWidgetInfo
            .getWidgetInfo(WidgetName.digital_visiting_card)
            .heading,
        featureHeading: WidgetName.digital_visiting_card.name,
        isProspectDataEnabled: viewModel.prospectCollectionConfigForDvc,
        shareText: viewModel.shareText,
        analyticsEventData: analyticsData,
        eventName: isWhatsapp ? Analytics.eventDVCShareViaWhatsapp : Analytics.eventDVCShareCard,
      );
    }
  }
}
