import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';

class SendProfilePictureUpdatedEventCommand {
  void run() {
    final BuildContext? context = globalNavigationKey.currentContext;
    if (context != null) {
      context.read<Analytics>().sendEvent(Analytics.eventProfilePictureUpdate, null);
    }
  }
}
