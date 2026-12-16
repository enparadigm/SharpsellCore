import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_widgets/empty_state_widget.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/navigation/plugin_bootstrap.dart';
import 'package:sharpsell/smartsell/app/plugin/plugin_type.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_app_texts.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_page/products_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_page/widgets/category_product_list.dart';
import 'package:sharpsell/smartsell/features/sync/screens/base_sync_screen.dart'
    show PluginSyncOutcome;
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell/standard_components/breadcrums.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/section_header.dart';
import 'package:sharpsell/standard_components/standard_layout.dart';
import 'package:sharpsell/standard_components/standard_mobile_app_bar.dart';

class ProductsPage extends StatefulWidget {
  final String categoryId;

  const ProductsPage(this.categoryId, {Key? key}) : super(key: key);

  @override
  _ProductsPageState createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  late ProductsViewModel viewModel;
  bool isSyncDone = false;

  @override
  void initState() {
    super.initState();
    viewModel = context.read<ProductsViewModel>();
  }

  void _onPluginSyncEndedForProducts(PluginSyncOutcome? _) {
    if (!mounted) return;
    viewModel.loadProductsData().then((value) {
      if (!mounted) return null;
      final List<ProductCategory> category = viewModel
          .getCategories()
          .where((element) => element.id.toString() == widget.categoryId)
          .toList();
      if (category.isNotEmpty) {
        viewModel.updateSelectedCategoryId(context, category.first);
      }
      return null;
    });
  }

  Widget _pluginBody(BuildContext context) {
    if (isSyncDone) {
      return _productListingWidget(context);
    }
    return PluginBootstrapBody(
      parentContext: context,
      pluginType: PluginType.enablement,
      onSyncEnded:(PluginSyncOutcome? outcome){
        if (!mounted) return;
        setState(() {
          isSyncDone = true;
        });
        _onPluginSyncEndedForProducts(outcome);
      },
      bodyBuilder: (_) => _productListingWidget(context),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (context.getBreakPoint == BreakPoint.mobile) {
      return ValueListenableBuilder<ProductCategory?>(
        valueListenable: viewModel.selectedCategoryId,
        builder: (_, selectedCategory, __) {
          return Scaffold(
            backgroundColor: context.theme.white,
            appBar: StandardMobileAppBar(
              title: context.watch<SmartsellAppTexts>().featureHomePrimary,
              description: context.watch<SmartsellAppTexts>().featureHomeSecondary,
              searchBarSettings: SearchBarSettings(
                searchController: viewModel.searchController,
                searchString: context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.product_bundle).hint,
                searchChanged: (value) {
                  viewModel.search(value);
                },
              ),
              chipBarSettings: viewModel.getCategories().isNotEmpty
                  ? ChipBarSettings(
                      listItems: viewModel.getCategories().map((e) => e.name).toList(),
                      selected: selectedCategory?.name,
                      sectionClicked: (index) {
                        final ProductCategory category = viewModel.getCategories()[index];
                        viewModel.updateSelectedCategoryId(context, category);
                      },
                    )
                  : null,
            ),
            body: _pluginBody(context),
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
                title: context.watch<SmartsellAppTexts>().featureHomePrimary,
                function: () => null,
              ),
            ],
            currentRoute: AppRouter.productBundle,
            isSectionHeaderAdded: viewModel.getCategories().map((e) => e.name).toList().isNotEmpty,
            settings: PageHeaderSettings(
              isBackVisible: true,
              title: context.watch<SmartsellAppTexts>().featureHomePrimary,
              desc: context.watch<SmartsellAppTexts>().featureHomeSecondary,
              isSearchVisible: true,
              searchController: TextEditingController(),
              searchString: context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.product_bundle).hint,
              searchChanged: (value) {
                viewModel.search(value);
              },
            ),
            sectionHeader: ValueListenableBuilder<ProductCategory?>(
              valueListenable: viewModel.selectedCategoryId,
              builder: (_, selectedCategory, __) {
                return SectionHeader(
                  settings: SectionHeaderSettings(
                    listItems: viewModel.getCategories().map((e) => e.name).toList(),
                    selected: selectedCategory?.name,
                    sectionClicked: (index) {
                      final ProductCategory category = viewModel.getCategories()[index];
                      viewModel.updateSelectedCategoryId(context, category);
                    },
                  ),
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
      children: [
        ValueListenableBuilder<ProductsPageState>(
          valueListenable: viewModel.state,
          builder: (_, state, __) {
            switch (state) {
              case ProductsPageState.init:
                return const SizedBox();
              case ProductsPageState.empty:
                return Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return Container(
                        color: context.theme.white,
                        alignment: Alignment.center,
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              Container(
                                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                                width: constraints.maxWidth,
                                alignment: Alignment.center,
                                child: Column(
                                  children: [
                                    const EmptyStateWidget(
                                      errorImage: 'assets/images/no_content.svg',
                                      errorHeading: 'No content added yet!',
                                      errorSubHeading: 'We will notify you when they are available!',
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                );
              case ProductsPageState.showList:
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
    return Expanded(
      child: CategoryProductList(
        onClickSeeAll: () {
          viewModel.resetSearch(context, isFromHome: true);
        },
        analytics: viewModel.analytics,
      ),
    );
  }
}
