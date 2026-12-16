import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pdfx/pdfx.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/constants/icons.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/common_widgets/expandable_share_fab/expandable_share_fab.dart';
import 'package:sharpsell/smartsell/app/common_widgets/expandable_share_fab/expandable_share_fab_child_info.dart';
import 'package:sharpsell/smartsell/app/common_widgets/share_fab.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/product_presentation/output/output_view_model.dart';
import 'package:sharpsell/standard_components/fullscreen_popup.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/sharpsell_icon_button.dart';
import 'package:sharpsell/string_constants.dart';

class OutputPage extends StatefulWidget {
  const OutputPage({Key? key}) : super(key: key);

  @override
  State<OutputPage> createState() => _OutputPageState();
}

class _OutputPageState extends State<OutputPage> {
  late OutputViewModel viewModel;
  bool get _isCommwizShareEnabled => CommwizShareConfigHelper.isShareEnabled;

  @override
  void initState() {
    super.initState();
    viewModel = context.read<OutputViewModel>();
  }

  @override
  Widget build(BuildContext context) {
    String displayName;
    if (viewModel.presentationOutput.presentation.displayName != null &&
        viewModel.presentationOutput.presentation.displayName!.isNotEmpty) {
      displayName = viewModel.presentationOutput.presentation.displayName!;
    } else {
      displayName = viewModel.presentationOutput.presentation.name;
    }
    if (context.getBreakPoint != BreakPoint.mobile) {
      return FullScreenPopup(
        heading: displayName,
        isPresentation: true,
        presentationWidget: LayoutBuilder(
          builder: (context, constraints) {
            viewModel.calculateCardConstraints(
              context: context,
              maxHeight: constraints.maxHeight,
              maxWidth: constraints.maxHeight * (3 / 4),
            );
            return ValueListenableBuilder<OutputState>(
              valueListenable: viewModel.state,
              builder: (_, state, __) {
                switch (state) {
                  case OutputState.processing:
                    return const Center(
                      child: CircularLoader(),
                    );
                  case OutputState.showUi:
                    return Stack(
                      children: [
                        _pdfView(
                          pdfName: "Presentation",
                          uint8list: viewModel.pdfData!,
                          onPdfComplete: () {},
                        )
                      ],
                    );
                }
              },
            );
          },
        ),
        accentButton: SharpsellButtonSettings(
          text: _shareButtonText(context),
          prefix: _shareButtonPrefix(context),
          onTap: () {
            viewModel.createPdf(context: context);
          },
        ),
        // CommWiz uses a single share entry point; hide WhatsApp.
        primaryButton: !_isCommwizShareEnabled &&
                viewModel.presentationOutput.shouldShowWhatsappShare &&
                !SharpsellPreference().isPrivateShareEnabled()
            ? SharpsellButtonSettings(
                text: context.isBrowser ? "View in Browser" : "Unsaved Contact",
                prefix: context.isBrowser ? Icons.tab_outlined : AppIcons.whatsApp,
                onTap: () {
                  viewModel.createPdf(context: context, shareToWhatsapp: true);
                },
              )
            : null,
      );
    } else {
      return Scaffold(
        backgroundColor: context.theme.black.withOpacity(0.9),
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: context.theme.black.withOpacity(0.9),
          systemOverlayStyle: const SystemUiOverlayStyle(statusBarBrightness: Brightness.light),
          title: Text(
            displayName,
            style: context.theme.textTheme.heading2Light,
          ),
          centerTitle: false,
          actions: [
            // ignore: prefer_if_elements_to_conditional_expressions
            IconButton(
              padding: EdgeInsets.only(
                left: SmartsellSpacingConstants().s,
                right: SmartsellSpacingConstants().l1,
                top: SmartsellSpacingConstants().s,
                bottom: SmartsellSpacingConstants().s,
              ),
              onPressed: () {
                RouterCommands.pop(context);
              },
              icon: Icon(
                Icons.close,
                color: context.theme.white,
                size: 34,
              ),
            ),
          ],
        ),
        body: OrientationBuilder(
          builder: (context, _) {
            return LayoutBuilder(
              builder: (context, constraints) {
                viewModel.calculateCardConstraints(
                  context: context,
                  maxHeight: constraints.maxHeight,
                  maxWidth: constraints.maxWidth > 488 ? 488 : constraints.maxWidth,
                );
                return ValueListenableBuilder<OutputState>(
                  valueListenable: viewModel.state,
                  builder: (_, state, __) {
                    switch (state) {
                      case OutputState.processing:
                        return const Center(
                          child: CircularLoader(),
                        );
                      case OutputState.showUi:
                        return _pdfView(
                          pdfName: "Presentation",
                          uint8list: viewModel.pdfData!,
                          onPdfComplete: () {},
                        );
                    }
                  },
                );
              },
            );
          },
        ),
        floatingActionButton: !_isCommwizShareEnabled &&
                !SharpsellPreference().isPrivateShareEnabled() &&
                viewModel.presentationOutput.shouldShowWhatsappShare &&
                !context.isBrowser
            ? ExpandableShareFab(
                children: [
                  ExpandableShareFabChildInfo(
                    onClick: () {
                      viewModel.createPdf(context: context);
                    },
                    imageUrl: context.theme.appIcons.iconShare.icon,
                    text: "Share via",
                    imageFilter: context.theme.black,
                  ),
                  ExpandableShareFabChildInfo(
                    onClick: () {
                      viewModel.createPdf(context: context, shareToWhatsapp: true);
                    },
                    imageUrl: 'assets/images/whatsapp_outlined.svg',
                    text: "Unsaved Contact",
                  ),
                ],
              )
            : ShareFab(
                onClick: () {
                  viewModel.createPdf(context: context);
                },
              ),
      );
    }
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

  Widget _pdfView(
      {required Uint8List uint8list, required String pdfName, VoidCallback? onPdfComplete}) {
    final PdfController pdfController = PdfController(document: PdfDocument.openData(uint8list));
    pdfController.loadingState.addListener(() {
      if (pdfController.loadingState.value == PdfLoadingState.success) {
        if (pdfController.pagesCount == 1) {
          onPdfComplete?.call();
        } else {
          pdfController.pageListenable.addListener(() {
            final currentPage = pdfController.page;
            final totalPages = pdfController.pagesCount;

            if (currentPage == totalPages) {
              onPdfComplete?.call();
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
                      key: PageStorageKey('pdf_scroll_view_${pdfName}'),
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
}
