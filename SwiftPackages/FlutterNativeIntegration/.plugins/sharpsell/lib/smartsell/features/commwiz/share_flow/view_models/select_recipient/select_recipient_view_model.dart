import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_search.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_recipient.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/repositories/select_recipient/device_contacts_repository.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/repositories/select_recipient/recent_recipients_repository.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_error_reporter.dart';

/// Drives the Select Recipient step: recent API list + device phonebook.
class SelectRecipientViewModel extends ChangeNotifier {
  SelectRecipientViewModel({
    required RecentRecipientsRepository recentRecipientsRepository,
    required DeviceContactsRepository deviceContactsRepository,
    this.showPhonebook = true,
    this.collapsedRecentCount = 5,
    this.minQueryLengthForRemoteSearch = CommwizSearch.minQueryLength,
    this.searchDebounce = const Duration(milliseconds: 350),
  })  : _recentRepository = recentRecipientsRepository,
        _deviceContactsRepository = deviceContactsRepository;

  final RecentRecipientsRepository _recentRepository;
  final DeviceContactsRepository _deviceContactsRepository;

  /// When false (`existing_only`), phonebook is not loaded or shown.
  final bool showPhonebook;

  /// How many recent rows to show before "View More".
  final int collapsedRecentCount;

  /// Character count at which Recent hits the remote repository.
  final int minQueryLengthForRemoteSearch;

  final Duration searchDebounce;

  List<ShareRecipient> _recent = <ShareRecipient>[];
  List<ShareRecipient> _phonebook = <ShareRecipient>[];
  String _query = '';
  bool _isRecentExpanded = false;
  bool _isLoading = false;
  bool _isInitialized = false;
  int _recentFetchGeneration = 0;
  Timer? _debounce;

  String get query => _query;
  bool get isRecentExpanded => _isRecentExpanded;
  bool get isLoading => _isLoading;
  bool get isInitialized => _isInitialized;

  /// Typed query that is not yet long enough to search — see [CommwizSearch].
  ///
  /// The picker shows [CommwizSearch.tooShortMessage] instead of idle lists.
  bool get isQueryTooShort =>
      _query.trim().isNotEmpty && _query.trim().length < minQueryLengthForRemoteSearch;

  /// Recent rows to render.
  ///
  /// Idle and 1–3 character queries show the last idle / search payload as
  /// stored in [_recent]. Remote filtering starts at
  /// [minQueryLengthForRemoteSearch].
  List<ShareRecipient> get allRecent {
    return List<ShareRecipient>.unmodifiable(_recent);
  }

  List<ShareRecipient> get visibleRecent {
    final List<ShareRecipient> filtered = allRecent;
    if (_isRecentExpanded || filtered.length <= collapsedRecentCount) {
      return filtered;
    }
    return filtered.take(collapsedRecentCount).toList(growable: false);
  }

  bool get canToggleRecent {
    return allRecent.length > collapsedRecentCount;
  }

  List<ShareRecipient> get filteredPhonebook {
    if (!isSearching) {
      return List<ShareRecipient>.unmodifiable(_phonebook);
    }
    return List<ShareRecipient>.unmodifiable(_filterLocally(_phonebook, _query));
  }

  bool get isRecentEmpty => allRecent.isEmpty;
  bool get isPhonebookEmpty => filteredPhonebook.isEmpty;

  /// Query is long enough that recent search has run.
  bool get isSearching => _query.trim().length >= minQueryLengthForRemoteSearch;

  /// Search ran and neither Recent nor Phonebook has a hit.
  ///
  /// Figma `4267:58784` — a single "No results found." + Add CTA, not the
  /// idle section headers.
  bool get hasNoSearchResults {
    if (!isSearching) return false;
    if (!isRecentEmpty) return false;
    if (showPhonebook && !isPhonebookEmpty) return false;
    return true;
  }

  /// Loads recent and phonebook together (tests / when permission is already
  /// handled).
  Future<void> init() async {
    _isLoading = true;
    notifyListeners();

    try {
      final List<List<ShareRecipient>> results = await Future.wait<List<ShareRecipient>>([
        _recentRepository.fetch(),
        _deviceContactsRepository.fetch(),
      ]);
      _recent = results[0];
      _phonebook = results[1];
    } catch (e, stackTrace) {
      _recent = <ShareRecipient>[];
      _phonebook = <ShareRecipient>[];
      reportCommwizFailure('selectRecipientInit', e, stackTrace);
    } finally {
      _isLoading = false;
      _isInitialized = true;
      notifyListeners();
    }
  }

  /// Idle fetch, or the current search when [isSearching].
  ///
  /// Select Recipient remounts on Add / Confirm. A query-less fetch here
  /// would replace search hits with the full recent list.
  Future<void> loadRecent() async {
    final int generation = ++_recentFetchGeneration;
    _isLoading = true;
    notifyListeners();
    try {
      final List<ShareRecipient> recent = await _recentRepository.fetch(query: _activeRemoteQuery);
      if (generation != _recentFetchGeneration) return;
      _recent = recent;
    } catch (e, stackTrace) {
      if (generation != _recentFetchGeneration) return;
      _recent = <ShareRecipient>[];
      reportCommwizFailure('loadRecent', e, stackTrace);
    } finally {
      if (generation == _recentFetchGeneration) {
        _isLoading = false;
        _isInitialized = true;
        notifyListeners();
      }
    }
  }

  /// Server `search` param, or null when the field is idle / too short.
  String? get _activeRemoteQuery {
    final String trimmed = _query.trim();
    if (trimmed.length < minQueryLengthForRemoteSearch) return null;
    return trimmed;
  }

  Future<void> loadPhonebook() async {
    if (!showPhonebook) {
      _phonebook = <ShareRecipient>[];
      _isInitialized = true;
      notifyListeners();
      return;
    }
    try {
      final List<ShareRecipient> contacts = await _deviceContactsRepository.fetch();
      _phonebook = contacts;
    } catch (e, stackTrace) {
      _phonebook = <ShareRecipient>[];
      reportCommwizFailure('loadPhonebook', e, stackTrace);
    }
    _isInitialized = true;
    notifyListeners();
  }

  void onQueryChanged(String value) {
    final bool wasSearching = isSearching;
    _query = value;
    notifyListeners();

    _debounce?.cancel();
    final String trimmed = value.trim();
    if (trimmed.length < minQueryLengthForRemoteSearch) {
      // Stay on idle lists until 4+ characters. Restore idle recents
      // after a real search (or when the field is cleared).
      if (wasSearching || trimmed.isEmpty) {
        unawaited(_reloadRecent());
      }
      return;
    }

    _debounce = Timer(searchDebounce, () {
      unawaited(_searchRecent(trimmed));
    });
  }

  void toggleRecentExpanded() {
    if (!canToggleRecent) return;
    _isRecentExpanded = !_isRecentExpanded;
    notifyListeners();
  }

  Future<void> _reloadRecent() async {
    final int generation = ++_recentFetchGeneration;
    _isLoading = true;
    notifyListeners();
    try {
      final List<ShareRecipient> recent = await _recentRepository.fetch();
      if (generation != _recentFetchGeneration) return;
      _recent = recent;
    } catch (e, stackTrace) {
      if (generation != _recentFetchGeneration) return;
      _recent = <ShareRecipient>[];
      reportCommwizFailure('reloadRecent', e, stackTrace);
    } finally {
      if (generation == _recentFetchGeneration) {
        _isLoading = false;
        notifyListeners();
      }
    }
  }

  Future<void> _searchRecent(String query) async {
    final int generation = ++_recentFetchGeneration;
    _isLoading = true;
    notifyListeners();
    try {
      final List<ShareRecipient> recent = await _recentRepository.fetch(query: query);
      if (generation != _recentFetchGeneration) return;
      _recent = recent;
      _isRecentExpanded = true;
    } catch (e, stackTrace) {
      if (generation != _recentFetchGeneration) return;
      _recent = <ShareRecipient>[];
      _isRecentExpanded = true;
      reportCommwizFailure('searchRecent', e, stackTrace);
    } finally {
      if (generation == _recentFetchGeneration) {
        _isLoading = false;
        _isInitialized = true;
        notifyListeners();
      }
    }
  }

  List<ShareRecipient> _filterLocally(
    List<ShareRecipient> source,
    String query,
  ) {
    final String trimmed = query.trim().toLowerCase();
    if (trimmed.isEmpty) return source;
    return source
        .where(
          (ShareRecipient r) =>
              r.name.toLowerCase().contains(trimmed) ||
              r.phoneNumber.toLowerCase().contains(trimmed),
        )
        .toList(growable: false);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }
}
