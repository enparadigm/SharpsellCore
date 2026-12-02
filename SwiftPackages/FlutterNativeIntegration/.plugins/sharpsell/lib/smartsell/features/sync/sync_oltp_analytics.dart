import 'dart:collection';

import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';

/// Property maps for OLTP sync events (homescreen / enablement / learning).
class SyncOltpAnalytics {
  SyncOltpAnalytics._();

  static String newSyncJobId(SharpsellPreference pref) {
    return 'user_${pref.getLoginNewData()?.user.id ?? ''}_${DateTime.now().millisecondsSinceEpoch}';
  }

  static HashMap<String, dynamic> syncStartProperties({
    required String syncJobId,
    required bool isAutoSync,
    required int serverContentVersion,
    String? lastSuccessfulSyncIso,
  }) {
    final HashMap<String, dynamic> prop = HashMap<String, dynamic>();
    prop[Analytics.propertySyncJobId] = syncJobId;
    prop[Analytics.propertySyncType] =
        isAutoSync ? Analytics.analyticForceSync : Analytics.analyticManualSync;
    prop[Analytics.propertyServerMetaDbVersion] = serverContentVersion;
    prop[Analytics.propertyLastSuccessfulSync] = lastSuccessfulSyncIso ?? '';
    return prop;
  }

  static HashMap<String, dynamic> syncEndProperties({
    required String syncJobId,
    required bool isAutoSync,
    required int contentVersion,
  }) {
    final HashMap<String, dynamic> prop = HashMap<String, dynamic>();
    prop[Analytics.propertySyncJobId] = syncJobId;
    prop[Analytics.propertySyncType] =
        isAutoSync ? Analytics.analyticForceSync : Analytics.analyticManualSync;
    prop[Analytics.propertyDeviceMetaDbVersion] = contentVersion;
    return prop;
  }

  static HashMap<String, dynamic> syncFailureProperties({
    required bool isAutoSync,
    required String errorMessage,
    String? syncJobId,
    int? serverContentVersion,
  }) {
    final HashMap<String, dynamic> prop = HashMap<String, dynamic>();
    if (syncJobId != null) {
      prop[Analytics.propertySyncJobId] = syncJobId;
    }
    prop[Analytics.propertySyncType] =
        isAutoSync ? Analytics.analyticForceSync : Analytics.analyticManualSync;
    if (serverContentVersion != null) {
      prop[Analytics.propertyServerMetaDbVersion] = serverContentVersion;
    }
    prop[Analytics.propertySyncFailureError] = errorMessage;
    return prop;
  }
}
