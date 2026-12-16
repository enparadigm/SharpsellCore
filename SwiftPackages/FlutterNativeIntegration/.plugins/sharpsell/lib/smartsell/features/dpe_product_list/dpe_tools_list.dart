import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/deeplink_redirection.dart';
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

class DPEToolsList extends StatefulWidget {
  const DPEToolsList({Key? key}) : super(key: key);

  @override
  DPEToolsListState createState() => DPEToolsListState();
}

class DPEToolsListState extends State<DPEToolsList>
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
          String title = "";
          if (_viewModel.response?.productFeaturesList != null &&
              (_viewModel.response?.productFeaturesList?.isNotEmpty ?? false)) {
            title = _viewModel.response!.productFeaturesList!
                .where((element) => element.name == _viewModel.productId)
                .first
                .name;
          }
          ProductFeatures productFeatures = _viewModel
              .response!.productFeaturesList!
              .where((element) => element.name == _viewModel.productId)
              .first;
          return Scaffold(
            backgroundColor: context.theme.white,
            appBar: StandardMobileAppBar(
              title: title,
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
              String title = "";
              if (_viewModel.response?.productFeaturesList != null &&
                  (_viewModel.response?.productFeaturesList?.isNotEmpty ??
                      false)) {
                title = _viewModel.response!.productFeaturesList!
                    .where((element) => element.name == _viewModel.productId)
                    .first
                    .name;
              }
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
                  title: title,
                  isBackVisible: true,
                ),
                breadcrumbs: [
                  Breadcrum(
                    title: 'Home',
                    function: () => RouterCommands.goToHome(context),
                  ),
                  Breadcrum(
                    title: title,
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
    ProductFeatures productFeatures = _viewModel.response!.productFeaturesList!
        .where((element) => element.name == _viewModel.productId)
        .first;
    return GridView.builder(
      padding: const EdgeInsets.all(16.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
      ),
      itemCount: productFeatures.features.length,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            DeepLinking().deepLinkRedirection(
                productFeatures.features[index].deeplink, context);
          },
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: context.theme.grey2),
              borderRadius: const BorderRadius.all(Radius.circular(12)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 56,
                  width: 56,
                  child: CachedImage(
                    height: 40.0,
                    width: 40.0,
                    fit: BoxFit.cover,
                    imageUrl: productFeatures.features[index].icon,
                    cacheManager: FileStore.cache,
                    errorWidget: Container(
                      color: context.theme.backgroundGreyDeprecated,
                      child:
                          Icon(Icons.error_outline, color: context.theme.white),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  productFeatures.features[index].tool,
                  style: context.theme.textTheme.heading3Dark
                      .copyWith(fontWeight: FontWeight.w700),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  List<ProductFeatures> getProductList(int index) {
    return _viewModel.categoryProductList[_viewModel.categoryProductList.keys
        .toList()[index]] as List<ProductFeatures>;
  }
}
