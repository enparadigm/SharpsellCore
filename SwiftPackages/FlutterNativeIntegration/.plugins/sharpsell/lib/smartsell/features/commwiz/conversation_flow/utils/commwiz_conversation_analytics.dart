import 'dart:collection';

import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/messages_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell/standard_components/utility.dart';

/// Analytics for the CommWiz conversations list and thread.
///
/// Event names are fixed (no plugin suffix, no session id).
/// `plugin_name` / `plugin_header` always come from the CommWiz widget.
class CommwizConversationAnalytics {
  CommwizConversationAnalytics._();

  static const String _pluginWidgetName = 'commwiz';
  static final Analytics _analytics = Analytics();

  static HashMap<String, dynamic> _pluginProps() {
    final HashMap<String, dynamic> props = HashMap<String, dynamic>();
    props[Analytics.propertyPluginName] =
        Utility().getPluginName(_pluginWidgetName);
    props[Analytics.propertyPluginHeader] =
        Utility().getPluginHeader(_pluginWidgetName);
    return props;
  }

  static void _addRecipientProps(
    HashMap<String, dynamic> props, {
    required String conversationId,
    MessagesData? data,
  }) {
    final String? sourceKey = data?.sourceKey?.trim();
    final String sourceName =
        (CommwizShareConfigHelper.findExternalSource(sourceKey ?? '')
                    ?.sourceName ??
                '')
            .trim();

    props[Analytics.propertyConversationId] = conversationId;
    props[Analytics.propertyRecipientId] = (data?.recipientId ?? '').trim();
    props[Analytics.propertyRecipientConversationName] =
        data?.recipientName ?? '';
    props[Analytics.propertyRecipientConsentLevel] = data?.consentLevel;
    props[Analytics.propertyRecipientSource] = sourceName;
    props[Analytics.propertyRecipientAliasEditable] =
        CommwizShareConfigHelper.isAliasEditableForSource(sourceKey);
  }

  /// Fired once when the conversation list is first opened.
  static void fireConversationListOpened() {
    _analytics.sendEvent(
      Analytics.eventCommwizConversationListOpened,
      _pluginProps(),
    );
  }

  /// Fired after the first successful load of a thread.
  static void fireConversationOpened({
    required String conversationId,
    MessagesData? data,
  }) {
    final HashMap<String, dynamic> props = _pluginProps();
    _addRecipientProps(props, conversationId: conversationId, data: data);
    _analytics.sendEvent(Analytics.eventCommwizConversationOpened, props);
  }

  /// Fired after a successful recipient-name save.
  static void fireRecipientConversationNameEdited({
    required String conversationId,
    required String oldName,
    required String newName,
    MessagesData? data,
  }) {
    final HashMap<String, dynamic> props = _pluginProps();
    _addRecipientProps(props, conversationId: conversationId, data: data);
    props[Analytics.propertyOldRecipientConversationName] = oldName;
    props[Analytics.propertyNewRecipientConversationName] = newName;
    _analytics.sendEvent(
      Analytics.eventCommwizRecipientConversationNameEdited,
      props,
    );
  }

  /// Fired after a successful free-form text send.
  static void fireFreeformMessageSent({
    required String conversationId,
    MessagesData? data,
  }) {
    final HashMap<String, dynamic> props = _pluginProps();
    _addRecipientProps(props, conversationId: conversationId, data: data);
    _analytics.sendEvent(Analytics.eventCommwizFreeformMessageSent, props);
  }
}
