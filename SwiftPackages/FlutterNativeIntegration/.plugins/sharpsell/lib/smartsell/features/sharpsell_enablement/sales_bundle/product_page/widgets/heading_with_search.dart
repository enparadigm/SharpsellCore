import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/app/common_widgets/seach_icon.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_app_texts.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_page/products_view_model.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';
import 'package:sharpsell_design_library/app/app.dart';

class HeadingWithSearch extends StatelessWidget {
  const HeadingWithSearch({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final viewModel = context.select((ProductsViewModel model) => model);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            context.watch<SmartsellAppTexts>().featureHomeSecondary,
            style: context.theme.textTheme.paragraph1Dark,
          ),
          SizedBox(height: SmartsellSpacingConstants().m),
          AppSearchBar(
              onTextChanged: (value) {
                viewModel.search(value);
              },
              controller: viewModel.searchController,
              hintText: context.homeScreenWidgetInfo.getWidgetInfo(WidgetName.product_bundle).hint,
            ),
        ],
      ),
    );
  }
}
