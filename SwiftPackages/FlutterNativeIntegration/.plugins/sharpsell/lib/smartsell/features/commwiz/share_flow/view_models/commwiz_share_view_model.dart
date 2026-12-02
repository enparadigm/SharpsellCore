import 'package:flutter/foundation.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/share_config_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_entry.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_step.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_recipient.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:universal_platform/universal_platform.dart';

/// Owns step navigation and the currently selected recipient for the share
/// sheet.
class CommwizShareViewModel extends ChangeNotifier {
  CommwizShareViewModel({
    CommwizShareEntry? entry,
    CommwizShareContent content = CommwizShareContent.empty,
  }) : _content = content {
    if (entry != null) applyEntry(entry);
  }

  CommwizShareStep _step = CommwizShareStep.selectRecipient;
  ShareRecipient? _selectedRecipient;
  CommwizShareEntry? _entry;
  final CommwizShareContent _content;

  /// Optional seed for Add New Recipient (e.g. digits typed in search).
  String? _addRecipientSeedPhone;

  bool _showPhonebook = true;
  bool _showAddRecipient = true;
  bool _isRecipientLocked = false;
  RecipientMode? _recipientMode;
  bool _confirmOnLookupMiss = false;
  bool _openedPickerFromConfirm = false;

  CommwizShareStep get step => _step;
  CommwizShareEntry? get entry => _entry;
  ShareRecipient? get selectedRecipient => _selectedRecipient;
  String? get addRecipientSeedPhone => _addRecipientSeedPhone;
  bool get showPhonebook => _showPhonebook;

  /// Select Recipient "+" / "Add new recipient" CTA.
  ///
  /// Driven only by the **sheet entry** [RecipientMode] (`open` / unmatched
  /// / `manual` → on; `locked` / `existing_only` → off). Picking a recent
  /// contact or a lookup hit does **not** flip this. Those paths leave
  /// Add and open Confirm; Add options stay as they were when the sheet
  /// opened. See [showChangeRecipient].
  bool get showAddRecipient => _showAddRecipient;
  bool get isRecipientLocked => _isRecipientLocked;
  RecipientMode? get recipientMode => _recipientMode;
  CommwizShareContent get content => _content;

  /// Source key for templates / send (`lms`, `manual`, …).
  ///
  /// Manual entry: uses the selected recipient's API `source_key`
  /// when present. Other entry sources keep the value that opened
  /// the sheet.
  String? get sourceKey {
    return CommwizShareProspectContext.effectiveSourceKey(
      entrySource: _entry?.prospect.source,
      recipientSourceType: _selectedRecipient?.sourceType,
    );
  }

  /// Confirm even when recipient lookup returns null — the source sent
  /// [CommwizShareProspectContext.prospectNumber] (including empty/`manual`).
  bool get confirmOnLookupMiss => _confirmOnLookupMiss;

  /// Select Recipient footer Back — only after Confirm's Change Recipient.
  ///
  /// Confirm / Add footer Back ([backToSelectRecipient]) opens the picker
  /// without this footer. Change Recipient ([openChangeRecipient]) shows
  /// it so Back can return to Confirm via [backToRecipientDetails].
  bool get showSelectRecipientBack => _openedPickerFromConfirm;

  /// Confirm-screen "Change Recipient" link.
  ///
  /// Uses the same source as Recipient Name
  /// ([CommwizShareProspectContext.effectiveSourceKey]):
  /// - Non-`manual` entry (LMS / partner / …) keeps the source that
  ///   opened the sheet.
  /// - `manual` / empty entry uses the recipient API `source_key`
  ///   (recent row or `GET /commwiz/share/recipient`).
  ///
  /// That key is matched in share-config `external_sources`. `locked` →
  /// hide the link; `open` / `existing_only` → show it. Unmatched or
  /// missing key → fall back to the entry mode.
  ///
  /// [showAddRecipient] (picker "+" / empty-state CTA) still uses the
  /// entry mode only.
  bool get showChangeRecipient => showChangeRecipientFor();

  /// Same rule as [showChangeRecipient], with an explicit stored key.
  ///
  /// Pass the Confirm row's API `source_key` ([ShareRecipient.sourceType])
  /// so Add → lookup can hide/show the link before Continue updates
  /// [selectedRecipient]. Non-manual entries still ignore that key.
  bool showChangeRecipientFor({String? recipientSourceKey, CommwizShareConfigData? shareConfig}) {
    final String fromArg = (recipientSourceKey ?? '').trim();
    return evaluateShowChangeRecipient(
      entryRecipientMode: _recipientMode,
      isRecipientLocked: _isRecipientLocked,
      entrySource: _entry?.prospect.source,
      recipientSourceKey: fromArg.isNotEmpty ? fromArg : _selectedRecipient?.sourceType,
      shareConfig: shareConfig ?? _shareConfigOrNull,
    );
  }

  /// Cached share config, or null when prefs are not ready (unit tests).
  static CommwizShareConfigData? get _shareConfigOrNull {
    try {
      return CommwizShareConfigHelper.config;
    } catch (_) {
      return null;
    }
  }

  /// Pure Change Recipient visibility (testable).
  ///
  /// 1. Resolve the source with
  ///    [CommwizShareProspectContext.effectiveSourceKey] (same as
  ///    Recipient Name). Matching share-config source → that source's
  ///    [RecipientMode] (`locked` hides the link).
  /// 2. Else entry [isRecipientLocked] / [entryRecipientMode].
  static bool evaluateShowChangeRecipient({
    required RecipientMode? entryRecipientMode,
    required bool isRecipientLocked,
    String? entrySource,
    String? recipientSourceKey,
    CommwizShareConfigData? shareConfig,
  }) {
    final String key =
        (CommwizShareProspectContext.effectiveSourceKey(
                  entrySource: entrySource,
                  recipientSourceType: recipientSourceKey,
                ) ??
                '')
            .trim();
    if (key.isNotEmpty && shareConfig != null) {
      final CommwizExternalSource? match = CommwizShareConfigHelper.findExternalSource(
        key,
        shareConfig,
      );
      if (match != null) {
        return match.recipientMode != RecipientMode.locked;
      }
    }
    if (isRecipientLocked || entryRecipientMode == RecipientMode.locked) {
      return false;
    }
    return entryRecipientMode == null ||
        entryRecipientMode == RecipientMode.open ||
        entryRecipientMode == RecipientMode.existingOnly;
  }

  /// Applies external-source entry rules (locked / existingOnly / open).
  void applyEntry(CommwizShareEntry entry) {
    _entry = entry;
    _showPhonebook = entry.showPhonebook && !UniversalPlatform.isWeb;
    _showAddRecipient = entry.showAddRecipient;
    _isRecipientLocked = entry.isRecipientLocked;
    _recipientMode = entry.recipientMode;
    _addRecipientSeedPhone = null;
    _confirmOnLookupMiss = entry.prospect.shouldOpenConfirmWithProspect;
    _selectedRecipient = entry.lockedRecipient;
    _openedPickerFromConfirm = false;
    _step = entry.initialStep;
    notifyListeners();
  }

  /// Confirm "Change Recipient" → picker with a Back footer to Confirm.
  void openChangeRecipient() {
    if (_step == CommwizShareStep.selectRecipient) return;
    _openedPickerFromConfirm = true;
    _step = CommwizShareStep.selectRecipient;
    notifyListeners();
  }

  /// Single-select from Recent / Phonebook → recipient details (API lookup).
  ///
  /// Opted-out recipients (`recipient_consent_level` = `-1`) cannot be
  /// selected.
  void selectRecipient(ShareRecipient recipient) {
    if (recipient.isOptedOut) return;
    _selectedRecipient = recipient;
    _addRecipientSeedPhone = null;
    _confirmOnLookupMiss = false;
    _step = CommwizShareStep.recipientDetails;
    notifyListeners();
  }

  /// Opens recipient details to add a new number (optionally seeded).
  void openAddRecipient({String? seedPhone}) {
    if (!_showAddRecipient) return;
    _selectedRecipient = null;
    _addRecipientSeedPhone = seedPhone;
    _confirmOnLookupMiss = false;
    _step = CommwizShareStep.recipientDetails;
    notifyListeners();
  }

  /// Footer Back from Confirm / Add. Returns `true` when the picker is shown.
  ///
  /// Returns `false` (caller should close the sheet) when:
  /// - the recipient is locked, or
  /// - Confirm was the first step and this is Confirm Back. The picker is
  ///   then only reachable via Change Recipient.
  ///
  /// [fromAdd] keeps Add-form Back on the picker after Change Recipient.
  bool backToSelectRecipient({bool fromAdd = false}) {
    if (_isRecipientLocked) return false;
    if (!fromAdd && _openedOnConfirm) return false;
    _openedPickerFromConfirm = false;
    _step = CommwizShareStep.selectRecipient;
    notifyListeners();
    return true;
  }

  bool get _openedOnConfirm => _entry?.initialStep == CommwizShareStep.recipientDetails;

  bool _consentGiven = false;
  bool get consentGiven => _consentGiven;

  /// True when Confirm should skip Choose template and send media
  /// (caption optional). Driven by the 24h window, not share copy.
  bool get shouldSendFreeformDirectly {
    final ShareRecipient? recipient = _selectedRecipient;
    if (recipient == null) return false;
    return _canSendFreeformDirectly(recipient);
  }

  bool _canSendFreeformDirectly(ShareRecipient recipient) {
    return recipient.isFreeformWindowOpen == true;
  }

  /// Recipient details Continue → templates, or stay put for free-form send.
  void continueToTemplates({required ShareRecipient recipient, required bool consentGiven}) {
    _selectedRecipient = recipient;
    _consentGiven = consentGiven;
    if (!_canSendFreeformDirectly(recipient)) {
      _step = CommwizShareStep.templates;
    }
    notifyListeners();
  }

  /// Templates / picker Back → recipient details (Confirm).
  void backToRecipientDetails() {
    _step = CommwizShareStep.recipientDetails;
    notifyListeners();
  }
}
