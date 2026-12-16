import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/common_widgets/empty_state_widget.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/navigation/plugin_bootstrap.dart';
import 'package:sharpsell/smartsell/app/plugin/plugin_type.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/components/mf_category_product_list.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/mf_sales_bundle/models/mf_products_view_model.dart';
import 'package:sharpsell/smartsell/features/sync/screens/base_sync_screen.dart'
    show PluginSyncOutcome;
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/standard_components/breadcrums.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/section_header.dart';
import 'package:sharpsell/standard_components/standard_layout.dart';
import 'package:sharpsell/standard_components/standard_mobile_app_bar.dart';

class MfProductsPage extends StatefulWidget {
  final String categoryId;

  const MfProductsPage(this.categoryId, {Key? key}) : super(key: key);

  @override
  _MfProductsPageState createState() => _MfProductsPageState();
}

class _MfProductsPageState extends State<MfProductsPage>
    with TickerProviderStateMixin {
  late MfProductsViewModel viewModel;
  TabController? tabController;
  bool isSyncDone = false;
  @override
  void initState() {
    super.initState();
    viewModel = context.read<MfProductsViewModel>();
  }

  void _onPluginSyncEndedForMfProducts(PluginSyncOutcome? _) {
    if (!mounted) return;
    setState(() {
      isSyncDone = true;
    });
    viewModel.loadProductsData().then((value) {
      if (!mounted) return null;
      tabController =
          TabController(length: viewModel.getCategories().length, vsync: this);
      if (viewModel.getCategories().isNotEmpty) {
        viewModel.updateSelectedCategory(
            category: viewModel.getCategories().first, context: context);
        viewModel.updateSubSelectedCategory(
            subCategory: viewModel.getSubCategories().first, context: context);
      }
      setState(() {});
      return null;
    });
  }

  @override
  void dispose() {
    tabController?.dispose();
    super.dispose();
  }

  Widget _pluginBody(BuildContext context) {
    if (isSyncDone) {
      return _productListingWidget(context);
    }
    return PluginBootstrapBody(
      parentContext: context,
      pluginType: PluginType.enablement,
      onSyncEnded: _onPluginSyncEndedForMfProducts,
      bodyBuilder: (_) => _productListingWidget(context),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (context.getBreakPoint == BreakPoint.mobile) {
      return ValueListenableBuilder<String?>(
        valueListenable: viewModel.selectedCategoryId,
        builder: (_, selectedCategory, __) {
          return ValueListenableBuilder<String?>(
            valueListenable: viewModel.selectedSubCategoryId,
            builder: (_, selectedSubCategory, __) {
              final subCategories = viewModel.getSubCategories();
              final hasSelection = selectedCategory != null &&
                  selectedSubCategory != null &&
                  subCategories.isNotEmpty;
              return Scaffold(
                backgroundColor: context.theme.white,
                appBar: StandardMobileAppBar(
                  title: context.homeScreenWidgetInfo
                      .getWidgetInfo(WidgetName.mf_sales_bundle)
                      .heading,
                  description: context.homeScreenWidgetInfo
                      .getWidgetInfo(WidgetName.mf_sales_bundle)
                      .description,
                  searchBarSettings: SearchBarSettings(
                    searchController: viewModel.searchController,
                    searchString: context.homeScreenWidgetInfo
                        .getWidgetInfo(WidgetName.mf_sales_bundle)
                        .hint,
                    searchChanged: (value) {
                      viewModel.search(value);
                    },
                  ),
                  tabBarSettings: tabController != null
                      ? TabBarSettings(
                          tabController: tabController!,
                          tabItems: viewModel.getCategories(),
                          isScrollable: true,
                          tabClicked: (index) {
                            final String category =
                                viewModel.getCategories()[index];
                            viewModel.updateSelectedCategory(
                                category: category, context: context);
                            viewModel.updateSubSelectedCategory(
                                subCategory:
                                    viewModel.getSubCategories().first,
                                context: context);
                            viewModel.sendSbClickEvent(context);
                          },
                        )
                      : null,
                  chipBarSettings: hasSelection
                      ? ChipBarSettings(
                          listItems: subCategories,
                          selected: selectedSubCategory,
                          sectionClicked: (index) {
                            viewModel.updateSubSelectedCategory(
                                subCategory: subCategories[index],
                                context: context);
                            viewModel.sendSbClickEvent(context);
                          },
                        )
                      : null,
                ),
                body: PluginBootstrapBody(
                  parentContext: context,
                  pluginType: PluginType.enablement,
                  onSyncEnded: _onPluginSyncEndedForMfProducts,
                  bodyBuilder: (_) => !hasSelection
                      ? const Center(child: CircularLoader())
                      : _getCategoryAndProductList(),
                ),
              );
            },
          );
        },
      );
    } else {
      return Scaffold(
        body: SafeArea(
          child: StandardLayout(
            breadcrumbs: [
              Breadcrum(
                title: 'Home',
                function: () => RouterCommands.goToHome(context),
              ),
              Breadcrum(
                title: context.homeScreenWidgetInfo
                    .getWidgetInfo(WidgetName.mf_sales_bundle)
                    .heading,
                function: () => null,
              ),
            ],
            currentRoute: AppRouter.mfSalesBundle,
            isSectionHeaderAdded: true,
            settings: PageHeaderSettings(
              isBackVisible: true,
              title: context.homeScreenWidgetInfo
                  .getWidgetInfo(WidgetName.mf_sales_bundle)
                  .heading,
              desc: context.homeScreenWidgetInfo
                  .getWidgetInfo(WidgetName.mf_sales_bundle)
                  .description,
              isSearchVisible: true,
              searchController: TextEditingController(),
              searchString: context.homeScreenWidgetInfo
                  .getWidgetInfo(WidgetName.mf_sales_bundle)
                  .hint,
              searchChanged: (value) {
                viewModel.search(value);
              },
            ),
            sectionHeader: ValueListenableBuilder<String?>(
              valueListenable: viewModel.selectedCategoryId,
              builder: (_, selectedCategory, __) {
                return ValueListenableBuilder<String?>(
                  valueListenable: viewModel.selectedSubCategoryId,
                  builder: (_, selectedSubCategory, __) {
                    return SectionHeader(
                      settings: SectionHeaderSettings(
                        tabController: tabController,
                        tabItems: tabController != null
                            ? viewModel.getCategories()
                            : null,
                        tabClicked: (index) {
                          final String category =
                              viewModel.getCategories()[index];

                          viewModel.updateSelectedCategory(
                            category: category,
                            context: context,
                          );
                          viewModel.updateSubSelectedCategory(
                            subCategory: viewModel.getSubCategories().first,
                            context: context,
                          );
                          viewModel.sendSbClickEvent(context);
                        },
                        listItems: viewModel.getSubCategories(),
                        selected: selectedSubCategory,
                        sectionClicked: (index) {
                          viewModel.updateSubSelectedCategory(
                            subCategory: viewModel.getSubCategories()[index],
                            context: context,
                          );
                          viewModel.sendSbClickEvent(context);
                        },
                      ),
                    );
                  },
                );
              },
            ),
            child: _pluginBody(context),
          ),
        ),
      );
    }
  }

  Widget _productListingWidget(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ValueListenableBuilder<MfProductsPageState>(
          valueListenable: viewModel.state,
          builder: (_, state, __) {
            switch (state) {
              case MfProductsPageState.init:
                return const Expanded(
                  child: Center(child: CircularLoader()),
                );
              case MfProductsPageState.empty:
                if (viewModel.errorMsg.isNotEmpty) {
                  Toast.show(context: context, text: viewModel.errorMsg);
                }
                return Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return SingleChildScrollView(
                        child: Container(
                          constraints: BoxConstraints(minHeight: constraints.maxHeight),
                          width: constraints.maxWidth,
                          child: const Center(
                            child: EmptyStateWidget(
                              errorImage: 'assets/images/smartsell_no_content_added.svg',
                              errorHeading: 'No content added yet!',
                              errorSubHeading: 'We will notify you when they are available!',
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                );
              case MfProductsPageState.showList:
                return Expanded(
                  child: _getCategoryAndProductList(),
                );
            }
          },
        ),
      ],
    );
  }

  Widget _getCategoryAndProductList() {
    return MfCategoryProductList(
      onClickSeeAll: () {
        setState(() {
          viewModel.resetSearch(context, isFromHome: true);
        });
      },
    );
  }
}
