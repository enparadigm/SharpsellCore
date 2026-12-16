import 'dart:collection';

import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';

class SendSignatureUpdatedEventCommand {
  void run() {
    final BuildContext? context = globalNavigationKey.currentContext;
    if (context == null) return;

    final HashMap<String, dynamic> eventProperty = HashMap();
    eventProperty[Analytics.propertySignatureUpdateSource] = "profile";
    context.read<Analytics>().sendEvent(Analytics.eventSignatureUpdate, eventProperty);
  }
}
