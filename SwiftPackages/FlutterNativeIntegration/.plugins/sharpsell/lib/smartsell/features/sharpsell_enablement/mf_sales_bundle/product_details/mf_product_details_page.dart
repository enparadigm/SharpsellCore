import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/constants/icons.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/common_widgets/empty_state_widget.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/navigation/plugin_bootstrap.dart';
import 'package:sharpsell/smartsell/app/plugin/plugin_type.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_app_texts.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/calculators/sip_calculator/screens/sip_calculator_page.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/calculators/sip_calculator/view_models/sip_calculator_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/calculators/swp_calculator/screens/swp_calculator_page.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/calculators/swp_calculator/view_models/swp_calculator_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/components/highlight_component.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/funds/compare/screens/compare_fund_widget.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/funds/performance/screens/performace_widget.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/product_details/mf_faq/mf_product_faq_view.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/product_details/mf_faq/mf_product_faq_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/product_details/mf_product_details_view_model.dart';
import 'package:sharpsell/smartsell/models/network/fund_response.dart';
import 'package:sharpsell/standard_components/breadcrums.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/section_header.dart';
import 'package:sharpsell/standard_components/standard_layout.dart';
import 'package:sharpsell/standard_components/standard_mobile_app_bar.dart';
import 'package:sharpsell/string_constants.dart';

class MfProductDetailsPage extends StatefulWidget {
  const MfProductDetailsPage({Key? key}) : super(key: key);

  @override
  State<MfProductDetailsPage> createState() => _MfProductDetailsPageState();
}

class _MfProductDetailsPageState extends State<MfProductDetailsPage> {
  late MfProductDetailViewModel viewModel;
  bool isPluginSyncDone = false;

  bool get _isCommwizShareEnabled => CommwizShareConfigHelper.isShareEnabled;

  @override
  void initState() {
    super.initState();
    viewModel = context.read<MfProductDetailViewModel>();
  }

  @override
  Widget build(BuildContext context) {
    Widget pluginBody({required WidgetBuilder bodyBuilder}) {
      if (isPluginSyncDone) {
        return bodyBuilder(context);
      }
      return PluginBootstrapBody(
        parentContext: context,
        pluginType: PluginType.enablement,
        onSyncEnded: (_) {
          if (!mounted) return;
          setState(() => isPluginSyncDone = true);
          viewModel.loadData(context);
        },
        bodyBuilder: bodyBuilder,
      );
    }

    if (context.getBreakPoint == BreakPoint.mobile) {
      return WillPopScope(
        onWillPop: () async {
          RouterCommands.pop(context);
          return true;
        },
        child: ValueListenableBuilder<int?>(
          valueListenable: viewModel.selectedSection,
          builder: (_, selectedSection, __) {
            return Scaffold(
              resizeToAvoidBottomInset: true,
              backgroundColor: context.theme.white,
              appBar: StandardMobileAppBar(
                title: viewModel.fundName,
                description: viewModel.fund?.fundCategory,
                chipBarSettings: ChipBarSettings(
                  listItems: viewModel.sections.map((e) => e.name).toList(),
                  selected:
                      selectedSection != null ? viewModel.sections[selectedSection].name : null,
                  sectionClicked: (index) {
                    viewModel.sendSbPageClickEvent(
                      context: context,
                      pageName: viewModel.sections[viewModel.selectedSection.value!].name,
                      mfProductSectionType:
                          viewModel.sections[viewModel.selectedSection.value!].type,
                    );
                    viewModel.selectSection(index);
                    AppRouter().router.replaceNamed(
                      AppRouter.mfProductDetails,
                      pathParameters: {
                        AppRouter.bundleCategoryId: "-1",
                        AppRouter.argFundId: viewModel.fundId,
                        AppRouter.argFundName: viewModel.fundName,
                        AppRouter.argSectionIndex: index.toString(),
                      },
                    );
                  },
                ),
              ),
              body: pluginBody(
                bodyBuilder: (_) => getMainContent(),
              ),
            );
          },
        ),
      );
    } else {
      return Scaffold(
        body: SafeArea(
          child: ValueListenableBuilder<int?>(
            valueListenable: viewModel.selectedSection,
            builder: (_, selectedSection, __) {
              bool isSectionShareable = false;
              if (selectedSection != null &&
                  viewModel.sections[selectedSection].type == MfProductSectionType.highlights) {
                final Highlight highlightData =
                    viewModel.sections[selectedSection].data as Highlight;
                isSectionShareable = highlightData.highlightMessageShareEnabledFlag;
              }
              return StandardLayout(
                breadcrumbs: [
                  Breadcrum(
                    title: 'Home',
                    function: () => RouterCommands.goToHome(context),
                  ),
                  Breadcrum(
                    title: context.watch<SmartsellAppTexts>().featureHomePrimary,
                    function: () => RouterCommands.pop(context),
                  ),
                  Breadcrum(
                    title: viewModel.fundName,
                    function: () => null,
                  ),
                ],
                currentRoute: AppRouter.mfSalesBundle,
                isSectionHeaderAdded: viewModel.sections.isNotEmpty,
                settings: PageHeaderSettings(
                  isBackVisible: true,
                  title: viewModel.fundName,
                  filledButton: selectedSection != null
                      ? getAccentButton(
                          context: context,
                          sectionType: viewModel.sections[selectedSection].type,
                          selectedSection: selectedSection,
                        )
                      : null,
                  // CommWiz uses a single share entry point; hide WhatsApp.
                  deprecatedFilledButton: !_isCommwizShareEnabled && !context.isBrowser && isSectionShareable
                      ? SharpsellButtonSettings(
                          text: SharpsellStringConstants.whatsappButtonText,
                          prefix: AppIcons.whatsApp,
                          onTap: () {
                            viewModel.shareClick!.call(true);
                          },
                        )
                      : null,
                ),
                sectionHeader: selectedSection != null
                    ? SectionHeader(
                        settings: SectionHeaderSettings(
                          listItems: viewModel.sections.map((e) => e.name).toList(),
                          selected: viewModel.sections[selectedSection].name,
                          sectionClicked: (index) {
                            //Show Selected Section
                            viewModel.selectSection(index);

                            viewModel.sendSbPageClickEvent(
                              context: context,
                              pageName: viewModel.sections[selectedSection].name,
                              mfProductSectionType: viewModel.sections[selectedSection].type,
                            );
                            AppRouter().router.replaceNamed(
                              AppRouter.mfProductDetails,
                              pathParameters: {
                                AppRouter.bundleCategoryId: "-1",
                                AppRouter.argFundId: viewModel.fundId,
                                AppRouter.argFundName: viewModel.fundName,
                                AppRouter.argSectionIndex: index.toString(),
                              },
                            );
                            // viewModel.selectSection(index);
                          },
                        ),
                      )
                    : null,
                child: pluginBody(
                  bodyBuilder: (_) => _getProductSectionDetail(),
                ),
              );
            },
          ),
        ),
      );
    }
  }

  SharpsellButtonSettings? getAccentButton(
      {required BuildContext context,
      required MfProductSectionType sectionType,
      required int selectedSection}) {
    switch (sectionType) {
      case MfProductSectionType.highlights:
        final Highlight highlightData = viewModel.sections[selectedSection].data as Highlight;
        final bool isSectionShareable = highlightData.highlightMessageShareEnabledFlag;
        if (isSectionShareable) {
          return SharpsellButtonSettings(
            text: _isCommwizShareEnabled
                ? SharpsellStringConstants.privateShareText
                : (context.isDesktopBrowser
                    ? Sharpsell().getTrackContentEnabled()
                        ? SharpsellStringConstants.copyUrlButtonText
                        : SharpsellStringConstants.downloadButtonText
                    : SharpsellStringConstants.getShareButtonText()),
            prefix: _isCommwizShareEnabled
                ? Icons.share_outlined
                : (context.isDesktopBrowser
                    ? Sharpsell().getTrackContentEnabled()
                        ? Icons.content_copy_outlined
                        : Icons.download_outlined
                    : Icons.share_outlined),
            onTap: () {
              viewModel.shareClick!.call(false);
            },
          );
        } else {
          return null;
        }
      case MfProductSectionType.faq:
        return null;
      case MfProductSectionType.compareFunds:
        return SharpsellButtonSettings(
          text: "Compare",
          prefix: Icons.compare_arrows_outlined,
          onTap: () {
            viewModel.compareFundClick!.call();
          },
        );
      case MfProductSectionType.performance:
        return SharpsellButtonSettings(
          text: "Create Performance",
          prefix: Icons.speed,
          onTap: () {
            viewModel.createPerformanceClick!.call();
          },
        );
      case MfProductSectionType.sipCalculator:
        final bool isEnabled = viewModel.fund!.lastNavDate!.trim().isNotEmpty;
        return SharpsellButtonSettings(
          text: "Calculate",
          prefix: Icons.calculate_outlined,
          onTap: isEnabled
              ? () {
                  viewModel.calculateSipClick!.call();
                }
              : null,
        );
      case MfProductSectionType.swpCalculator:
        final bool isEnabled = viewModel.fund!.lastNavDate!.trim().isNotEmpty;
        return SharpsellButtonSettings(
          text: "Calculate",
          prefix: Icons.calculate_outlined,
          onTap: isEnabled
              ? () {
                  viewModel.calculateSwpClick!.call();
                }
              : null,
        );
    }
  }

  Widget _productDetails(BuildContext context) {
    return _getProductSectionDetail();
  }

  ValueListenableBuilder _getProductSectionDetail() {
    return ValueListenableBuilder<MfProductDetailState>(
      valueListenable: viewModel.state,
      builder: (_, state, __) {
        switch (state) {
          case MfProductDetailState.init:
            return const Center(
              child: CircularLoader(),
            );
          case MfProductDetailState.empty:
            return emptyStateView();
          case MfProductDetailState.showSections:
            return ValueListenableBuilder<int?>(
              valueListenable: viewModel.selectedSection,
              builder: (_, selectedSection, __) {
                if (selectedSection != null) {
                  if ((viewModel.sections[selectedSection].type ==
                              MfProductSectionType.sipCalculator ||
                          viewModel.sections[selectedSection].type ==
                              MfProductSectionType.swpCalculator) &&
                      viewModel.fund!.lastNavDate!.trim().isEmpty) {
                    return emptyStateView(
                      heading: "Data Unavailable",
                      subHeading: "This data is currently unavailable, please check again later",
                    );
                  }
                  return _SelectedSection(
                    selectedSection: viewModel.sections[selectedSection],
                    fund: viewModel.fund!,
                    sectionIndex: selectedSection,
                    analytics: viewModel.analytics,
                    analyticsIsDefaultPage: viewModel.analyticsIsDefaultPage(),
                    viewModel: viewModel,
                  );
                } else {
                  return SizedBox();
                }
              },
            );
        }
      },
    );
  }

  Widget emptyStateView({String? heading, String? subHeading}) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          child: Container(
            constraints: BoxConstraints(
              minHeight: constraints.maxHeight,
            ),
            alignment: Alignment.center,
            child: EmptyStateWidget(
              errorImage: 'assets/images/mf_no_content.svg',
              errorHeading: heading ?? 'No product details found!!',
              errorSubHeading: subHeading ?? 'We will notify you when they are available!',
            ),
          ),
        );
      },
    );
  }

  ValueListenableBuilder<MfProductCategoryState> getMainContent() {
    return ValueListenableBuilder<MfProductCategoryState>(
      valueListenable: viewModel.productCategoryState,
      builder: (_, state, __) {
        if (state == MfProductCategoryState.showData) {
          return _productDetails(context);
        } else if (state == MfProductCategoryState.init) {
          return const Center(
            child: CircularLoader(),
          );
        } else {
          return Scaffold(body: Center(child: emptyStateView()));
        }
      },
    );
  }
}

class _SelectedSection extends StatelessWidget {
  final ProductItem selectedSection;
  final Fund fund;
  final int sectionIndex;
  final Analytics analytics;
  final int analyticsIsDefaultPage;
  final MfProductDetailViewModel viewModel;

  const _SelectedSection({
    required this.selectedSection, required this.fund, required this.sectionIndex, required this.analytics, required this.analyticsIsDefaultPage, required this.viewModel, Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    switch (selectedSection.type) {
      case MfProductSectionType.highlights:
        return HighlightComponent(data: selectedSection.data as Highlight, viewModel: viewModel);
      case MfProductSectionType.faq:
        final FAQPage faqPage = selectedSection.data as FAQPage;
        return LayoutBuilder(
          builder: (context, constraint) {
            return SizedBox(
              height: constraint.maxHeight,
              width: constraint.maxWidth,
              child: Provider<MfProductFaqViewModel>(
                key: ValueKey<int>(
                  sectionIndex,
                ),
                create: (_) => MfProductFaqViewModel(
                  originalFaqs: faqPage.faqs,
                  analytics: analytics,
                  productName: fund.fundName,
                  productCategory: fund.fundCategory,
                  productSubCategory: fund.subCategory,
                  pageName: faqPage.faqPageName,
                  analyticsIsDefaultPage: analyticsIsDefaultPage,
                ),
                child: const MfProductFaqView(),
              ),
            );
          },
        );
      case MfProductSectionType.compareFunds:
        return CompareFundsWidget(model: viewModel);
      case MfProductSectionType.performance:
        return MFSalesBundlePerformanceWidget(model: viewModel);
      case MfProductSectionType.sipCalculator:
        return Provider<SipCalculatorViewModel>(
          key: ValueKey<int>(
            sectionIndex,
          ),
          create: (_) => SipCalculatorViewModel(
            fund: fund,
            analytics: analytics,
            analyticsIsDefaultPage: analyticsIsDefaultPage,
          ),
          child: const SipCalculator(),
        );
      case MfProductSectionType.swpCalculator:
        return Provider<SwpCalculatorViewModel>(
          key: ValueKey<int>(
            sectionIndex,
          ),
          create: (_) => SwpCalculatorViewModel(
            fund: fund,
            analytics: analytics,
            analyticsIsDefaultPage: analyticsIsDefaultPage,
          ),
          child: const SwpCalculator(),
        );
    }
  }
}
