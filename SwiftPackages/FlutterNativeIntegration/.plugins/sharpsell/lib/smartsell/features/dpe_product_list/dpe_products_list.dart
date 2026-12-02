import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell_design_library/app/app.dart';
import 'package:sharpsell/smartsell/app/common_widgets/cached_image.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/common_widgets/go_back_button.dart';
import 'package:sharpsell/smartsell/app/common_widgets/empty_state_widget.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/dpe_product_list/dpe_product_list_view_model.dart';
import 'package:sharpsell/smartsell/models/network/deeplink_response.dart';
import 'package:sharpsell/standard_components/breadcrums.dart';
import 'package:sharpsell/standard_components/standard_mobile_app_bar.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/standard_layout.dart';

class DPEProductsList extends StatefulWidget {
  const DPEProductsList({Key? key}) : super(key: key);

  @override
  DPEProductsListState createState() => DPEProductsListState();
}

class DPEProductsListState extends State<DPEProductsList>
    with TickerProviderStateMixin {
  late DPEProductListViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = context.read<DPEProductListViewModel>();
    _viewModel.getDPEProductListResponse();
  }

  @override
  Widget build(BuildContext context) {
    if (context.getBreakPoint == BreakPoint.mobile) {
      return ValueListenableBuilder<DPEProductListStatus>(
        valueListenable: _viewModel.state,
        builder: (_, state, __) {
          return Scaffold(
            backgroundColor: context.theme.white,
            appBar: StandardMobileAppBar(
              title: "Suggested Products",
            ),
            body: Builder(
              builder: (_) {
                switch (state) {
                  case DPEProductListStatus.loading:
                    return const Center(
                      child: CircularLoader(),
                    );
                  case DPEProductListStatus.fail:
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
                            onPressed: _viewModel.getDPEProductListResponse,
                          ),
                        ],
                      ),
                    );
                  case DPEProductListStatus.showProducts:
                    return getChild(context);
                  case DPEProductListStatus.empty:
                    return LayoutBuilder(
                      builder: (context, constraints) {
                        return SingleChildScrollView(
                          child: Container(
                            constraints: BoxConstraints(
                                minHeight: constraints.maxHeight),
                            alignment: Alignment.center,
                            child: const EmptyStateWidget(
                              errorImage: 'assets/images/no_content.svg',
                              errorHeading: 'Sorry, this is empty!',
                              errorSubHeading:
                                  'Looks like there are no Products added here yet. We will notify you when they are added.',
                            ),
                          ),
                        );
                      },
                    );
                }
              },
            ),
          );
        },
      );
    } else {
      return Scaffold(
        body: SafeArea(
          child: ValueListenableBuilder<DPEProductListStatus>(
            valueListenable: _viewModel.state,
            builder: (_, state, __) {
              Widget child;
              switch (state) {
                case DPEProductListStatus.loading:
                  child = const Center(
                    child: CircularLoader(),
                  );
                  break;
                case DPEProductListStatus.fail:
                  child = Center(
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
                          onPressed: _viewModel.getDPEProductListResponse,
                        ),
                      ],
                    ),
                  );
                  break;
                case DPEProductListStatus.showProducts:
                  child = getChild(context);
                  break;
                case DPEProductListStatus.empty:
                  child = LayoutBuilder(
                    builder: (context, constraints) {
                      return SingleChildScrollView(
                        child: Container(
                          constraints:
                              BoxConstraints(minHeight: constraints.maxHeight),
                          alignment: Alignment.center,
                          child: const EmptyStateWidget(
                            errorImage: 'assets/images/no_content.svg',
                            errorHeading: 'Sorry, this is empty!',
                            errorSubHeading:
                                'Looks like there are no Products added here yet. We will notify you when they are added.',
                          ),
                        ),
                      );
                    },
                  );
                  break;
              }
              return StandardLayout(
                currentRoute: AppRouter.potd,
                settings: PageHeaderSettings(
                  title: "Suggested Products",
                  isBackVisible: true,
                ),
                breadcrumbs: [
                  Breadcrum(
                    title: 'Home',
                    function: () => RouterCommands.goToHome(context),
                  ),
                  Breadcrum(
                    title: "Suggested Products",
                    function: () => null,
                  ),
                ],
                child: child,
              );
            },
          ),
        ),
      );
    }
  }

  Widget getChild(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ...List.generate(
              _viewModel.categoryProductList.keys.length,
              (index) => Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      _viewModel.categoryProductList.keys.toList()[index],
                      style: context.theme.textTheme.heading3Dark,
                      textAlign: TextAlign.start,
                    ),
                  ),
                  ...List.generate(
                    getProductList(index).length,
                    (index2) {
                      ProductFeatures product = getProductList(index)[index2];
                      return InkWell(
                        onTap: () {
                          RouterCommands.pushToDPEFeatureList(
                              context: context, productId: product.name);
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Container(
                              decoration: BoxDecoration(
                                color: context.theme.white,
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(8),
                                ),
                                border: Border.all(
                                  // Add border here
                                  color: context.theme.grey2,
                                  width: 1.0,
                                ),
                                boxShadow: [
                                  context.theme.smallShadow,
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Row(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Container(
                                          color: context.theme.lightGrey,
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: CachedImage(
                                              height: 40.0,
                                              width: 40.0,
                                              fit: BoxFit.cover,
                                              imageUrl: product.icon,
                                              cacheManager: FileStore.cache,
                                              errorWidget: Container(
                                                color: context.theme
                                                    .backgroundGreyDeprecated,
                                                child: Icon(Icons.error_outline,
                                                    color: context.theme.white),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Container(
                                        width: 12,
                                      ),
                                      Expanded(
                                        child: Text(
                                          product.name,
                                          style: context
                                              .theme.textTheme.heading3Dark
                                              .copyWith(
                                            color: context.theme.brandSecondaryLight,
                                          ),
                                          maxLines: 3,
                                          textAlign: TextAlign.start,
                                        ),
                                      ),
                                      Icon(Icons.chevron_right_outlined,
                                          size: 20,
                                          color: context.theme.brandSecondaryLight),
                                      Container(
                                        width: 8,
                                      )
                                    ],
                                  ),
                                  Container(
                                    color: context.theme.lightGrey,
                                    child: Padding(
                                      padding: EdgeInsets.all(
                                          SmartsellSpacingConstants.spacing16),
                                      child: Text(
                                        "1. ${product.details1}\n2. ${product.details2}\n3.${product.details3}",
                                        style: context
                                            .theme.textTheme.paragraph1Dark,
                                        maxLines: 3,
                                        textAlign: TextAlign.start,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    height: 8,
                                    color: context.theme.brandSecondaryDark,
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<ProductFeatures> getProductList(int index) {
    return _viewModel.categoryProductList[_viewModel.categoryProductList.keys
        .toList()[index]] as List<ProductFeatures>;
  }
}
