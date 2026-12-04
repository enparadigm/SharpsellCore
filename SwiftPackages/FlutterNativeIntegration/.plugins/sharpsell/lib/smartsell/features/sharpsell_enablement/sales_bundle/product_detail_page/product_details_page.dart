import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/constants/icons.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/sharpsell.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/common_widgets/empty_state_widget.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/navigation/plugin_bootstrap.dart';
import 'package:sharpsell/smartsell/app/plugin/plugin_type.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_app_texts.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/context_extensions.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/faq/product_faq_view.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/faq/product_faq_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/others/product_others.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/performance/input_page/product_performance.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/performance/input_page/product_performance_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/product_details_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/product_sales_pitch.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/product_sales_pitch_view_model.dart';
import 'package:sharpsell/standard_components/breadcrums.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/section_header.dart';
import 'package:sharpsell/standard_components/standard_layout.dart';
import 'package:sharpsell/standard_components/standard_mobile_app_bar.dart';
import 'package:sharpsell/string_constants.dart';

class ProductDetailsPage extends StatefulWidget {
  const ProductDetailsPage({Key? key}) : super(key: key);

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  late ProductDetailViewModel viewModel;
  bool isPluginSyncDone = false;

  bool get _isCommwizShareEnabled => CommwizShareConfigHelper.isShareEnabled;

  @override
  void initState() {
    super.initState();
    viewModel = context.read<ProductDetailViewModel>();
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
          viewModel.loadData();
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
        child: ValueListenableBuilder<ProductCategoryState>(
          valueListenable: viewModel.productCategoryState,
          builder: (_, state, __) {
            return ValueListenableBuilder<ProductSectionWithInfo?>(
              valueListenable: viewModel.selectedSection,
              builder: (_, selectedSection, __) {
                return Scaffold(
                  resizeToAvoidBottomInset: false,
                  backgroundColor: context.theme.white,
                  appBar: StandardMobileAppBar(
                    title: viewModel.product != null ? viewModel.product!.name : '',
                    description: viewModel.category?.name,
                    chipBarSettings: ChipBarSettings(
                      listItems: viewModel.sections.map((e) => e.section.name).toList(),
                      selected: selectedSection?.section.name,
                      sectionClicked: (index) async {
                        //Show Selected Section
                        viewModel.selectSection(viewModel.sections[index]);

                        //Send Analytics on category change
                        viewModel.sendSalesBundleViewProductPageEvent(
                          sectionIndex: index,
                          productName: viewModel.product!.name,
                          productCategory: viewModel.product!.categoryId.toString(),
                        );

                        AppRouter().router.replaceNamed(
                          AppRouter.productDetails,
                          pathParameters: {
                            AppRouter.bundleCategoryId: viewModel.categoryId,
                            AppRouter.argProductId: viewModel.productId,
                            AppRouter.argCategoryId: viewModel.categoryId,
                            AppRouter.argSectionId: viewModel.sections[index].section.id.toString(),
                          },
                        );
                      },
                    ),
                  ),
                  body: pluginBody(
                    bodyBuilder: (_) => Builder(
                      builder: (context) {
                        if (state == ProductCategoryState.showData) {
                          return _productDetails(context);
                        } else if (state == ProductCategoryState.init) {
                          return const SizedBox();
                        } else {
                          return const Scaffold(body: Center(child: Text("Invalid Path")));
                        }
                      },
                    ),
                  ),
                );
              },
            );
          },
        ),
      );
    } else {
      return Scaffold(
        body: SafeArea(
          child: ValueListenableBuilder<ProductCategoryState>(
            valueListenable: viewModel.productCategoryState,
            builder: (_, state, __) {
              if (state == ProductCategoryState.showData) {
                return ValueListenableBuilder<ProductSectionWithInfo?>(
                  valueListenable: viewModel.selectedSection,
                  builder: (_, selectedSection, __) {
                    bool isSectionShareable = false;
                    bool isVideoType = false;
                    bool isComparisonNeeded = false;
                    if (selectedSection != null) {
                      if (selectedSection.type == SectionType.salesPitch) {
                        final ProductBulletCollateral salesPitch =
                            selectedSection.info as ProductBulletCollateral;
                        switch (salesPitch.uiType) {
                          case UiTypeKey.empty:
                            isSectionShareable = false;
                            break;
                          case UiTypeKey.brochure:
                            if (salesPitch.brochure.isSharable) {
                              isSectionShareable = true;
                            }
                            break;
                          case UiTypeKey.pager:
                          case UiTypeKey.pagerBrochure:
                            if (salesPitch.onePager.isSharable) {
                              isSectionShareable = true;
                            }
                            break;
                          case UiTypeKey.video:
                          case UiTypeKey.videoBrochure:
                          case UiTypeKey.videoPager:
                          case UiTypeKey.videoPagerBrochure:
                            isVideoType = true;
                            if (salesPitch.video.isSharable) {
                              isSectionShareable = true;
                            }
                            break;
                          case UiTypeKey.bullet:
                          case UiTypeKey.bulletBrochure:
                          case UiTypeKey.bulletPager:
                          case UiTypeKey.bulletPagerBrochure:
                          case UiTypeKey.bulletVideo:
                          case UiTypeKey.bulletVideoBrochure:
                          case UiTypeKey.bulletVideoPager:
                          case UiTypeKey.showAll:
                            if (salesPitch.bulletList.isSharable) {
                              isSectionShareable = true;
                            }
                            break;
                        }
                      } else if (selectedSection.type == SectionType.performance) {
                        isComparisonNeeded = true;
                      } else if (selectedSection.type == SectionType.others) {
                        if ((selectedSection.info as List<ProductBulletMultiple>)[0].isSharable) {
                          isSectionShareable = true;
                        }
                      }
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
                          title: viewModel.product!.name,
                          function: () => null,
                        ),
                      ],
                      currentRoute: AppRouter.productBundle,
                      isSectionHeaderAdded:
                          viewModel.sections.map((e) => e.section.name).toList().isNotEmpty,
                      settings: PageHeaderSettings(
                        isBackVisible: true,
                        title: viewModel.product!.name,
                        desc: viewModel.category!.name,
                        filledButton: isSectionShareable || isComparisonNeeded
                            ? SharpsellButtonSettings(
                                text: isSectionShareable
                                    ? _isCommwizShareEnabled ||
                                            SharpsellPreference().isPrivateShareEnabled()
                                        ? SharpsellStringConstants.privateShareText
                                        : (context.isDesktopBrowser
                                            ? isVideoType || Sharpsell().getTrackContentEnabled()
                                                ? SharpsellStringConstants.copyUrlButtonText
                                                : SharpsellStringConstants.downloadButtonText
                                            : SharpsellStringConstants.getShareButtonText())
                                    : "Compare",
                                prefix: isSectionShareable
                                    ? _isCommwizShareEnabled ||
                                            SharpsellPreference().isPrivateShareEnabled()
                                        ? Icons.share_outlined
                                        : (context.isDesktopBrowser
                                            ? isVideoType || Sharpsell().getTrackContentEnabled()
                                                ? Icons.content_copy_outlined
                                                : Icons.download_outlined
                                            : Icons.share_outlined)
                                    : Icons.compare_arrows_outlined,
                                onTap: () {
                                  if (isSectionShareable) {
                                    viewModel.shareClick!.call(false);
                                  } else {
                                    viewModel.compareClick!.call();
                                  }
                                },
                              )
                            : null,
                        // CommWiz uses a single share entry point; hide WhatsApp.
                        deprecatedFilledButton: !_isCommwizShareEnabled &&
                                !context.isBrowser &&
                                isSectionShareable &&
                                !SharpsellPreference().isPrivateShareEnabled()
                            ? SharpsellButtonSettings(
                                text: SharpsellStringConstants.whatsappButtonText,
                                prefix: AppIcons.whatsApp,
                                onTap: () {
                                  viewModel.shareClick!.call(true);
                                },
                              )
                            : null,
                      ),
                      sectionHeader: SectionHeader(
                        settings: SectionHeaderSettings(
                          listItems: viewModel.sections.map((e) => e.section.name).toList(),
                          selected: selectedSection?.section.name,
                          sectionClicked: (index) {
                            //Show Selected Section
                            viewModel.selectSection(viewModel.sections[index]);

                            //Send Analytics on category change
                            viewModel.sendSalesBundleViewProductPageEvent(
                              sectionIndex: index,
                              productName: viewModel.product!.name,
                              productCategory: viewModel.product!.categoryId.toString(),
                            );
                            AppRouter().router.replaceNamed(
                              AppRouter.productDetails,
                              pathParameters: {
                                AppRouter.bundleCategoryId: viewModel.categoryId,
                                AppRouter.argProductId: viewModel.productId,
                                AppRouter.argCategoryId: viewModel.categoryId,
                                AppRouter.argSectionId:
                                    viewModel.sections[index].section.id.toString(),
                              },
                            );
                          },
                        ),
                      ),
                      child: pluginBody(
                        bodyBuilder: (_) => _getProductSectionDetail(),
                      ),
                    );
                  },
                );
              } else if (state == ProductCategoryState.init) {
                return pluginBody(
                  bodyBuilder: (context) {
                    return const SizedBox();
                  },
                );
              } else {
                return const Center(
                  child: Text("Invalid Path"),
                );
              }
            },
          ),
        ),
      );
    }
  }

  Widget _productDetails(BuildContext context) {
    return _getProductSectionDetail();
  }

  ValueListenableBuilder _getProductSectionDetail() {
    return ValueListenableBuilder<ProductDetailState>(
      valueListenable: viewModel.state,
      builder: (_, state, __) {
        switch (state) {
          case ProductDetailState.init:
            return const SizedBox();
          case ProductDetailState.empty:
            return emptyStateView();
          case ProductDetailState.showSections:
            return ValueListenableBuilder<ProductSectionWithInfo?>(
              valueListenable: viewModel.selectedSection,
              builder: (_, selectedSection, __) {
                if (selectedSection != null) {
                  return _SelectedSection(
                    selectedSection: selectedSection,
                    product: viewModel.product!,
                    analytics: viewModel.analytics,
                    analyticsIsDefaultPage: viewModel.analyticsIsDefaultPage(),
                  );
                } else {
                  return const SizedBox();
                }
              },
            );
        }
      },
    );
  }

  Widget emptyStateView() {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          child: Container(
            constraints: BoxConstraints(
              minHeight: constraints.maxHeight,
            ),
            alignment: Alignment.center,
            child: const EmptyStateWidget(
              errorImage: 'assets/images/no_content.svg',
              errorHeading: 'No product details found!!',
              errorSubHeading: 'We will notify you when they are available!',
            ),
          ),
        );
      },
    );
  }

  ValueListenableBuilder<ProductCategoryState> getMainContent() {
    return ValueListenableBuilder<ProductCategoryState>(
      valueListenable: viewModel.productCategoryState,
      builder: (_, state, __) {
        if (state == ProductCategoryState.showData) {
          return _productDetails(context);
        } else if (state == ProductCategoryState.init) {
          return const SizedBox();
        } else {
          return const Scaffold(body: Center(child: Text("Invalid Path")));
        }
      },
    );
  }
}

class _SelectedSection extends StatelessWidget {
  final ProductSectionWithInfo selectedSection;
  final Product product;
  final Analytics analytics;
  final int analyticsIsDefaultPage;

  const _SelectedSection({
    required this.selectedSection, required this.product, required this.analytics, required this.analyticsIsDefaultPage, Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    switch (selectedSection.type) {
      case SectionType.salesPitch:
        return Provider<ProductSalesPitchViewModel>(
          key: ValueKey<int>(selectedSection.section.id),
          create: (_) => ProductSalesPitchViewModel(
            analytics: analytics,
            productName: product.name,
            pageName: selectedSection.section.name,
            productCategory: product.categoryId.toString(),
            analyticsIsDefaultPage: analyticsIsDefaultPage,
          ),
          child: ProductSalesPitch(
            salesPitch: selectedSection.info as ProductBulletCollateral,
          ),
        );
      case SectionType.performance:
        return Provider<ProductPerformanceViewModel>(
          key: ValueKey<int>(selectedSection.section.id),
          create: (_) => ProductPerformanceViewModel(
            originalList: selectedSection.info as List<ProductBenefitInputData>,
            db: context.db,
            productSection: selectedSection.section,
            product: product,
            analytics: analytics,
            analyticsIsDefaultPage: analyticsIsDefaultPage,
          ),
          child: const ProductPerformance(),
        );
      case SectionType.others:
        return ProductOthers(
          productName: product.name,
          others: selectedSection.info as List<ProductBulletMultiple>,
          pageName: selectedSection.section.name,
          analytics: analytics,
          productCategory: product.categoryId.toString(),
          analyticsIsDefaultPage: analyticsIsDefaultPage,
        );
      case SectionType.faqs:
        return Provider<ProductFaqViewModel>(
          key: ValueKey<int>(selectedSection.section.id),
          create: (_) => ProductFaqViewModel(
            originalFaqs: selectedSection.info as List<ProductFAQ>,
            analytics: analytics,
            productName: product.name,
            productCategory: product.categoryId.toString(),
            pageName: selectedSection.section.name,
            analyticsIsDefaultPage: analyticsIsDefaultPage,
          ),
          child: const ProductFaqView(),
        );
    }
  }
}
