import 'package:flutter/widgets.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/models/network/prospect_collection_response.dart';

class SetProspectDataSettingsCommand {
  Future<void> run({
    required BuildContext context,
    required ProspectCollectionData data,
  }) async {
    if (context.isDesktopBrowser) return;

    try {
      SharpsellPreference().setProspectCollectionConfig(data.toString());
    } on Exception catch (e) {
      Log.e(e);
      SharpsellPreference().setProspectCollectionConfig(
        ProspectCollectionData(
          collectProspectDataDvc: false,
          collectProspectDataSalesBundle: false,
          collectProspectDataMfSalesBundle: false,
          collectProspectDataPresentation: false,
          collectProspectDataMarketingCollateral: false,
          collectProspectDataBiAutomation: false,
        ).toString(),
      );
    }
  }
}

