
import 'package:flutter/material.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';

class TimerChallengeConfigs {
  static Future<void> openTimerChallenge(
    BuildContext context,
    SharpsellPreference pref, {
    bool isFirstPage = false,
  }) async {
    try {
      isFirstPage
          ? RouterCommands.goToTcHome(context)
          : RouterCommands.pushTcHome(context);
    }catch (e){
      Log.e(e);
      ToastNew.show(message: 'Module is not integrated',context: context,type: ToastType.grey);
    }

  }
}
