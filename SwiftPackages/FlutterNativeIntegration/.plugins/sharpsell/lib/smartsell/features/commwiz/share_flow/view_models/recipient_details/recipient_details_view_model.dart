import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/share_config_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_entry.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_recipient.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/repositories/recipient_details/share_recipient_lookup_repository.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/utils/recipient_field_validators.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_error_reporter.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';

/// Form state for the unified Confirm / Add recipient step.
class RecipientDetailsViewModel extends ChangeNotifier {
  RecipientDetailsViewModel({
    required ShareRecipientLookupRepository lookupRepository,
    CommwizShareConfigData? shareConfig,
    this.existingLookupDebounce = const Duration(milliseconds: 350),
  })  : _lookupRepository = lookupRepository,
        _shareConfigOverride = shareConfig;

  final ShareRecipientLookupRepository _lookupRepository;
  final CommwizShareConfigData? _shareConfigOverride;

  /// Wait after the last phone keystroke before looking up an existing
  /// recipient. Tests pass [Duration.zero] to assert immediately.
  final Duration existingLookupDebounce;

  String _phone = '';
  String _name = '';
  bool _consentGiven = false;
  bool _showPhoneError = false;
  bool _showNameError = false;
  bool _isAddMode = false;
  bool _isLookingUp = false;
  bool _isResolved = false;
  bool _isLiveLookingUp = false;
  String? _lookupError;
  ShareRecipientSource? _source;
  ShareRecipient? _resolvedRecipient;
  Timer? _lookupDebounce;
  int _liveLookupGeneration = 0;

  /// Add mode: `GET /recipient` finished for the current valid phone.
  ///
  /// The L2 seller-consent checkbox stays hidden until this is true.
  bool _addRecipientLookupSettled = false;

  /// Add-mode `recipient_consent_level` from that lookup.
  ///
  /// `null` means the number is unknown (API `recipient: null`).
  int? _addLookupConsentLevel;

  /// Share-session source (`lms`, `manual`, …) used for alias_editable.
  ///
  /// Starts as the sheet entry source. When that entry is `manual` and a
  /// recipient API `source_key` is known (recent or lookup), this is
  /// replaced with that API value. Non-manual entries never adopt the
  /// recipient source.
  String? _entrySourceKey;

  String get phone => _phone;
  String get name => _name;
  bool get consentGiven => _consentGiven;
  bool get isAddMode => _isAddMode;
  bool get isLookingUp => _isLookingUp;
  bool get isResolved => _isResolved;
  bool get isLiveLookingUp => _isLiveLookingUp;
  String? get lookupError => _lookupError;
  bool get showPhoneError => _showPhoneError;
  bool get showNameError => _showNameError;
  ShareRecipient? get resolvedRecipient => _resolvedRecipient;

  /// Recipient consent from lookup / recent (`recipient_consent_level`).
  ///
  /// Confirm uses [_resolvedRecipient]. Add uses the settled
  /// `GET /recipient` value — Add never stores [_resolvedRecipient].
  ConsentLevel? get recipientConsentLevel => ConsentLevel.fromApi(
        _effectiveConsentLevel,
      );

  /// Effective `recipient_consent_level` for banner / continue / checkbox.
  int? get _effectiveConsentLevel =>
      _isAddMode ? _addLookupConsentLevel : _resolvedRecipient?.consentLevel;

  /// True when recipient has withdrawn consent (`-1`).
  ///
  /// Add waits for lookup to settle so an in-flight fetch does not flash
  /// the banner. Confirm uses the resolved recipient immediately.
  bool get isRecipientOptedOut {
    if (_isAddMode && !_addRecipientLookupSettled) return false;
    return ConsentLevel.isOptedOut(_effectiveConsentLevel);
  }

  /// Whether the seller consent checkbox should be shown (Confirm + Add).
  ///
  /// Company `consent_flag` must be [ShareConfigConsentLevel.sellerCleared]
  /// (L2). Then:
  /// - **Add:** hidden until `GET /recipient` finishes for the typed
  ///   number. Shown when the number is unknown, or exists and has never
  ///   reached `recipient_consent_level` 2 (0 / 1 / null).
  /// - **Confirm:** same 0 / 1 / null rule on the resolved recipient.
  ///
  /// Hidden for L1 / L3 / unknown, opted-out (`-1`), or level 2+.
  bool get showSellerConsentCheckbox => evaluateShowSellerConsentCheckbox(
        recipientConsentLevel: _effectiveConsentLevel,
        shareConfigConsentLevel: _shareConfigOverride?.mappedConsentFlag ??
            CommwizShareConfigHelper.shareConfigConsentLevel,
        recipientLookupSettled: !_isAddMode || _addRecipientLookupSettled,
      );

  /// Pure visibility rule for the seller consent checkbox (testable).
  ///
  /// [shareConfigConsentLevel] — company setting from CommWiz share config
  /// (`consent_flag` → [ShareConfigConsentLevel]). This is **not** the
  /// recipient's [ConsentLevel] / `recipient_consent_level`.
  ///
  /// [recipientConsentLevel] — raw `recipient_consent_level`, or null when
  /// the number is unknown after lookup.
  ///
  /// [recipientLookupSettled] — Add must wait for `GET /recipient`. Confirm
  /// passes `true`.
  static bool evaluateShowSellerConsentCheckbox({
    required int? recipientConsentLevel,
    required ShareConfigConsentLevel shareConfigConsentLevel,
    bool recipientLookupSettled = true,
  }) {
    if (!recipientLookupSettled) return false;
    if (ConsentLevel.isOptedOut(recipientConsentLevel)) return false;
    if (shareConfigConsentLevel != ShareConfigConsentLevel.sellerCleared) {
      return false;
    }

    // Unknown number (null) has never reached level 2 → same as notSet.
    final int level = recipientConsentLevel ?? ConsentLevel.notSet.value;
    return level == ConsentLevel.notSet.value || level == ConsentLevel.implicit.value;
  }

  /// API masked phone as-is, or [_phone] when the API did not send a mask.
  /// Never client-formats (`*` → `x` / `xxxxxx` last-4).
  String get maskedPhone {
    final String fromApi = (_resolvedRecipient?.maskedPhoneNumber ?? '').trim();
    if (fromApi.isNotEmpty) return fromApi;
    return _phone.trim();
  }

  /// Phone shown on Confirm Recipient.
  ///
  /// When share-config `is_phone_number_masked` is true, returns the API
  /// masked string as-is. [_phone] stays the unmasked number for APIs /
  /// continue whenever the server provided one. Phonebook always shows
  /// the full device number.
  String get displayPhone {
    if (_resolvedRecipient?.source == ShareRecipientSource.phonebook) {
      return _phone;
    }
    return CommwizShareConfigHelper.isPhoneNumberMasked ? maskedPhone : _phone;
  }

  String? get phoneError {
    if (_phone.trim().isEmpty) {
      return _showPhoneError ? "Can't be empty." : null;
    }
    return RecipientFieldValidators.validatePhone(_phone);
  }

  String? get nameError {
    if (_name.trim().isEmpty) {
      return _showNameError ? "Can't be empty." : null;
    }
    return RecipientFieldValidators.validateName(_name);
  }

  bool get isPhoneValid => RecipientFieldValidators.validatePhone(_phone) == null;

  bool get isNameValid => RecipientFieldValidators.validateName(_name) == null;

  /// Continue enabled when fields are valid, recipient is not opted out, and
  /// the seller consent checkbox is ticked whenever it is shown.
  bool get canContinue =>
      !_isLookingUp &&
      !_isLiveLookingUp &&
      isPhoneValid &&
      isNameValid &&
      !isRecipientOptedOut &&
      (!showSellerConsentCheckbox || _consentGiven);

  /// Confirm only: name is locked when the **effective** source has
  /// `alias_editable: false` **and** a name was already sent.
  ///
  /// Effective source is the share entry, except when the entry is
  /// `manual` / empty — then recent / lookup `source_key` is used.
  /// An empty sent name stays editable. Add Recipient is always
  /// editable.
  bool get isNameAliasEditable => evaluateIsNameAliasEditable(
        isAddMode: _isAddMode,
        sourceType: _entrySourceKey ?? 'manual',
        shareConfig: _shareConfigOverride ?? CommwizShareConfigHelper.config,
        sentName: _resolvedRecipient?.name,
      );

  /// Pure alias-editability rule (testable).
  static bool evaluateIsNameAliasEditable({
    required bool isAddMode,
    required String? sourceType,
    CommwizShareConfigData? shareConfig,
    String? sentName,
  }) {
    if (isAddMode) return true;
    if ((sentName ?? '').trim().isEmpty) return true;
    return CommwizShareConfigHelper.isAliasEditableForSource(
      sourceType,
      shareConfig,
    );
  }

  /// Stored conversation-list alias from lookup / Confirm load.
  ///
  /// The text field may show a different source-sent name; this stays the
  /// original so the change hint can name the alias being updated.
  /// Empty when this seller has no conversation — there is no list alias
  /// to rename, even if LMS / the source sent a name.
  String get originalAliasName {
    if (_resolvedRecipient?.isConversationExistForSeller == false) {
      return '';
    }
    return (_resolvedRecipient?.name ?? '').trim();
  }

  /// True when Confirm's field name differs from [originalAliasName].
  ///
  /// Source-sent names (LMS / client data) count as a change as soon as
  /// they are filled in.
  bool get isNameChanged => !_isAddMode && _name.trim() != originalAliasName;

  /// Confirm-screen hint under the name field.
  ///
  /// Locked alias → company-settings copy. Editable → conversation-list
  /// alias hint using the recipient API `name`, not the in-progress field
  /// value — only when the field is a name change. Empty in Add mode or
  /// when that API name is blank.
  String get nameAliasChangeHint => buildNameAliasChangeHint(
        isAddMode: _isAddMode,
        isNameAliasEditable: isNameAliasEditable,
        name: originalAliasName,
        isNameChanged: isNameChanged,
      );

  static const String nameAliasLockedHint = "Name can't be changed due to your company settings.";

  static String buildNameAliasChangeHint({
    required bool isAddMode,
    required bool isNameAliasEditable,
    required String name,
    bool isNameChanged = false,
  }) {
    if (isAddMode) return '';
    final String trimmed = name.trim();
    if (trimmed.isEmpty) return '';
    if (!isNameAliasEditable) return nameAliasLockedHint;
    if (!isNameChanged) return '';
    return 'Updating this name will change how <b>$trimmed</b> appears '
        'in your conversation list.';
  }

  /// Sheet title for the current mode.
  ///
  /// Live typed-number lookup stays on Add New Recipient. The form keeps
  /// its size and shows a loader over the fields.
  String get title {
    if (_isLookingUp) return 'Confirm Recipient';
    return _isAddMode ? 'Add New Recipient' : 'Confirm Recipient';
  }

  /// Resolves UI mode via lookup API when a phone is available.
  ///
  /// - [ShareRecipient.isConversationExistForSeller] true → Confirm
  ///   (lookup name / consent / source).
  /// - that flag false / missing, or `recipient: null`:
  ///   - lookup / entry `source_key` is `manual` or empty → Add
  ///   - any other `source_key` (LMS, partner, …) → Confirm with
  ///     **source-sent** number and name. Name stays empty when the
  ///     source omitted it. Lookup name is never used.
  ///   - phonebook selection always seeds the contact's device name,
  ///     including when the number already exists without a seller
  ///     conversation.
  /// - Empty phone (manual add with no seed) → Add mode, skip API
  /// - Recent selection / already-masked phone → Confirm without lookup
  ///   (lookup requires the **actual** number, never `7405******`)
  /// - [forceLockedConfirm] + lookup miss still Confirms when the
  ///   source is non-`manual` (same rule as above).
  /// - [entrySourceKey] → share-config `source_key` for alias_editable.
  ///   When that key is `manual` / empty, recent / lookup `source_key`
  ///   is adopted instead.
  Future<void> resolve({
    ShareRecipient? selected,
    String? seedPhone,
    bool forceLockedConfirm = false,
    String? entrySourceKey,
  }) async {
    _entrySourceKey = _normalizedSourceKey(entrySourceKey);
    _maybeAdoptManualRecipientSource(selected?.sourceType);
    final String phone = (selected?.phoneNumber ?? seedPhone ?? '').trim();

    if (phone.isEmpty) {
      loadForAdd();
      return;
    }

    // Never call lookup with a masked value (e.g. recent `7405******`).
    // Confirm with the selected row instead — [_phone] stays whatever the
    // server gave; UI masking is handled by [displayPhone].
    if (RecipientFieldValidators.isMaskedPhone(phone)) {
      if (selected != null) {
        loadForConfirm(selected);
      } else if (forceLockedConfirm) {
        loadForConfirm(
          ShareRecipient(
            name: '',
            phoneNumber: phone,
            source: ShareRecipientSource.manual,
          ),
        );
      } else {
        loadForAdd(seedPhone: phone);
      }
      return;
    }

    _isLookingUp = true;
    _isResolved = false;
    _lookupError = null;
    _phone = phone;
    _name = selected?.name ?? '';
    _source = selected?.source;
    notifyListeners();

    try {
      final ShareRecipient? existing = await _lookupRepository.fetchByPhone(phone);

      if (existing != null && existing.isConversationExistForSeller == true) {
        _applyExistingLookup(
          existing: existing,
          selected: selected,
          preferSelectedName: forceLockedConfirm,
        );
      } else if (_shouldConfirmWithoutSellerConversation(
        recipientSourceKey: existing?.sourceType,
        selectedSourceKey: selected?.sourceType,
      )) {
        _loadConfirmFromSource(
          phone: phone,
          selected: selected,
          existing: existing,
        );
      } else {
        loadForAdd(
          seedPhone: phone,
          seedName: _addSeedName(existing: existing, selected: selected),
          source: selected?.source ?? ShareRecipientSource.manual,
          recipientLookupSettled: true,
          lookupConsentLevel: existing?.consentLevel,
        );
      }
    } catch (e, stackTrace) {
      reportCommwizFailure('resolveRecipient', e, stackTrace);
      if (_shouldConfirmWithoutSellerConversation(
        selectedSourceKey: selected?.sourceType,
      )) {
        _loadConfirmFromSource(phone: phone, selected: selected);
        _lookupError = 'Could not verify recipient. Please try again.';
        notifyListeners();
        return;
      }
      // Fall back to Add so the user is not stuck on a failed lookup.
      loadForAdd(
        seedPhone: phone,
        seedName: selected?.name,
        source: selected?.source ?? ShareRecipientSource.manual,
        recipientLookupSettled: true,
      );
      _lookupError = 'Could not verify recipient. Please try again.';
      notifyListeners();
    }
  }

  /// Loads Confirm with [recipient] as the stored alias.
  ///
  /// [fieldName] overrides the text-field value without changing
  /// [resolvedRecipient.name] (source-sent name vs lookup alias).
  void loadForConfirm(ShareRecipient recipient, {String? fieldName}) {
    _isAddMode = false;
    _isLookingUp = false;
    _isResolved = true;
    _lookupError = null;
    _resolvedRecipient = recipient;
    _phone = recipient.phoneNumber;
    _name = fieldName ?? recipient.name;
    _source = recipient.source;
    _consentGiven = false;
    _showPhoneError = false;
    _showNameError = false;
    _resetAddLookup();
    notifyListeners();
  }

  void loadForAdd({
    String? seedPhone,
    String? seedName,
    ShareRecipientSource source = ShareRecipientSource.manual,
    bool recipientLookupSettled = false,
    int? lookupConsentLevel,
  }) {
    _isAddMode = true;
    _isLookingUp = false;
    _isResolved = true;
    _resolvedRecipient = null;
    _phone = seedPhone?.trim() ?? '';
    _name = seedName?.trim() ?? '';
    _source = source;
    _consentGiven = false;
    _showPhoneError = false;
    _showNameError = false;
    _addRecipientLookupSettled = recipientLookupSettled;
    _addLookupConsentLevel = lookupConsentLevel;
    notifyListeners();
  }

  void onPhoneChanged(String value) {
    // Continue flushes the field; same number must not clear the L2 tick
    // or hide the checkbox while lookup runs again.
    if (_phone == value) return;
    _phone = value;
    _scheduleExistingRecipientLookup();
  }

  void onNameChanged(String value) {
    if (!isNameAliasEditable) return;
    _name = value;
    notifyListeners();
  }

  void onConsentChanged(bool value) {
    _consentGiven = value;
    notifyListeners();
  }

  /// Returns true when fields are valid and the caller may advance.
  ///
  /// In Add mode, flushes a pending lookup only when one has not settled
  /// yet. If the typed number already exists, switches to Confirm and
  /// returns false so the user can review that UI before continuing.
  Future<bool> validateForContinue() async {
    _lookupDebounce?.cancel();
    _showPhoneError = true;
    _showNameError = true;
    notifyListeners();

    if (_isAddMode && _canLookupTypedPhone && !_addRecipientLookupSettled) {
      final bool wasAdd = _isAddMode;
      await _lookupTypedPhone();
      if (wasAdd && !_isAddMode) return false;
    }
    return canContinue;
  }

  ShareRecipient toRecipient() {
    return ShareRecipient(
      id: _resolvedRecipient?.id,
      recipientId: _resolvedRecipient?.recipientId,
      name: _name.trim(),
      phoneNumber: _phone.trim(),
      source: _source ?? (_isAddMode ? ShareRecipientSource.manual : ShareRecipientSource.recent),
      sourceType: _resolvedRecipient?.sourceType,
      consentLevel: _resolvedRecipient?.consentLevel,
      isFreeformWindowOpen: _resolvedRecipient?.isFreeformWindowOpen,
      isConversationExistForSeller: _resolvedRecipient?.isConversationExistForSeller,
      countryCode: _resolvedRecipient?.countryCode,
      maskedPhoneNumber: _resolvedRecipient?.maskedPhoneNumber,
    );
  }

  bool get _canLookupTypedPhone {
    if (!_isAddMode) return false;
    if (!isPhoneValid) return false;
    return !RecipientFieldValidators.isMaskedPhone(_phone);
  }

  void _scheduleExistingRecipientLookup() {
    _lookupDebounce?.cancel();
    _liveLookupGeneration++;
    _resetAddLookup();
    if (!_canLookupTypedPhone) {
      _isLiveLookingUp = false;
      notifyListeners();
      return;
    }

    _isLiveLookingUp = true;
    notifyListeners();
    _lookupDebounce = Timer(existingLookupDebounce, () {
      unawaited(_lookupTypedPhone());
    });
  }

  /// Looks up the currently typed Add-form number.
  ///
  /// While [isLiveLookingUp] the Add form stays up with a loader over the
  /// fields. Seller conversation → Confirm UI; otherwise stay in Add and
  /// settle L2 consent visibility from the API payload.
  Future<void> _lookupTypedPhone() async {
    if (!_canLookupTypedPhone) {
      _isLiveLookingUp = false;
      notifyListeners();
      return;
    }

    final String phone = _phone.trim();
    final int generation = ++_liveLookupGeneration;
    _isLiveLookingUp = true;
    notifyListeners();
    try {
      final ShareRecipient? existing = await _lookupRepository.fetchByPhone(phone);
      if (generation != _liveLookupGeneration) return;
      if (!_isAddMode) return;
      if (_phone.trim() != phone) return;
      if (existing != null && _hasSellerConversation(existing)) {
        _applyExistingLookup(existing: existing, fallbackName: _name);
        return;
      }
      _addRecipientLookupSettled = true;
      _addLookupConsentLevel = existing?.consentLevel;
    } catch (e, stackTrace) {
      // Stay in Add. Treat as unknown so L2 still asks for seller consent.
      if (generation != _liveLookupGeneration || !_isAddMode) return;
      _addRecipientLookupSettled = true;
      _addLookupConsentLevel = null;
      reportCommwizFailure('lookupTypedPhone', e, stackTrace);
    } finally {
      if (generation == _liveLookupGeneration) {
        _isLiveLookingUp = false;
        notifyListeners();
      }
    }
  }

  void _resetAddLookup() {
    _addRecipientLookupSettled = false;
    _addLookupConsentLevel = null;
    _consentGiven = false;
  }

  /// Maps a lookup hit onto Confirm, preferring API name / consent / source.
  ///
  /// Only called when [ShareRecipient.isConversationExistForSeller] is true.
  ///
  /// [preferSelectedName] is for source-sent Confirm (LMS / client data):
  /// fill the field with [selected] name and keep the lookup name as the
  /// stored alias so the change hint can treat it as a name change.
  void _applyExistingLookup({
    required ShareRecipient existing,
    ShareRecipient? selected,
    String? fallbackName,
    bool preferSelectedName = false,
  }) {
    // Keep phonebook source for list UI; phonebook Confirm shows the
    // full device number. Other sources show the API mask as-is.
    final ShareRecipientSource source = selected?.source == ShareRecipientSource.phonebook
        ? ShareRecipientSource.phonebook
        : existing.source;
    // Recent / picker rows keep their stored key. Manual / empty selected
    // (deeplink `source: manual` or `""`) yields to lookup `source_key`.
    final String? recipientSourceType = _preferredRecipientSourceType(
      selectedSourceType: selected?.sourceType,
      lookupSourceType: existing.sourceType,
    );
    _maybeAdoptManualRecipientSource(recipientSourceType);
    final String storedName =
        existing.name.trim().isNotEmpty ? existing.name : (fallbackName ?? selected?.name ?? '');
    final String selectedName = (selected?.name ?? '').trim();
    final String fieldName =
        preferSelectedName && selectedName.isNotEmpty ? selectedName : storedName;
    loadForConfirm(
      ShareRecipient(
        id: selected?.id ?? existing.id,
        recipientId: _nonEmpty(existing.recipientId) ?? _nonEmpty(selected?.recipientId),
        name: storedName,
        phoneNumber: existing.phoneNumber,
        source: source,
        sourceType: recipientSourceType,
        consentLevel: existing.consentLevel,
        isFreeformWindowOpen: existing.isFreeformWindowOpen ?? selected?.isFreeformWindowOpen,
        isConversationExistForSeller: existing.isConversationExistForSeller,
        countryCode: existing.countryCode ?? selected?.countryCode,
        maskedPhoneNumber: existing.maskedPhoneNumber ?? selected?.maskedPhoneNumber,
      ),
      fieldName: fieldName,
    );
  }

  static bool _hasSellerConversation(ShareRecipient? recipient) {
    return recipient?.isConversationExistForSeller == true;
  }

  /// Confirm vs Add when this seller has no conversation with the number.
  ///
  /// Lookup `source_key` wins; otherwise the sheet entry / selected source.
  /// `manual` / empty → Add. Any other key → Confirm with source-sent
  /// name and number.
  static bool evaluateShouldConfirmWithoutSellerConversation({
    String? recipientSourceKey,
    String? entrySourceKey,
    String? selectedSourceKey,
  }) {
    final String? key = _nonEmpty(recipientSourceKey) ??
        _normalizedSourceKey(entrySourceKey) ??
        _nonEmpty(selectedSourceKey);
    return !_isManualSourceKey(key);
  }

  bool _shouldConfirmWithoutSellerConversation({
    String? recipientSourceKey,
    String? selectedSourceKey,
  }) {
    return evaluateShouldConfirmWithoutSellerConversation(
      recipientSourceKey: recipientSourceKey,
      entrySourceKey: _entrySourceKey,
      selectedSourceKey: selectedSourceKey,
    );
  }

  /// Confirm with LMS / partner / other source-sent identity.
  ///
  /// Phone and name come from [selected] (entry payload). Lookup name is
  /// ignored — an omitted source name stays empty. Lookup still supplies
  /// consent / recipient id when present.
  void _loadConfirmFromSource({
    required String phone,
    ShareRecipient? selected,
    ShareRecipient? existing,
  }) {
    final String? sourceKey =
        _nonEmpty(existing?.sourceType) ?? _entrySourceKey ?? _nonEmpty(selected?.sourceType);
    _maybeAdoptManualRecipientSource(sourceKey);
    final String sourceName = (selected?.name ?? '').trim();
    final String sourcePhone = (selected?.phoneNumber ?? existing?.phoneNumber ?? phone).trim();
    loadForConfirm(
      ShareRecipient(
        id: selected?.id ?? existing?.id,
        recipientId: _nonEmpty(existing?.recipientId) ?? _nonEmpty(selected?.recipientId),
        name: sourceName,
        phoneNumber: sourcePhone,
        source: selected?.source ?? ShareRecipientSource.manual,
        sourceType: sourceKey,
        consentLevel: existing?.consentLevel ?? selected?.consentLevel,
        isFreeformWindowOpen: existing?.isFreeformWindowOpen ?? selected?.isFreeformWindowOpen,
        isConversationExistForSeller: existing?.isConversationExistForSeller,
        countryCode: existing?.countryCode ?? selected?.countryCode,
        maskedPhoneNumber: existing?.maskedPhoneNumber ?? selected?.maskedPhoneNumber,
      ),
      fieldName: sourceName,
    );
  }

  static bool _isManualSourceKey(String? key) {
    final String trimmed = (key ?? '').trim().toLowerCase();
    return trimmed.isEmpty || trimmed == 'manual';
  }

  /// Stored `source_key` for Confirm after lookup.
  ///
  /// A non-manual selected key (recent row) wins. Manual / empty selected
  /// — deeplink `source: "manual"` or `""` — uses the recipient API key
  /// so alias_editable follows lookup, not the entry source.
  static String? _preferredRecipientSourceType({
    String? selectedSourceType,
    String? lookupSourceType,
  }) {
    final String? selected = _nonEmpty(selectedSourceType);
    final String? lookup = _nonEmpty(lookupSourceType);
    if (!_isManualSourceKey(selected)) return selected;
    return lookup ?? selected;
  }

  /// Add-form name after lookup when this seller has no conversation.
  ///
  /// Phonebook keeps the device contact name. Other paths only seed a
  /// name when the number is unknown (`recipient: null`).
  static String? _addSeedName({
    required ShareRecipient? existing,
    required ShareRecipient? selected,
  }) {
    if (selected?.source == ShareRecipientSource.phonebook) {
      final String phonebookName = (selected?.name ?? '').trim();
      if (phonebookName.isNotEmpty) return phonebookName;
    }
    return existing == null ? selected?.name : '';
  }

  /// When the sheet opened as `manual`, Confirm / later APIs use the
  /// recipient's stored source instead of `manual`.
  void _maybeAdoptManualRecipientSource(String? recipientSourceType) {
    _entrySourceKey = CommwizShareProspectContext.effectiveSourceKey(
      entrySource: _entrySourceKey,
      recipientSourceType: recipientSourceType,
    );
  }

  static String? _normalizedSourceKey(String? value) {
    final String trimmed = (value ?? '').trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  static String? _nonEmpty(String? value) {
    final String trimmed = (value ?? '').trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  @override
  void dispose() {
    _lookupDebounce?.cancel();
    _liveLookupGeneration++;
    super.dispose();
  }
}
