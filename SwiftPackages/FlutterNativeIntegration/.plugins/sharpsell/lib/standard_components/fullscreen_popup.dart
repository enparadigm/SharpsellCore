import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pdfx/pdfx.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_tasks/device_type.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_widgets/expandable_share_fab/expandable_share_fab.dart';
import 'package:sharpsell/smartsell/app/common_widgets/expandable_share_fab/expandable_share_fab_child_info.dart';
import 'package:sharpsell/smartsell/app/common_widgets/share_fab.dart';
import 'package:sharpsell/smartsell/app/common_widgets/video_player/s3_video_player/s3_video_player.dart';
import 'package:sharpsell/smartsell/app/common_widgets/video_player/youtube_video_player.dart';
import 'package:sharpsell/smartsell/app/common_widgets/zoomable_image.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/smartsell_app.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell/smartsell/models/network/meta_data.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/sharpsell_icon_button.dart';
import 'package:sharpsell/standard_components/utility.dart';
import 'package:sharpsell/string_constants.dart';
import 'package:sharpsell_design_library/app/app.dart' hide SharpsellIconButton;
import 'package:universal_platform/universal_platform.dart';

/// Direct files (`.mp4` / `.m3u8`) and extensionless S3 presigned URLs.
bool _isS3VideoUrl(String url) {
  final String lower = url.toLowerCase();
  return lower.contains('.mp4') || lower.contains('.m3u8') || lower.contains('amazonaws.com');
}

class FullScreenPopup extends StatefulWidget {
  final String? videoUrl;
  final String? videoDescription;
  final String heading;
  final bool isScreenshotEnabled;
  final bool isVideoPopup;
  final bool isPresentation;
  SharpsellButtonSettings? primaryButton;
  SharpsellButtonSettings? accentButton;
  VoidCallback? onVideoEnd;
  VoidCallback? onBackClick;
  bool verticalOrientation;
  bool isRoleplaySampleVideo;
  final dynamic pdfUrl;
  final Uint8List? pdfBytes;
  final bool isPdfPopup;
  final bool isForMultipager;
  final String? pdfName;
  final String? pdfShareText;
  final bool isPdfConfidential;
  final bool isCertificatePopup;
  final bool isPosterPopup;
  final bool isShareable;
  final Function(bool isWhatsappShare)? onShareClick;
  final Widget? certificateWidget;
  final void Function(BuildContext context)? onCertificateShare;
  final dynamic posterFile;
  final bool isPosterZoomable;
  final BoxFit? boxFit;
  final Course? course;
  final Widget? presentationWidget;
  final bool isWidgetPopup;
  final bool isUrl;
  final Widget? childWidget;
  final double? maxWidth;
  final VoidCallback? onPdfComplete;
  final bool isInitialOrientationChangeNotRequired;
  final bool shouldAllowVideoRotation;
  final bool disableVideoSeeking;

  FullScreenPopup({
    required this.heading,
    Key? key,
    this.videoUrl,
    this.videoDescription,
    this.pdfUrl,
    this.pdfBytes,
    this.pdfName,
    this.pdfShareText,
    this.primaryButton,
    this.accentButton,
    this.onVideoEnd,
    this.onBackClick,
    this.onShareClick,
    this.certificateWidget,
    this.onCertificateShare,
    this.course,
    this.posterFile,
    this.isUrl = false,
    this.verticalOrientation = false,
    this.isShareable = false,
    this.isRoleplaySampleVideo = false,
    this.isScreenshotEnabled = false,
    this.isPresentation = false,
    this.isVideoPopup = false,
    this.isPdfPopup = false,
    this.isForMultipager = false,
    this.isCertificatePopup = false,
    this.isPosterPopup = false,
    this.isPdfConfidential = false,
    this.isWidgetPopup = false,
    this.isPosterZoomable = false,
    this.isInitialOrientationChangeNotRequired = false,
    this.shouldAllowVideoRotation = false,
    this.disableVideoSeeking = false,
    this.presentationWidget,
    this.childWidget,
    this.boxFit,
    this.maxWidth,
    this.onPdfComplete,
  }) : super(key: key);

  @override
  State<FullScreenPopup> createState() => _FullScreenPopupState();
}

class _FullScreenPopupState extends State<FullScreenPopup> {
  bool isS3PlayerRequired = false;
  Orientation? _lastOrientation;

  bool get _isCommwizShareEnabled => CommwizShareConfigHelper.isShareEnabled;

  @override
  void initState() {
    super.initState();
    sharpSellEventBus.fire(GlobalNavStateChange(false));
    if (widget.isVideoPopup) {
      if (!context.isBrowser) {
        if (widget.shouldAllowVideoRotation) {
          _setAllowRotationOrientation();
        } else if (!widget.isInitialOrientationChangeNotRequired) {
          SystemChrome.setPreferredOrientations(
              [if (DeviceType().isPhone) DeviceOrientation.landscapeLeft]);
          SystemChrome.setEnabledSystemUIMode(SystemUiMode.leanBack);
        }
      }
      if ((widget.videoUrl ?? "").isNotEmpty) {
        isS3PlayerRequired = _isS3VideoUrl(widget.videoUrl!);
      }
    }
  }

  @override
  Future<void> dispose() async {
    sharpSellEventBus.fire(GlobalNavStateChange(true));
    super.dispose();
    if (!context.isBrowser &&
        (!widget.isInitialOrientationChangeNotRequired || widget.shouldAllowVideoRotation)) {
      await _returnToPreviousOrientation();
    }
  }

  void _setAllowRotationOrientation() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.leanBack);
  }

  Future<void> _returnToPreviousOrientation() async {
    await SystemChrome.setPreferredOrientations(
        [if (DeviceType().isPhone) DeviceOrientation.portraitUp]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: SystemUiOverlay.values);
  }

  @override
  Widget build(BuildContext context) {
    final bool shouldUseBottomShareActions =
        widget.isShareable && context.getBreakPoint == BreakPoint.mobile;

    if (widget.isVideoPopup && (widget.videoUrl ?? "").isNotEmpty) {
      final bool isS3Video = _isS3VideoUrl(widget.videoUrl!);
      if (!isS3Video && widget.videoUrl!.contains("shorts")) {
        Log.e(
            "Sharpsell - Received a youtube short URL in youtube player. URL - ${widget.videoUrl!}");
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            Toast.show(context: context, text: "Not a valid video url");
            RouterCommands.pop(context);
          }
        });
        return const SizedBox.shrink();
      }
    }

    if ((widget.videoUrl ?? "").isNotEmpty && !isS3PlayerRequired) {
      isS3PlayerRequired = _isS3VideoUrl(widget.videoUrl!);
    }

    return WillPopScope(
      onWillPop: () async {
        if (!context.isBrowser && context.getBreakPoint == BreakPoint.mobile)
          RouterCommands.pop(context);
        return true;
      },
      child: SafeArea(
        child: Dialog(
          insetPadding: EdgeInsets.zero,
          backgroundColor: context.theme.black.withOpacity(0.8),
          child: Padding(
            padding: EdgeInsets.all(SmartsellSpacingConstants.spacing16),
            child: SizedBox(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              child: Stack(
                children: [
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SharpsellIconButton(
                            icon: Icons.arrow_back_ios_new_rounded,
                            isIconWhite: true,
                            onButtonPressed: () {
                              if (widget.onBackClick != null) {
                                widget.onBackClick?.call();
                              } else {
                                RouterCommands.pop(context);
                              }
                            },
                          ),
                          SizedBox(width: SmartsellSpacingConstants.spacing16),
                          Expanded(
                            child: Text(
                              widget.heading.trim(),
                              style: context.theme.textTheme.heading2Light,
                              textAlign: TextAlign.start,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 2,
                            ),
                          ),
                          SizedBox(
                            width: SmartsellSpacingConstants.spacing12,
                          ),
                          if (widget.primaryButton != null &&
                              !shouldUseBottomShareActions &&
                              !context.isMobileOrTabletBrowser)
                            SharpsellButton(
                              label: (widget.primaryButton!.text) ?? '',
                              hierarchy: ButtonHierarchy.deprecatedFilled,
                              leftIcon: widget.primaryButton!.prefix == null ? null : Icon(widget.primaryButton!.prefix!),
                              rightIcon: widget.primaryButton!.suffix == null ? null : Icon(widget.primaryButton!.suffix!),
                              state: widget.primaryButton!.onTap == null ? ButtonState.disabled : ButtonState.default_,
                              onPressed: widget.primaryButton!.onTap,
                            ),
                          if (widget.primaryButton != null)
                            Container(
                              width: 12,
                            ),
                          if (widget.accentButton != null && !shouldUseBottomShareActions)
                            SharpsellButton(
                              label: (widget.accentButton!.text) ?? '',
                              hierarchy: ButtonHierarchy.filled,
                              leftIcon: widget.accentButton!.prefix == null ? null : Icon(widget.accentButton!.prefix!),
                              rightIcon: widget.accentButton!.suffix == null ? null : Icon(widget.accentButton!.suffix!),
                              onPressed: () {
                                if (widget.isCertificatePopup &&
                                    widget.onCertificateShare != null) {
                                  widget.onCertificateShare!(context);
                                } else {
                                  widget.accentButton!.onTap?.call();
                                }
                              },
                            ),
                        ],
                      ),
                      SizedBox(
                        height: SmartsellSpacingConstants.spacing16,
                      ),
                      if (widget.isVideoPopup)
                        Expanded(
                          child: OrientationBuilder(
                            builder: (context, orientation) {
                              if (widget.shouldAllowVideoRotation &&
                                  !context.isBrowser &&
                                  orientation != _lastOrientation) {
                                _lastOrientation = orientation;
                                WidgetsBinding.instance.addPostFrameCallback((_) {
                                  if (mounted && widget.shouldAllowVideoRotation) {
                                    _setAllowRotationOrientation();
                                  }
                                });
                              }
                              return SizedBox(
                                width: widget.maxWidth ?? MediaQuery.of(context).size.width * 0.9,
                                child: isS3PlayerRequired
                                    ? S3VideoPlayer(
                                        url: widget.videoUrl!,
                                        onVideoEnd: widget.onVideoEnd,
                                        verticalOrientation: widget.verticalOrientation,
                                        isAutoplayEnabled: !widget.isRoleplaySampleVideo,
                                        isFromRolePlay: widget.isRoleplaySampleVideo,
                                        shouldChangeOrientation:
                                            !widget.isInitialOrientationChangeNotRequired,
                                        disableVideoSeeking: widget.disableVideoSeeking,
                                        shouldAllowVideoRotation: widget.shouldAllowVideoRotation,
                                        isFromFullscreenPopup: true,
                                        extraBottomSpacingForMobileShare: widget.isShareable,
                                      )
                                    : YoutubeVideoPlayer(
                                        url: widget.videoUrl!,
                                        embedded: true,
                                        disableVideoSeeking: widget.disableVideoSeeking,
                                        isRoleplaySampleVideo: widget.isRoleplaySampleVideo,
                                        onVideoEnd: widget.onVideoEnd,
                                      ),
                              );
                            },
                          ),
                        ),
                      if (widget.isVideoPopup && (widget.videoDescription ?? "").isNotEmpty)
                        SizedBox(
                          height: SmartsellSpacingConstants.spacing24,
                        ),
                      if (widget.isVideoPopup && (widget.videoDescription ?? "").isNotEmpty)
                        Text(
                          widget.videoDescription ?? "",
                          style: context.theme.textTheme.paragraph3Light,
                        ),
                      if (widget.isPdfPopup)
                        Expanded(
                          child: FutureBuilder<Uint8List?>(
                            future: widget.pdfBytes != null
                                ? Future.value(widget.pdfBytes!)
                                : (context.isBrowser || widget.isForMultipager || widget.isUrl
                                    ? Utility().getPdfBytes(
                                        pdfUrl: widget.pdfUrl as String, pdfName: widget.pdfName!)
                                    : (widget.pdfUrl! as File).readAsBytes()),
                            builder: (_, AsyncSnapshot<Uint8List?> snapshot) {
                              if (snapshot.connectionState == ConnectionState.waiting) {
                                return _circularLoader();
                              } else {
                                if (snapshot.hasError || snapshot.data == null) {
                                  return _error();
                                } else {
                                  return _pdfView(snapshot.data!);
                                }
                              }
                            },
                          ),
                        ),
                      if (widget.isPresentation)
                        Expanded(child: widget.presentationWidget ?? Container()),
                      if (widget.isWidgetPopup) Expanded(child: widget.childWidget ?? Container()),
                      if (widget.isCertificatePopup && widget.certificateWidget != null)
                        Expanded(
                          child: widget.certificateWidget!,
                        ),
                      if (widget.isPosterPopup)
                        Expanded(
                          child: widget.isPosterZoomable
                              ? UniversalPlatform.isWeb
                                  ? ZoomViewer(
                                      scaleDuration: const Duration(milliseconds: 600),
                                      child: SizedBox.expand(child: _posterView(widget.posterFile)),
                                    )
                                  : InteractiveViewer(child: _posterView(widget.posterFile))
                              : _posterView(widget.posterFile),
                        ),
                      SizedBox(
                        height: SmartsellSpacingConstants.spacing8,
                      ),
                    ],
                  ),
                  if (shouldUseBottomShareActions)
                    Align(
                      alignment: Alignment.bottomRight,
                      child: _isCommwizShareEnabled
                          ? SharpsellButton(
                            label: SharpsellStringConstants.privateShareText,
                            hierarchy: ButtonHierarchy.filled,
                            leftIcon: Icon(Icons.share_outlined),
                            onPressed: () {
                                widget.onShareClick?.call(false);
                              },
                          )
                          : context.isBrowser ||
                                  widget.isInitialOrientationChangeNotRequired ||
                                  SharpsellPreference().isPrivateShareEnabled()
                              ? ShareFab(
                                  isCopyContent: context.isDesktopBrowser && widget.isVideoPopup,
                                  onClick: () {
                                    if (widget.onShareClick != null) {
                                      widget.onShareClick!(false)?.call();
                                    }
                                  },
                                )
                              : ExpandableShareFab(
                                  children: [
                                    ...expandableFab(),
                                  ],
                                ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<ExpandableShareFabChildInfo> expandableFab() {
    final widgets = [
      ExpandableShareFabChildInfo(
        onClick: () {
          if (widget.onShareClick != null) {
            widget.onShareClick!(false)?.call();
          }
        },
        imageUrl: context.theme.appIcons.iconShare.icon,
        text: _isCommwizShareEnabled
            ? SharpsellStringConstants.privateShareText
            : SharpsellStringConstants.getShareButtonText(),
        imageFilter: context.theme.black,
      ),
      ExpandableShareFabChildInfo(
        onClick: () async {
          if (widget.onShareClick != null) {
            widget.onShareClick!(true)?.call();
          }
        },
        imageUrl: 'assets/images/whatsapp_outlined.svg',
        text: SharpsellStringConstants.whatsappButtonText,
      ),
    ];
    return widgets;
  }

  Widget _posterView(dynamic posterFile) => widget.posterFile is File
      ? Image.file(widget.posterFile as File)
      : Image.network(widget.posterFile as String,
          fit: widget.boxFit != null ? widget.boxFit : null);

  Widget _pdfView(Uint8List uint8list) {
    final PdfController pdfController = PdfController(document: PdfDocument.openData(uint8list));
    pdfController.loadingState.addListener(() {
      if (pdfController.loadingState.value == PdfLoadingState.success) {
        if (pdfController.pagesCount == 1) {
          widget.onPdfComplete?.call();
        } else {
          pdfController.pageListenable.addListener(() {
            final currentPage = pdfController.page;
            final totalPages = pdfController.pagesCount;

            if (currentPage == totalPages) {
              widget.onPdfComplete?.call();
            }
          });
        }
      }
    });

    return Row(
      children: [
        Expanded(
          child: Stack(
            children: [
              LayoutBuilder(
                builder: (context, constraint) {
                  return SizedBox(
                    height: constraint.maxHeight,
                    width: constraint.maxWidth,
                    child: PdfView(
                      controller: pdfController,
                      // backgroundDecoration: BoxDecoration(color: context.theme.black),
                      key: PageStorageKey('pdf_scroll_view_${widget.pdfName}'),
                      scrollDirection: Axis.vertical,
                      builders: PdfViewBuilders<DefaultBuilderOptions>(
                        options: const DefaultBuilderOptions(),
                        documentLoaderBuilder: (_) => Center(child: _circularLoader()),
                        pageLoaderBuilder: (_) => Center(child: _circularLoader()),
                        errorBuilder: (_, error) => Center(child: Text(error.toString())),
                      ),
                    ),
                  );
                },
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: PdfPageNumber(
                  controller: pdfController,
                  builder: (_, loadingState, page, pagesCount) => Container(
                    padding: EdgeInsets.symmetric(
                      vertical: SmartsellSpacingConstants().m,
                      horizontal: SmartsellSpacingConstants().l1,
                    ),
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      decoration: BoxDecoration(
                        color: context.theme.black.withOpacity(0.3),
                        borderRadius: const BorderRadius.all(Radius.circular(8.0)),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: SmartsellSpacingConstants.spacing16,
                        vertical: SmartsellSpacingConstants.spacing8,
                      ),
                      // margin: EdgeInsets.only(top: SmartsellSpacingConstants().s, right: SmartsellSpacingConstants().s),
                      child: Text(
                        '$page of ${pagesCount ?? 0}',
                        style: context.theme.textTheme.paragraph1Light,
                      ),
                    ),
                  ),
                ),
              ),
              if (context.getBreakPoint != BreakPoint.mobile)
                Align(
                  alignment: Alignment.bottomRight,
                  child: Padding(
                    padding: EdgeInsets.only(
                        right: SmartsellSpacingConstants().l2,
                        bottom: SmartsellSpacingConstants().l2),
                    child: Column(
                      children: [
                        const Expanded(
                          child: SizedBox(),
                        ),
                        SharpsellIconButton(
                          icon: Icons.keyboard_arrow_up,
                          isIconWhite: true,
                          isBackgroundCircled: true,
                          onButtonPressed: () {
                            pdfController.previousPage(
                              curve: Curves.ease,
                              duration: const Duration(milliseconds: 500),
                            );
                          },
                        ),
                        SizedBox(height: SmartsellSpacingConstants.spacing8),
                        SharpsellIconButton(
                          icon: Icons.keyboard_arrow_down,
                          isIconWhite: true,
                          isBackgroundCircled: true,
                          onButtonPressed: () {
                            pdfController.nextPage(
                              curve: Curves.ease,
                              duration: const Duration(milliseconds: 500),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _circularLoader() {
    return Center(
      child: SizedBox(
        height: 24,
        width: 24,
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(context.theme.brandPrimaryLight),
        ),
      ),
    );
  }

  Widget _error() {
    Log.e("Sharpsell - Unable to load pdf - ${widget.pdfName} and ${widget.pdfUrl}");
    return ColoredBox(
      color: context.theme.unNamedColor4Deprecated,
      child: Center(
        child: SvgPicture.asset(
          "assets/images/ic_pdf_big.svg",
          package: 'sharpsell',
        ),
      ),
    );
  }
}
