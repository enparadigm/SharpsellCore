import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/smartsell/app/models/app_model.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/models/network/user_signature.dart';

class SetUserSignatureCommand {
  void run(UserSignature userSignature) {
    SharpsellPreference().setSignature(userSignature);
    final BuildContext? context = globalNavigationKey.currentContext;
    if (context != null) {
      context.read<AppModel>().userSignature.value = userSignature;
    }
  }
}
