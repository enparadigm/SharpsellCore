import 'package:flutter/material.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/product_sales_pitch_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/widgets/brochure_one_pager.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/widgets/one_pager.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/sales_bundle/product_detail_page/sales_pitch/widgets/video_view.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';

class SalesPitchDialogs {
  static void showShareVideoDialog({
    required BuildContext context,
    required CollateralVideo data,
    required ProductSalesPitchViewModel salesPitchViewModel,
  }) {
    showDialog(
      context: context,
      useRootNavigator: false,
      barrierColor: context.theme.fullBlack.withOpacity(0.9),
      barrierDismissible: false,
      builder: (BuildContext context) {
        if (context.getBreakPoint == BreakPoint.mobile) {
          return Scaffold(
            backgroundColor: context.theme.transparent,
            body: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                    onPressed: () {
                      RouterCommands.pop(context);
                    },
                    icon: Icon(Icons.close, color: context.theme.white),
                  ),
                ),
                Expanded(
                  child: Center(
                    child: VideoView(
                      data,
                      isForDialog: true,
                      salesPitchViewModel: salesPitchViewModel,
                    ),
                  ),
                ),
              ],
            ),
          );
        } else {
          return Center(
            child: VideoView(
              data,
              isForDialog: true,
              salesPitchViewModel: salesPitchViewModel,
            ),
          );
        }
      },
    );
  }

  static void showShareOnePagerDialog({
    required BuildContext context,
    required CollateralOnePager data,
    required ProductSalesPitchViewModel viewModel,
  }) {
    showDialog(
      context: context,
      useRootNavigator: false,
      barrierColor: context.theme.fullBlack.withOpacity(0.9),
      barrierDismissible: false,
      builder: (BuildContext context) {
        if (context.getBreakPoint == BreakPoint.mobile) {
          return Scaffold(
            backgroundColor: context.theme.transparent,
            body: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                    onPressed: () {
                      RouterCommands.pop(context);
                    },
                    icon: Icon(Icons.close, color: context.theme.white),
                  ),
                ),
                SizedBox(height: SmartsellSpacingConstants().l3),
                Expanded(
                  child: Center(
                    child: OnePager(
                      data,
                      isForDialog: true,
                      viewModel: viewModel,
                    ),
                  ),
                ),
                SizedBox(height: SmartsellSpacingConstants().l3),
              ],
            ),
          );
        } else {
          return Center(
            child: OnePager(
              data,
              isForDialog: true,
              viewModel: viewModel,
            ),
          );
        }
      },
    );
  }

  static void showShareBrochureOnePagerDialog({
    required BuildContext context,
    required CollateralBrochure data,
    required ProductSalesPitchViewModel viewModel,
  }) {
    showDialog(
      context: context,
      useRootNavigator: false,
      barrierColor: context.theme.fullBlack.withOpacity(0.9),
      barrierDismissible: false,
      builder: (BuildContext context) {
        if (context.getBreakPoint == BreakPoint.mobile) {
          return Scaffold(
            backgroundColor: context.theme.transparent,
            body: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                    onPressed: () {
                      RouterCommands.pop(context);
                    },
                    icon: Icon(Icons.close, color: context.theme.white),
                  ),
                ),
                SizedBox(height: SmartsellSpacingConstants().l3),
                Expanded(
                  child: Center(
                    child: BrochureOnePager(
                      data,
                      isForDialog: true,
                      viewModel: viewModel,
                    ),
                  ),
                ),
                SizedBox(height: SmartsellSpacingConstants().l3),
              ],
            ),
          );
        } else {
          return Center(
            child: BrochureOnePager(
              data,
              isForDialog: true,
              viewModel: viewModel,
            ),
          );
        }
      },
    );
  }
}
