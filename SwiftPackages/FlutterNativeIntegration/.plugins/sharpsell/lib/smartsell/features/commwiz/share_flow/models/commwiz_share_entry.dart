import 'package:sharpsell/smartsell/app/providers/lead_context_notifier.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/share_config_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_step.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_recipient.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/utils/recipient_field_validators.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';

/// Who opened CommWiz share, and with which prospect identity.
///
/// Built once at sheet open ([resolveProspectContext]):
/// - Source: LMS → client data → `manual` (drives [RecipientMode] flags)
/// - Number/name: LMS / deeplink data always wins over parent (customer
///   presentation). A plugin-passed **valid** number fills only when the
///   source sent neither name nor number (cold `manual`).
///
/// Confirm Recipient uses this when [shouldOpenConfirmWithProspect] is true:
/// skip the picker and prefill the number. Lookup then chooses Confirm
/// vs Add: seller conversation or a non-`manual` `source_key` stays on
/// Confirm (source-sent name/number); `manual` / empty `source_key`
/// with no seller conversation opens Add.
class CommwizShareProspectContext {
  const CommwizShareProspectContext({
    required this.source,
    required this.prospectName,
    required this.prospectNumber,
  });

  /// Canonical share-config `source_key` (`lms`, `manual`, partner key, …).
  ///
  /// Client/deeplink `source` may arrive as `source_name`; it is mapped to
  /// `source_key` when resolving prospect context.
  final String source;

  /// Name sent by LMS / SDK / deeplink. May be empty.
  final String prospectName;

  /// Phone sent by LMS / SDK / deeplink. Empty for a cold manual open.
  final String prospectNumber;

  bool get hasProspectNumber => prospectNumber.trim().isNotEmpty;

  /// In-app share, or an empty / missing `source` (treated as `manual`).
  bool get isManualSource {
    final String key = source.trim().toLowerCase();
    return key.isEmpty || key == 'manual';
  }

  /// Source used after a recipient is chosen (Confirm, templates, send).
  ///
  /// Manual / empty entry: prefer the recipient API `source_key`
  /// from recent conversations or `GET /commwiz/share/recipient`.
  /// Any other entry source stays as passed.
  static String? effectiveSourceKey({
    required String? entrySource,
    String? recipientSourceType,
  }) {
    final String entry = (entrySource ?? '').trim();
    final bool isManual = entry.isEmpty || entry.toLowerCase() == 'manual';
    if (isManual) {
      final String fromRecipient = (recipientSourceType ?? '').trim();
      if (fromRecipient.isNotEmpty) return fromRecipient;
    }
    return entry.isEmpty ? null : entry;
  }

  /// Open Confirm Recipient with [prospectNumber] instead of the picker.
  ///
  /// True when the source sent a phone ([hasProspectNumber]), including
  /// empty/`manual` sources that still passed a number (and optional name).
  /// Cold manual share (no number) stays on the picker.
  ///
  /// Lookup miss: non-`manual` `source_key` stays on Confirm with
  /// source-sent name/number; `manual` / empty opens Add.
  bool get shouldOpenConfirmWithProspect => hasProspectNumber;

  /// Prefill payload for Confirm Recipient ([CommwizShareEntry.lockedRecipient]).
  ///
  /// [ShareRecipient.source] stays [ShareRecipientSource.manual] (how the
  /// row was created). [ShareRecipient.sourceType] is the external [source]
  /// so alias_editable / consent rules still match share config.
  ///
  /// Manual / empty entry leaves [sourceType] unset. Stamping `manual`
  /// would shadow the recipient API `source_key` after lookup, so Confirm
  /// could not apply that source's `alias_editable`.
  ShareRecipient toShareRecipient() {
    return ShareRecipient(
      name: prospectName.trim(),
      phoneNumber: prospectNumber.trim(),
      source: ShareRecipientSource.manual,
      sourceType: isManualSource ? null : source,
    );
  }
}

/// First-screen rules for the CommWiz share sheet (Select vs Confirm).
///
/// Combines [CommwizShareProspectContext] with share-config
/// [CommwizExternalSource.recipientMode]:
///
/// | Mode | No prospect number | Prospect number |
/// | --- | --- | --- |
/// | `locked` | Select Recipient (fallback) | Confirm, number locked, no picker |
/// | `existing_only` | Select (recent only, no add) | Confirm, Back closes, Change Recipient allowed |
/// | `open` / unmatched | Select (recent + phonebook + add) | Confirm, Change Recipient allowed |
/// | `manual` / empty source | Select | Confirm with sent name/number |
///
/// [lockedRecipient] is the Confirm prefill whenever the first step is
/// [CommwizShareStep.recipientDetails], including non-locked prospect
/// numbers. [isRecipientLocked] is true only for `recipient_mode: locked`.
class CommwizShareEntry {
  const CommwizShareEntry({
    required this.prospect,
    required this.initialStep,
    required this.showPhonebook,
    required this.showAddRecipient,
    required this.isRecipientLocked,
    this.matchedExternalSource,
    this.lockedRecipient,
  });

  final CommwizShareProspectContext prospect;

  /// First body: picker or Confirm / Add recipient details.
  final CommwizShareStep initialStep;

  /// Recent + device contacts. Off for `locked` / `existing_only`.
  final bool showPhonebook;

  /// "Add new recipient" from the picker. Off for `locked` / `existing_only`.
  final bool showAddRecipient;

  /// True only for `recipient_mode: locked` with a prospect number.
  /// Hides Change Recipient and blocks Back to the picker.
  final bool isRecipientLocked;

  /// Matching share-config external source, if [prospect.source] hit one.
  final CommwizExternalSource? matchedExternalSource;

  /// Confirm prefill (prospect name + number). Null when starting on picker.
  final ShareRecipient? lockedRecipient;

  RecipientMode? get recipientMode => matchedExternalSource?.recipientMode;

  /// Cold manual / unmatched open: picker with phonebook + add.
  factory CommwizShareEntry.open(
    CommwizShareProspectContext prospect, {
    CommwizExternalSource? matchedExternalSource,
  }) {
    return CommwizShareEntry(
      prospect: prospect,
      initialStep: CommwizShareStep.selectRecipient,
      showPhonebook: true,
      showAddRecipient: true,
      isRecipientLocked: false,
      matchedExternalSource: matchedExternalSource,
    );
  }

  /// Entry for one share-sheet open.
  ///
  /// 1. Resolve [prospect] (LMS > client data > plugin number > manual).
  /// 2. Match [prospect.source] to share-config `external_sources`.
  /// 3. If the source sent a number ([shouldOpenConfirmWithProspect]),
  ///    start on Confirm Recipient with that number.
  /// 4. Else apply [RecipientMode]: locked without a number falls back to
  ///    the picker; existing_only hides phonebook/add; open is the picker.
  static CommwizShareEntry resolve({
    LeadContextPayload? leadPayload,
    Map<String, dynamic>? clientData,
    CommwizShareConfigData? config,
    String? pluginProspectName,
    String? pluginProspectNumber,
  }) {
    final CommwizShareConfigData? shareConfig = config ?? CommwizShareConfigHelper.config;
    final CommwizShareProspectContext prospect = resolveProspectContext(
      leadPayload: leadPayload,
      clientData: clientData,
      pluginProspectName: pluginProspectName,
      pluginProspectNumber: pluginProspectNumber,
      config: shareConfig,
    );
    final CommwizExternalSource? external = CommwizShareConfigHelper.findExternalSource(
      prospect.source,
      shareConfig,
    );

    // Source not in share config — still Confirm if it sent a number.
    if (external == null) {
      if (prospect.shouldOpenConfirmWithProspect) {
        return _confirmWithProspect(
          prospect: prospect,
          showPhonebook: true,
          showAddRecipient: true,
        );
      }
      return CommwizShareEntry.open(prospect);
    }

    switch (external.recipientMode) {
      case RecipientMode.locked:
        // Locked without a number cannot Confirm — show the picker.
        if (!prospect.hasProspectNumber) {
          return CommwizShareEntry.open(
            prospect,
            matchedExternalSource: external,
          );
        }
        return _confirmWithProspect(
          prospect: prospect,
          showPhonebook: false,
          showAddRecipient: false,
          isRecipientLocked: true,
          matchedExternalSource: external,
        );
      case RecipientMode.existingOnly:
        if (prospect.shouldOpenConfirmWithProspect) {
          return _confirmWithProspect(
            prospect: prospect,
            showPhonebook: false,
            showAddRecipient: false,
            matchedExternalSource: external,
          );
        }
        return CommwizShareEntry(
          prospect: prospect,
          initialStep: CommwizShareStep.selectRecipient,
          showPhonebook: false,
          showAddRecipient: false,
          isRecipientLocked: false,
          matchedExternalSource: external,
        );
      case RecipientMode.open:
      case null:
        if (prospect.shouldOpenConfirmWithProspect) {
          return _confirmWithProspect(
            prospect: prospect,
            showPhonebook: true,
            showAddRecipient: true,
            matchedExternalSource: external,
          );
        }
        return CommwizShareEntry.open(
          prospect,
          matchedExternalSource: external,
        );
    }
  }

  /// Confirm Recipient as the first step, number prefilled from [prospect].
  ///
  /// [isRecipientLocked] false → Change Recipient still reaches the picker.
  /// Footer Back closes the sheet when Confirm was the first step.
  /// Lookup `recipient: null` still stays on Confirm via
  /// [CommwizShareViewModel.confirmOnLookupMiss].
  static CommwizShareEntry _confirmWithProspect({
    required CommwizShareProspectContext prospect,
    required bool showPhonebook,
    required bool showAddRecipient,
    bool isRecipientLocked = false,
    CommwizExternalSource? matchedExternalSource,
  }) {
    return CommwizShareEntry(
      prospect: prospect,
      initialStep: CommwizShareStep.recipientDetails,
      showPhonebook: showPhonebook,
      showAddRecipient: showAddRecipient,
      isRecipientLocked: isRecipientLocked,
      matchedExternalSource: matchedExternalSource,
      lockedRecipient: prospect.toShareRecipient(),
    );
  }

  /// Identity for this share open.
  ///
  /// Source still comes from LMS → client data → `manual` so
  /// [RecipientMode] flags apply. LMS / deeplink name and number always
  /// take priority over parent (customer presentation) plugin data.
  /// A plugin-passed **valid** number ([pluginProspectNumber]) fills
  /// name/number only when the source sent neither, so Confirm Recipient
  /// can still open from a cold `manual` parent share.
  /// Empty / missing `source` is treated as `manual`.
  static CommwizShareProspectContext resolveProspectContext({
    LeadContextPayload? leadPayload,
    Map<String, dynamic>? clientData,
    String? pluginProspectName,
    String? pluginProspectNumber,
    CommwizShareConfigData? config,
  }) {
    final CommwizShareProspectContext base = _resolveBaseProspectContext(
      leadPayload: leadPayload,
      clientData: clientData,
      config: config,
    );

    if (_hasSourceProspectData(base)) {
      return base;
    }

    final String pluginNumber = (pluginProspectNumber ?? '').trim();
    if (!_isValidPluginProspectNumber(pluginNumber)) {
      return base;
    }

    final String pluginName = (pluginProspectName ?? '').trim();
    return CommwizShareProspectContext(
      source: base.source,
      prospectName: pluginName.isNotEmpty ? pluginName : base.prospectName,
      prospectNumber: pluginNumber,
    );
  }

  /// True when LMS or deeplink already sent a name or number.
  static bool _hasSourceProspectData(CommwizShareProspectContext base) {
    return base.prospectName.trim().isNotEmpty || base.prospectNumber.trim().isNotEmpty;
  }

  static CommwizShareProspectContext _resolveBaseProspectContext({
    LeadContextPayload? leadPayload,
    Map<String, dynamic>? clientData,
    CommwizShareConfigData? config,
  }) {
    // LMS DVC / lead context — source is always `lms`.
    if (leadPayload != null) {
      return CommwizShareProspectContext(
        source: 'lms',
        prospectName: leadPayload.displayName,
        prospectNumber: leadPayload.phone.trim(),
      );
    }

    // Deeplink client data or SDK login payload.
    // `source` may be share-config `source_name`; store canonical `source_key`.
    final Map<String, dynamic> data = clientData ?? const <String, dynamic>{};
    if (data.isNotEmpty) {
      return CommwizShareProspectContext(
        source: CommwizShareConfigHelper.resolveSourceKey(
          data['source'] as String?,
          config,
        ),
        prospectName: (data['recipient_name'] as String?)?.trim() ?? '',
        prospectNumber: (data['recipient_number'] as String?)?.trim() ?? '',
      );
    }
    // In-app share with no external identity.
    return const CommwizShareProspectContext(
      source: 'manual',
      prospectName: '',
      prospectNumber: '',
    );
  }

  /// Plugin overlay only when the number would pass Confirm Recipient.
  static bool _isValidPluginProspectNumber(String number) {
    if (number.isEmpty) return false;
    return RecipientFieldValidators.validatePhone(number) == null;
  }
}
