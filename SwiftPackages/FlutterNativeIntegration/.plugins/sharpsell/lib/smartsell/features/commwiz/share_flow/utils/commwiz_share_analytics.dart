import 'dart:collection';

import 'package:sharpsell/smartsell/app/common_tasks/analytics.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/share_config_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_entry.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_recipient.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_template.dart';
import 'package:sharpsell/standard_components/utility.dart';

/// Per-session analytics for the CommWiz share flow.
///
/// Created once per [CommwizShare.show] call. Holds the
/// [_sessionId], [_pluginSuffix], and [_pluginProperties] so every
/// funnel event carries consistent context.
///
/// Follows the same pattern as `LmsAnalytics`, but is instance-based
/// because a single share session spans multiple events that share state.
class CommwizShareAnalytics {
  CommwizShareAnalytics({
    required String pluginSuffix,
    required String pluginName,
    required Map<String, dynamic> pluginProperties,
  })  : _pluginSuffix = pluginSuffix,
        _pluginName = pluginName,
        _pluginProperties = Map<String, dynamic>.of(pluginProperties),
        _sessionId = _generateSessionId();

  final String _pluginSuffix;
  final String _pluginName;
  final Map<String, dynamic> _pluginProperties;
  final String _sessionId;
  static final Analytics _analytics = Analytics();

  bool get _hasPluginSuffix => _pluginSuffix.isNotEmpty;

  static String _generateSessionId() {
    final String userId = SharpsellPreference().getLoginNewData()?.user.id ?? '';
    return '${userId}_${DateTime.now().millisecondsSinceEpoch}';
  }

  /// Merges plugin props, strips prospect fields, derives plugin name/header,
  /// and adds the session ID.
  HashMap<String, dynamic> _baseProps() {
    final HashMap<String, dynamic> props = HashMap<String, dynamic>.from(_pluginProperties);
    props[Analytics.propertyPluginName] = Utility().getPluginName(_pluginName);
    props[Analytics.propertyPluginHeader] = Utility().getPluginHeader(_pluginName);
    props[Analytics.propertyCommwizSessionId] = _sessionId;
    return props;
  }

  void _addRecipientProps(
    HashMap<String, dynamic> props,
    ShareRecipient? recipient,
    CommwizShareEntry? entry,
  ) {
    props[Analytics.propertyRecipientId] = (recipient?.recipientId ?? '').trim();
    props[Analytics.propertyRecipientConversationName] = recipient?.name ?? '';
    props[Analytics.propertyRecipientSource] =
        CommwizShareProspectContext.effectiveSourceKey(
          entrySource: entry?.prospect.source,
          recipientSourceType: recipient?.sourceType,
        ) ??
        '';
    props[Analytics.propertyRecipientMode] = entry?.recipientMode?.apiValue ?? '';
    props[Analytics.propertyRecipientAliasEditable] =
        entry?.matchedExternalSource?.aliasEditable ?? true;
  }

  // ---------------------------------------------------------------------------
  // Events
  // ---------------------------------------------------------------------------

  /// Fired when the CommWiz share sheet opens.
  void fireShareIntent() {
    if (!_hasPluginSuffix) return;
    final HashMap<String, dynamic> props = _baseProps();
    _analytics.sendEvent('${Analytics.eventCommwizShareIntent}_$_pluginSuffix', props);
  }

  /// Fired when the user taps Continue on the Confirm Recipient step.
  void fireConfirmRecipient({
    required ShareRecipient? recipient,
    required CommwizShareEntry? entry,
  }) {
    if (!_hasPluginSuffix) return;
    final HashMap<String, dynamic> props = _baseProps();
    _addRecipientProps(props, recipient, entry);
    _analytics.sendEvent(
      '${Analytics.eventCommwizShareConfirmRecipient}_$_pluginSuffix',
      props,
    );
  }

  /// Fired when the user selects / confirms a template.
  void fireConfirmTemplate({
    required ShareRecipient? recipient,
    required CommwizShareEntry? entry,
    required ShareTemplate template,
  }) {
    if (!_hasPluginSuffix) return;
    final HashMap<String, dynamic> props = _baseProps();
    _addRecipientProps(props, recipient, entry);
    props[Analytics.propertyTemplateId] = template.id;
    _analytics.sendEvent(
      '${Analytics.eventCommwizShareConfirmTemplate}_$_pluginSuffix',
      props,
    );
  }

  /// Fired on successful send.
  void fireShare({
    required ShareRecipient? recipient,
    required CommwizShareEntry? entry,
    ShareTemplate? template,
  }) {
    if (!_hasPluginSuffix) return;
    final HashMap<String, dynamic> props = _baseProps();
    _addRecipientProps(props, recipient, entry);
    if (template != null) props[Analytics.propertyTemplateId] = template.id;
    _analytics.sendEvent('${Analytics.eventCommwizShare}_$_pluginSuffix', props);
  }

  /// Fired on successful send when the seller checked the consent checkbox.
  void fireSellerConfirmedConsent({
    required ShareRecipient? recipient,
    required CommwizShareEntry? entry,
    ShareTemplate? template,
  }) {
    if (!_hasPluginSuffix) return;
    final HashMap<String, dynamic> props = _baseProps();
    _addRecipientProps(props, recipient, entry);
    if (template != null) props[Analytics.propertyTemplateId] = template.id;
    _analytics.sendEvent(
      '${Analytics.eventCommwizSellerConfirmedConsent}_$_pluginSuffix',
      props,
    );
  }

  /// Fired when upload or message send fails.
  void fireFailedShare({
    required ShareRecipient? recipient,
    required CommwizShareEntry? entry,
    required ShareTemplate? template,
    required String errorCode,
    required String errorReason,
  }) {
    if (!_hasPluginSuffix) return;
    final HashMap<String, dynamic> props = _baseProps();
    _addRecipientProps(props, recipient, entry);
    if (template != null) props[Analytics.propertyTemplateId] = template.id;
    props[Analytics.propertyErrorCode] = errorCode;
    props[Analytics.propertyErrorReason] = errorReason;
    props[Analytics.propertyShareContentSource] = 'Commwiz';
    _analytics.sendEvent('${Analytics.eventCommwizFailedShare}_$_pluginSuffix', props);
  }
}
