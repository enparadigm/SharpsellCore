import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/share_config_response.dart';

/// CommWiz-only helpers over cached [CommwizShareConfigData].
///
/// Prefer this over putting feature logic on [SharpsellPreference].
class CommwizShareConfigHelper {
  const CommwizShareConfigHelper._();

  static CommwizShareConfigData? get config => SharpsellPreference().getCommwizShareConfig();

  static bool get isShareEnabled => config?.isCommwizShareEnabled ?? false;

  static const String invalidEntryPointToast =
      'This entry point is invalid, please contact your admin';

  /// Whether share should toast instead of opening the CommWiz sheet.
  ///
  /// Only applies when CommWiz share is enabled. Invalid when:
  /// - [source] does not match any [CommwizExternalSource], or
  /// - it matches and [CommwizExternalSource.status] is false.
  ///
  /// A match with [CommwizExternalSource.status] true is the only allowed
  /// entry point.
  static bool shouldShowInvalidEntryPointToast({
    required String source,
    CommwizShareConfigData? shareConfig,
    bool? isCommwizShareEnabled,
  }) {
    final bool enabled = isCommwizShareEnabled ?? isShareEnabled;
    if (!enabled) return false;
    final CommwizExternalSource? match = findExternalSource(
      source,
      shareConfig,
    );
    if (match == null) return true;
    return !match.status;
  }

  static bool get isPhoneNumberMasked => config?.isPhoneNumberMasked ?? false;

  /// Company consent mode from share config (`consent_flag`).
  ///
  /// Maps to [ShareConfigConsentLevel] (1 = pre-cleared, 2 = seller-cleared,
  /// 3 = recipient-cleared). Distinct from a recipient's
  /// `recipient_consent_level` (ConsentLevel).
  static ShareConfigConsentLevel get shareConfigConsentLevel =>
      config?.mappedConsentFlag ?? ShareConfigConsentLevel.unknown;

  static String get consentHeader => (config?.consentHeader ?? '').trim().isNotEmpty
      ? config!.consentHeader!.trim()
      : 'I confirm the recipient gave consent to messaging.';

  static String get consentDescription => (config?.consentDescription ?? '').trim();

  static String get consentReoptInMessage =>
      'This recipient has opted out from receiving messages from your company.';

  /// Whether the recipient alias may be edited for [source].
  ///
  /// Looks up [source] in share-config `external_sources` (`source_key` /
  /// `source_name`). Unmatched / empty sources stay editable so names are
  /// only locked when a matching source has `alias_editable: false`.
  static bool isAliasEditableForSource(
    String? source, [
    CommwizShareConfigData? shareConfig,
  ]) {
    final CommwizExternalSource? match = findExternalSource(source ?? '', shareConfig);
    if (match == null) return true;
    return match.aliasEditable;
  }

  /// Finds an external source whose [CommwizExternalSource.sourceName] or
  /// [CommwizExternalSource.sourceKey] matches [source] (case-insensitive).
  static CommwizExternalSource? findExternalSource(
    String source, [
    CommwizShareConfigData? shareConfig,
  ]) {
    final String needle = source.trim().toLowerCase();
    if (needle.isEmpty) return null;

    final List<CommwizExternalSource> sources =
        shareConfig?.externalSources ?? config?.externalSources ?? const [];

    for (final CommwizExternalSource item in sources) {
      final String name = (item.sourceName ?? '').trim().toLowerCase();
      final String key = (item.sourceKey ?? '').trim().toLowerCase();
      if (name == needle || key == needle) return item;
    }
    return null;
  }

  /// Canonical `source_key` for a raw client/LMS source string.
  ///
  /// Empty / missing → `manual`. If [shareConfig] is provided and [source]
  /// matches an external source's `source_name` or `source_key`, returns that
  /// source's `source_key`. Unmatched / no-config values stay trimmed as-is.
  static String resolveSourceKey(
    String? source, [
    CommwizShareConfigData? shareConfig,
  ]) {
    final String value = (source ?? '').trim();
    if (value.isEmpty) return 'manual';
    if (shareConfig == null) return value;
    final String key = (findExternalSource(value, shareConfig)?.sourceKey ?? '').trim();
    return key.isNotEmpty ? key : value;
  }

  /// Picks full vs masked phone using [isPhoneNumberMasked].
  static String? resolveDisplayPhone({
    String? phoneNumber,
    String? phoneNumberMasked,
  }) {
    if (isPhoneNumberMasked) {
      return (phoneNumberMasked?.isNotEmpty ?? false) ? phoneNumberMasked : phoneNumber;
    }
    return (phoneNumber?.isNotEmpty ?? false) ? phoneNumber : phoneNumberMasked;
  }
}
