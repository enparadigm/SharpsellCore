import 'package:flutter_test/flutter_test.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_recipient.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/repositories/select_recipient/device_contacts_repository.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/repositories/select_recipient/recent_recipients_repository.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/view_models/select_recipient/select_recipient_view_model.dart';

class _CountingRecentRepository implements RecentRecipientsRepository {
  _CountingRecentRepository(this.seed);

  final List<ShareRecipient> seed;
  int fetchCount = 0;
  String? lastQuery;

  @override
  Future<List<ShareRecipient>> fetch({String? query}) async {
    fetchCount++;
    lastQuery = query;
    final String trimmed = (query ?? '').trim().toLowerCase();
    if (trimmed.isEmpty) return List<ShareRecipient>.from(seed);
    return seed
        .where(
          (ShareRecipient r) =>
              r.name.toLowerCase().contains(trimmed) ||
              r.phoneNumber.toLowerCase().contains(trimmed),
        )
        .toList(growable: false);
  }
}

void main() {
  const List<ShareRecipient> recentSeed = <ShareRecipient>[
    ShareRecipient(
      name: 'Eleanor Pena',
      phoneNumber: '+91 9039081135',
      source: ShareRecipientSource.recent,
    ),
    ShareRecipient(
      name: 'Jerome Bell',
      phoneNumber: '+91 1111111111',
      source: ShareRecipientSource.recent,
    ),
    ShareRecipient(
      name: 'Devon Lane',
      phoneNumber: '+91 2222222222',
      source: ShareRecipientSource.recent,
    ),
    ShareRecipient(
      name: 'Marvin McKinney',
      phoneNumber: '+91 3333333333',
      source: ShareRecipientSource.recent,
    ),
    ShareRecipient(
      name: 'Kristin Watson',
      phoneNumber: '+91 4444444444',
      source: ShareRecipientSource.recent,
    ),
    ShareRecipient(
      name: 'Cody Fisher',
      phoneNumber: '+91 5555555555',
      source: ShareRecipientSource.recent,
    ),
  ];

  const List<ShareRecipient> phonebookSeed = <ShareRecipient>[
    ShareRecipient(
      name: 'Ananya Sharma',
      phoneNumber: '+91-7042198356',
      source: ShareRecipientSource.phonebook,
    ),
    ShareRecipient(
      name: 'Eleanor Bora',
      phoneNumber: '+91 9582324621',
      source: ShareRecipientSource.phonebook,
    ),
  ];

  late _CountingRecentRepository recentRepo;
  late FakeDeviceContactsRepository phonebookRepo;
  late SelectRecipientViewModel vm;

  setUp(() {
    recentRepo = _CountingRecentRepository(recentSeed);
    phonebookRepo = FakeDeviceContactsRepository(contacts: phonebookSeed);
    vm = SelectRecipientViewModel(
      recentRecipientsRepository: recentRepo,
      deviceContactsRepository: phonebookRepo,
      collapsedRecentCount: 5,
      searchDebounce: Duration.zero,
    );
  });

  tearDown(() {
    vm.dispose();
  });

  test('init loads recent and phonebook', () async {
    await vm.init();

    expect(vm.isInitialized, isTrue);
    expect(vm.isLoading, isFalse);
    expect(vm.allRecent, hasLength(6));
    expect(vm.filteredPhonebook, hasLength(2));
    expect(recentRepo.fetchCount, 1);
  });

  test('collapsed recent shows prefix until expanded', () async {
    await vm.init();

    expect(vm.canToggleRecent, isTrue);
    expect(vm.visibleRecent, hasLength(5));
    expect(vm.isRecentExpanded, isFalse);

    vm.toggleRecentExpanded();
    expect(vm.isRecentExpanded, isTrue);
    expect(vm.visibleRecent, hasLength(6));

    vm.toggleRecentExpanded();
    expect(vm.isRecentExpanded, isFalse);
    expect(vm.visibleRecent, hasLength(5));
  });

  test('query under min length keeps idle lists and does not search', () async {
    await vm.init();
    final int afterInit = recentRepo.fetchCount;

    vm.onQueryChanged('E');
    await Future<void>.delayed(Duration.zero);

    expect(vm.isQueryTooShort, isTrue);
    expect(vm.isSearching, isFalse);
    expect(recentRepo.fetchCount, afterInit);
    expect(vm.allRecent, hasLength(6));
    expect(vm.filteredPhonebook, hasLength(2));
  });

  test('shortening below min length restores idle recents', () async {
    await vm.init();
    vm.onQueryChanged('Elea');
    await Future<void>.delayed(Duration.zero);
    expect(recentRepo.lastQuery, 'Elea');
    expect(vm.allRecent, hasLength(1));

    vm.onQueryChanged('Ele');
    await Future<void>.delayed(Duration.zero);

    expect(vm.isSearching, isFalse);
    expect(recentRepo.lastQuery, isNull);
    expect(vm.allRecent, hasLength(6));
  });

  test('query of min length triggers remote recent search', () async {
    await vm.init();
    final int afterInit = recentRepo.fetchCount;

    vm.onQueryChanged('Elea');
    await Future<void>.delayed(Duration.zero);

    expect(vm.isQueryTooShort, isFalse);
    expect(recentRepo.fetchCount, afterInit + 1);
    expect(recentRepo.lastQuery, 'Elea');
    expect(vm.allRecent.map((e) => e.name), contains('Eleanor Pena'));
    expect(vm.isRecentExpanded, isTrue);
  });

  test('empty states when lists are empty', () async {
    recentRepo = _CountingRecentRepository(const <ShareRecipient>[]);
    phonebookRepo = FakeDeviceContactsRepository();
    vm = SelectRecipientViewModel(
      recentRecipientsRepository: recentRepo,
      deviceContactsRepository: phonebookRepo,
      searchDebounce: Duration.zero,
    );

    await vm.init();

    expect(vm.isRecentEmpty, isTrue);
    expect(vm.isPhonebookEmpty, isTrue);
    expect(vm.hasNoSearchResults, isFalse);

    vm.onQueryChanged('zzzz');
    await Future<void>.delayed(Duration.zero);

    expect(vm.isSearching, isTrue);
    expect(vm.hasNoSearchResults, isTrue);
  });

  test('loadRecent while searching keeps the remote search, not idle recents', () async {
    await vm.init();
    vm.onQueryChanged('Elea');
    await Future<void>.delayed(Duration.zero);
    expect(vm.allRecent, hasLength(1));
    expect(recentRepo.lastQuery, 'Elea');

    await vm.loadRecent();

    expect(recentRepo.lastQuery, 'Elea');
    expect(vm.allRecent.map((ShareRecipient r) => r.name), <String>['Eleanor Pena']);
    expect(vm.isSearching, isTrue);
    expect(vm.hasNoSearchResults, isFalse);
  });

  test('loadRecent after a miss keeps the empty search state', () async {
    await vm.init();
    vm.onQueryChanged('zzzz');
    await Future<void>.delayed(Duration.zero);
    expect(vm.hasNoSearchResults, isTrue);

    await vm.loadRecent();

    expect(recentRepo.lastQuery, 'zzzz');
    expect(vm.isSearching, isTrue);
    expect(vm.hasNoSearchResults, isTrue);
    expect(vm.isRecentEmpty, isTrue);
  });

  test('loadRecent failure leaves an empty recent list', () async {
    vm = SelectRecipientViewModel(
      recentRecipientsRepository: _ThrowingRecentRepository(),
      deviceContactsRepository: phonebookRepo,
      searchDebounce: Duration.zero,
    );

    await vm.loadRecent();

    expect(vm.isInitialized, isTrue);
    expect(vm.isLoading, isFalse);
    expect(vm.isRecentEmpty, isTrue);
  });
}

class _ThrowingRecentRepository implements RecentRecipientsRepository {
  @override
  Future<List<ShareRecipient>> fetch({String? query}) {
    return Future<List<ShareRecipient>>.error(Exception('network'));
  }
}
