import 'package:flutter_test/flutter_test.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/share_config_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_recipient.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/repositories/recipient_details/share_recipient_lookup_repository.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/view_models/recipient_details/recipient_details_view_model.dart';

void main() {
  group('RecipientDetailsViewModel', () {
    late StubShareRecipientLookupRepository lookup;
    late RecipientDetailsViewModel vm;

    setUp(() {
      lookup = StubShareRecipientLookupRepository(
        byPhone: {
          '+919039081135': const ShareRecipient(
            name: 'Arun Subramanian',
            phoneNumber: '+919039081135',
            source: ShareRecipientSource.recent,
            consentLevel: 2,
            isConversationExistForSeller: true,
          ),
        },
      );
      vm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(),
      );
    });

    tearDown(() {
      vm.dispose();
    });

    test('resolve with existing phone enters confirm mode', () async {
      await vm.resolve(
        selected: const ShareRecipient(
          name: 'Local Name',
          phoneNumber: '+919039081135',
          source: ShareRecipientSource.recent,
        ),
      );

      expect(vm.isAddMode, isFalse);
      expect(vm.isLookingUp, isFalse);
      expect(vm.name, 'Arun Subramanian');
      expect(vm.phone, '+919039081135');
      expect(vm.canContinue, isTrue);
      expect(vm.title, 'Confirm Recipient');
    });

    test('phonebook selection fills name when seller has no conversation', () async {
      lookup = StubShareRecipientLookupRepository(
        byPhone: {
          '7483445399': const ShareRecipient(
            name: 'Existing Name',
            phoneNumber: '7483445399',
            source: ShareRecipientSource.recent,
            isConversationExistForSeller: false,
          ),
        },
      );
      vm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(),
      );

      await vm.resolve(
        selected: const ShareRecipient(
          name: 'Local Name',
          phoneNumber: '7483445399',
          source: ShareRecipientSource.phonebook,
        ),
      );

      expect(vm.isAddMode, isTrue);
      expect(vm.name, 'Local Name');
      expect(vm.phone, '7483445399');
      expect(vm.title, 'Add New Recipient');
      expect(vm.resolvedRecipient, isNull);
    });

    test('non-phonebook selection leaves name empty when seller has no conversation', () async {
      lookup = StubShareRecipientLookupRepository(
        byPhone: {
          '7483445399': const ShareRecipient(
            name: 'Existing Name',
            phoneNumber: '7483445399',
            source: ShareRecipientSource.recent,
            isConversationExistForSeller: false,
          ),
        },
      );
      vm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(),
      );

      await vm.resolve(
        selected: const ShareRecipient(
          name: 'Local Name',
          phoneNumber: '7483445399',
          source: ShareRecipientSource.recent,
        ),
      );

      expect(vm.isAddMode, isTrue);
      expect(vm.name, isEmpty);
      expect(vm.phone, '7483445399');
      expect(vm.title, 'Add New Recipient');
    });

    test('shouldConfirmWithoutSellerConversation follows source_key', () {
      expect(
        RecipientDetailsViewModel.evaluateShouldConfirmWithoutSellerConversation(
          recipientSourceKey: 'manual',
        ),
        isFalse,
      );
      expect(
        RecipientDetailsViewModel.evaluateShouldConfirmWithoutSellerConversation(
          recipientSourceKey: '',
          entrySourceKey: 'manual',
        ),
        isFalse,
      );
      expect(
        RecipientDetailsViewModel.evaluateShouldConfirmWithoutSellerConversation(
          recipientSourceKey: 'lms',
        ),
        isTrue,
      );
      expect(
        RecipientDetailsViewModel.evaluateShouldConfirmWithoutSellerConversation(
          entrySourceKey: 'lms',
        ),
        isTrue,
      );
      expect(
        RecipientDetailsViewModel.evaluateShouldConfirmWithoutSellerConversation(
          recipientSourceKey: 'manual',
          entrySourceKey: 'lms',
        ),
        isFalse,
      );
    });

    test('resolve with unknown phone enters add mode', () async {
      await vm.resolve(seedPhone: '+911111111111');

      expect(vm.isAddMode, isTrue);
      expect(vm.phone, '+911111111111');
      expect(vm.title, 'Add New Recipient');
      expect(vm.canContinue, isFalse);
    });

    test('forceLockedConfirm keeps confirm when lookup returns null', () async {
      await vm.resolve(
        selected: const ShareRecipient(
          name: 'Dev',
          phoneNumber: '+911111111111',
          source: ShareRecipientSource.manual,
          sourceType: 'lms',
        ),
        forceLockedConfirm: true,
      );

      expect(vm.isAddMode, isFalse);
      expect(vm.phone, '+911111111111');
      expect(vm.name, 'Dev');
      expect(vm.title, 'Confirm Recipient');
    });

    test('no seller conversation + manual source_key opens add', () async {
      lookup = StubShareRecipientLookupRepository(
        byPhone: {
          '+919039081135': const ShareRecipient(
            name: 'Arun Subramanian',
            phoneNumber: '+919039081135',
            source: ShareRecipientSource.recent,
            sourceType: 'manual',
            isConversationExistForSeller: false,
          ),
        },
      );
      vm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(),
      );

      await vm.resolve(
        selected: const ShareRecipient(
          name: 'Typed Name',
          phoneNumber: '+919039081135',
          source: ShareRecipientSource.manual,
          sourceType: 'manual',
        ),
        forceLockedConfirm: true,
        entrySourceKey: 'manual',
      );

      expect(vm.isAddMode, isTrue);
      expect(vm.name, isEmpty);
      expect(vm.phone, '+919039081135');
      expect(vm.title, 'Add New Recipient');
    });

    test('no seller conversation + LMS source_key confirms with source name and number', () async {
      lookup = StubShareRecipientLookupRepository(
        byPhone: {
          '+919039081135': const ShareRecipient(
            name: 'Arun Subramanian',
            phoneNumber: '+919039081135',
            source: ShareRecipientSource.recent,
            sourceType: 'lms',
            isConversationExistForSeller: false,
          ),
        },
      );
      vm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(),
      );

      await vm.resolve(
        selected: const ShareRecipient(
          name: 'LMS Name',
          phoneNumber: '+919039081135',
          source: ShareRecipientSource.manual,
          sourceType: 'lms',
        ),
        forceLockedConfirm: true,
        entrySourceKey: 'lms',
      );

      expect(vm.isAddMode, isFalse);
      expect(vm.name, 'LMS Name');
      expect(vm.phone, '+919039081135');
      expect(vm.originalAliasName, isEmpty);
      expect(vm.title, 'Confirm Recipient');
    });

    test('no seller conversation + LMS source keeps name empty when source omitted it', () async {
      lookup = StubShareRecipientLookupRepository(
        byPhone: {
          '+919039081135': const ShareRecipient(
            name: 'Arun Subramanian',
            phoneNumber: '+919039081135',
            source: ShareRecipientSource.recent,
            sourceType: 'lms',
            isConversationExistForSeller: false,
          ),
        },
      );
      vm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(),
      );

      await vm.resolve(
        selected: const ShareRecipient(
          name: '',
          phoneNumber: '+919039081135',
          source: ShareRecipientSource.manual,
          sourceType: 'lms',
        ),
        forceLockedConfirm: true,
        entrySourceKey: 'lms',
      );

      expect(vm.isAddMode, isFalse);
      expect(vm.name, isEmpty);
      expect(vm.phone, '+919039081135');
      expect(vm.title, 'Confirm Recipient');
    });

    test('no seller conversation + LMS name respects alias_editable false', () async {
      lookup = StubShareRecipientLookupRepository(
        byPhone: {
          '+919039081135': const ShareRecipient(
            name: 'Arun Subramanian',
            phoneNumber: '+919039081135',
            source: ShareRecipientSource.recent,
            sourceType: 'lms',
            isConversationExistForSeller: false,
          ),
        },
      );
      vm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(
          externalSources: const <CommwizExternalSource>[
            CommwizExternalSource(sourceKey: 'lms', aliasEditable: false),
          ],
        ),
      );

      await vm.resolve(
        selected: const ShareRecipient(
          name: 'LMS Name',
          phoneNumber: '+919039081135',
          source: ShareRecipientSource.manual,
          sourceType: 'lms',
        ),
        forceLockedConfirm: true,
        entrySourceKey: 'lms',
      );

      expect(vm.isAddMode, isFalse);
      expect(vm.name, 'LMS Name');
      expect(vm.isNameAliasEditable, isFalse);
      vm.onNameChanged('Typed Over Source');
      expect(vm.name, 'LMS Name');
    });

    test('no seller conversation uses entry source_key when lookup omits it', () async {
      lookup = StubShareRecipientLookupRepository(
        byPhone: {
          '+919039081135': const ShareRecipient(
            name: 'Arun Subramanian',
            phoneNumber: '+919039081135',
            source: ShareRecipientSource.recent,
            isConversationExistForSeller: false,
          ),
        },
      );
      vm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(),
      );

      await vm.resolve(
        selected: const ShareRecipient(
          name: 'LMS Name',
          phoneNumber: '+919039081135',
          source: ShareRecipientSource.manual,
          sourceType: 'lms',
        ),
        forceLockedConfirm: true,
        entrySourceKey: 'lms',
      );

      expect(vm.isAddMode, isFalse);
      expect(vm.name, 'LMS Name');
      expect(vm.phone, '+919039081135');
      expect(vm.title, 'Confirm Recipient');
    });

    test('source-sent name fills confirm and is treated as a name change', () async {
      await vm.resolve(
        selected: const ShareRecipient(
          name: 'LMS Name',
          phoneNumber: '+919039081135',
          source: ShareRecipientSource.manual,
          sourceType: 'lms',
        ),
        forceLockedConfirm: true,
        entrySourceKey: 'lms',
      );

      expect(vm.isAddMode, isFalse);
      expect(vm.name, 'LMS Name');
      expect(vm.originalAliasName, 'Arun Subramanian');
      expect(vm.isNameChanged, isTrue);
      expect(vm.isNameAliasEditable, isTrue);
      expect(
        vm.nameAliasChangeHint,
        'Updating this name will change how <b>Arun Subramanian</b> appears '
        'in your conversation list.',
      );
      expect(vm.toRecipient().name, 'LMS Name');
    });

    test('source-sent name stays filled when alias_editable is false', () async {
      vm.dispose();
      vm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(
          externalSources: const <CommwizExternalSource>[
            CommwizExternalSource(sourceKey: 'lms', aliasEditable: false),
          ],
        ),
      );

      await vm.resolve(
        selected: const ShareRecipient(
          name: 'LMS Name',
          phoneNumber: '+919039081135',
          source: ShareRecipientSource.manual,
          sourceType: 'lms',
        ),
        forceLockedConfirm: true,
        entrySourceKey: 'lms',
      );

      expect(vm.name, 'LMS Name');
      expect(vm.originalAliasName, 'Arun Subramanian');
      expect(vm.isNameAliasEditable, isFalse);
      expect(vm.nameAliasChangeHint, RecipientDetailsViewModel.nameAliasLockedHint);
      vm.onNameChanged('Typed Over Source');
      expect(vm.name, 'LMS Name');
    });

    test('lookup miss with manual source_key opens add', () async {
      await vm.resolve(
        selected: const ShareRecipient(
          name: 'Dev',
          phoneNumber: '+911111111111',
          source: ShareRecipientSource.manual,
          sourceType: 'manual',
        ),
        forceLockedConfirm: true,
        entrySourceKey: 'manual',
      );

      expect(vm.isAddMode, isTrue);
      expect(vm.phone, '+911111111111');
      expect(vm.name, 'Dev');
      expect(vm.title, 'Add New Recipient');
    });

    test('empty name stays empty and is never replaced with the phone', () async {
      await vm.resolve(
        selected: const ShareRecipient(
          name: '',
          phoneNumber: '+911111111111',
          source: ShareRecipientSource.manual,
          sourceType: 'lms',
        ),
        forceLockedConfirm: true,
      );

      expect(vm.isAddMode, isFalse);
      expect(vm.phone, '+911111111111');
      expect(vm.name, isEmpty);
    });

    test('resolve with empty phone skips lookup and opens add', () async {
      await vm.resolve();

      expect(vm.isAddMode, isTrue);
      expect(vm.phone, isEmpty);
      expect(vm.isLookingUp, isFalse);
    });

    test('loadForConfirm prefills and enables continue when valid', () {
      vm.loadForConfirm(
        const ShareRecipient(
          name: 'Arun Subramanian',
          phoneNumber: '+91 9039081135',
          source: ShareRecipientSource.recent,
        ),
      );

      expect(vm.isAddMode, isFalse);
      expect(vm.phone, '+91 9039081135');
      expect(vm.name, 'Arun Subramanian');
      expect(vm.maskedPhone, '+91 9039081135');
      expect(vm.canContinue, isTrue);
    });

    test('confirm name alias hint uses recipient API name, not typed name', () {
      vm.loadForConfirm(
        const ShareRecipient(
          name: 'Arun Subramanian',
          phoneNumber: '+91 9039081135',
          source: ShareRecipientSource.recent,
        ),
      );

      expect(vm.nameAliasChangeHint, isEmpty);

      vm.onNameChanged('Edited Locally');
      expect(vm.isNameChanged, isTrue);
      expect(
        vm.nameAliasChangeHint,
        'Updating this name will change how <b>Arun Subramanian</b> appears '
        'in your conversation list.',
      );
    });

    test('alias_editable false locks confirm name for that source', () {
      final CommwizShareConfigData config = CommwizShareConfigData(
        externalSources: const <CommwizExternalSource>[
          CommwizExternalSource(
            sourceKey: 'lms',
            aliasEditable: false,
          ),
          CommwizExternalSource(
            sourceKey: 'manual',
            aliasEditable: true,
          ),
        ],
      );

      expect(
        RecipientDetailsViewModel.evaluateIsNameAliasEditable(
          isAddMode: false,
          sourceType: 'lms',
          shareConfig: config,
          sentName: 'Arun',
        ),
        isFalse,
      );
      expect(
        RecipientDetailsViewModel.evaluateIsNameAliasEditable(
          isAddMode: false,
          sourceType: 'lms',
          shareConfig: config,
          sentName: '',
        ),
        isTrue,
      );
      expect(
        RecipientDetailsViewModel.evaluateIsNameAliasEditable(
          isAddMode: false,
          sourceType: 'manual',
          shareConfig: config,
          sentName: 'Arun',
        ),
        isTrue,
      );
      expect(
        RecipientDetailsViewModel.evaluateIsNameAliasEditable(
          isAddMode: true,
          sourceType: 'lms',
          shareConfig: config,
          sentName: 'Arun',
        ),
        isTrue,
      );
      expect(
        RecipientDetailsViewModel.evaluateIsNameAliasEditable(
          isAddMode: false,
          sourceType: 'unknown',
          shareConfig: config,
          sentName: 'Arun',
        ),
        isTrue,
      );
      expect(
        RecipientDetailsViewModel.buildNameAliasChangeHint(
          isAddMode: false,
          isNameAliasEditable: false,
          name: 'Arun',
        ),
        RecipientDetailsViewModel.nameAliasLockedHint,
      );
      expect(
        RecipientDetailsViewModel.buildNameAliasChangeHint(
          isAddMode: false,
          isNameAliasEditable: false,
          name: '',
        ),
        isEmpty,
      );
      expect(
        RecipientDetailsViewModel.buildNameAliasChangeHint(
          isAddMode: false,
          isNameAliasEditable: true,
          name: 'Arun',
          isNameChanged: true,
        ),
        'Updating this name will change how <b>Arun</b> appears '
        'in your conversation list.',
      );
      expect(
        RecipientDetailsViewModel.buildNameAliasChangeHint(
          isAddMode: false,
          isNameAliasEditable: true,
          name: 'Arun',
        ),
        isEmpty,
      );
      expect(
        RecipientDetailsViewModel.buildNameAliasChangeHint(
          isAddMode: true,
          isNameAliasEditable: false,
          name: 'Arun',
        ),
        isEmpty,
      );

      final RecipientDetailsViewModel lockedVm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: config,
      );
      lockedVm.loadForConfirm(
        const ShareRecipient(
          name: 'Arun',
          phoneNumber: '+919039081135',
          source: ShareRecipientSource.recent,
          sourceType: 'lms',
        ),
      );
      // No entry source → manual (alias_editable true in this config).
      expect(lockedVm.isNameAliasEditable, isTrue);
      lockedVm.dispose();

      final RecipientDetailsViewModel emptyNameVm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: config,
      );
      emptyNameVm.loadForConfirm(
        const ShareRecipient(
          name: '',
          phoneNumber: '+919039081135',
          source: ShareRecipientSource.recent,
          sourceType: 'lms',
        ),
      );
      expect(emptyNameVm.isNameAliasEditable, isTrue);
      expect(emptyNameVm.nameAliasChangeHint, isEmpty);
      emptyNameVm.onNameChanged('Dev');
      expect(emptyNameVm.name, 'Dev');
      emptyNameVm.dispose();
    });

    test('alias lock uses share entry source unless entry is manual', () async {
      vm.dispose();
      lookup = StubShareRecipientLookupRepository(
        byPhone: {
          '+919039081135': const ShareRecipient(
            name: 'Sana',
            phoneNumber: '+919039081135',
            source: ShareRecipientSource.recent,
            sourceType: 'conversation',
            isConversationExistForSeller: true,
          ),
        },
      );
      vm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(
          externalSources: const <CommwizExternalSource>[
            CommwizExternalSource(sourceKey: 'lms', aliasEditable: false),
            CommwizExternalSource(sourceKey: 'manual', aliasEditable: false),
            CommwizExternalSource(sourceKey: 'conversation', aliasEditable: true),
          ],
        ),
      );

      await vm.resolve(
        selected: const ShareRecipient(
          name: 'Sana',
          phoneNumber: '+919039081135',
          source: ShareRecipientSource.manual,
          sourceType: 'lms',
        ),
        entrySourceKey: 'lms',
      );
      expect(vm.isAddMode, isFalse);
      expect(vm.isNameAliasEditable, isFalse);

      await vm.resolve(
        selected: const ShareRecipient(
          name: 'Sana',
          phoneNumber: '+919039081135',
          source: ShareRecipientSource.recent,
          sourceType: 'conversation',
        ),
        entrySourceKey: 'manual',
      );
      expect(vm.isNameAliasEditable, isTrue);

      await vm.resolve(
        selected: const ShareRecipient(
          name: 'Sana',
          phoneNumber: '+919039081135',
          source: ShareRecipientSource.recent,
          sourceType: 'conversation',
        ),
      );
      expect(vm.isNameAliasEditable, isTrue);
    });

    test('add mode becomes continuable when fields are valid', () async {
      vm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(),
        existingLookupDebounce: Duration.zero,
      );
      vm.loadForAdd();
      vm.onPhoneChanged('+918888888888');
      vm.onNameChanged('Arun');
      expect(vm.isLiveLookingUp, isTrue);
      expect(vm.canContinue, isFalse);

      await _flushLiveLookup();

      expect(vm.isAddMode, isTrue);
      expect(vm.isLiveLookingUp, isFalse);
      expect(vm.canContinue, isTrue);
    });

    test('nameError shows max length message when name exceeds 80', () {
      vm.loadForAdd();
      vm.onPhoneChanged('+919039081135');
      vm.onNameChanged('A' * 80);
      expect(vm.nameError, isNull);
      expect(vm.isNameValid, isTrue);

      vm.onNameChanged('A' * 81);
      expect(vm.nameError, 'Maximum 80 characters allowed.');
      expect(vm.isNameValid, isFalse);
      expect(vm.canContinue, isFalse);
    });

    test('phonebook selection keeps phonebook source on confirm', () async {
      await vm.resolve(
        selected: const ShareRecipient(
          name: 'Contact',
          phoneNumber: '+919039081135',
          source: ShareRecipientSource.phonebook,
        ),
      );

      expect(vm.isAddMode, isFalse);
      expect(vm.resolvedRecipient?.source, ShareRecipientSource.phonebook);
      expect(vm.maskedPhone, '+919039081135');
      expect(vm.displayPhone, '+919039081135');
    });

    test('recent with full phone looks up and keeps actual number', () async {
      lookup = StubShareRecipientLookupRepository(
        byPhone: {
          '7405364794': const ShareRecipient(
            name: 'Soham',
            phoneNumber: '7405364794',
            maskedPhoneNumber: '7405******',
            source: ShareRecipientSource.recent,
            countryCode: '91',
            consentLevel: 0,
            isConversationExistForSeller: true,
          ),
        },
      );
      vm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(),
      );

      await vm.resolve(
        selected: const ShareRecipient(
          id: 'c1',
          name: 'Soham',
          phoneNumber: '7405364794',
          source: ShareRecipientSource.recent,
          countryCode: '91',
          consentLevel: 0,
        ),
      );

      expect(vm.isAddMode, isFalse);
      // Actual number retained for APIs / continue.
      expect(vm.phone, '7405364794');
      expect(vm.maskedPhone, '7405******');
    });

    test('toRecipient keeps isFreeformWindowOpen from lookup', () async {
      lookup = StubShareRecipientLookupRepository(
        byPhone: {
          '+919039081135': const ShareRecipient(
            name: 'Arun Subramanian',
            phoneNumber: '+919039081135',
            source: ShareRecipientSource.recent,
            consentLevel: 2,
            isFreeformWindowOpen: true,
            isConversationExistForSeller: true,
          ),
        },
      );
      vm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(),
      );

      await vm.resolve(
        selected: const ShareRecipient(
          name: 'Local Name',
          phoneNumber: '+919039081135',
          source: ShareRecipientSource.recent,
        ),
      );

      expect(vm.toRecipient().isFreeformWindowOpen, isTrue);
    });

    test('toRecipient keeps recent isFreeformWindowOpen when lookup omits it', () async {
      lookup = StubShareRecipientLookupRepository(
        byPhone: {
          '+919039081135': const ShareRecipient(
            name: 'Arun Subramanian',
            phoneNumber: '+919039081135',
            source: ShareRecipientSource.recent,
            consentLevel: 2,
            isConversationExistForSeller: true,
          ),
        },
      );
      vm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(),
      );

      await vm.resolve(
        selected: const ShareRecipient(
          name: 'Local Name',
          phoneNumber: '+919039081135',
          source: ShareRecipientSource.recent,
          isFreeformWindowOpen: true,
        ),
      );

      expect(vm.toRecipient().isFreeformWindowOpen, isTrue);
    });

    test('server-masked recent skips lookup and does not call API', () async {
      await vm.resolve(
        selected: const ShareRecipient(
          id: 'c1',
          name: 'Soham',
          phoneNumber: '7405******',
          source: ShareRecipientSource.recent,
          countryCode: '91',
          consentLevel: 0,
        ),
      );

      expect(vm.isAddMode, isFalse);
      expect(vm.isLookingUp, isFalse);
      expect(vm.phone, '7405******');
      expect(vm.maskedPhone, '7405******');
      expect(vm.canContinue, isTrue);
    });

    test('masked recent keeps isFreeformWindowOpen from the selected row', () async {
      await vm.resolve(
        selected: const ShareRecipient(
          id: 'c1',
          name: 'Soham',
          phoneNumber: '7405******',
          source: ShareRecipientSource.recent,
          countryCode: '91',
          consentLevel: 0,
          isFreeformWindowOpen: true,
        ),
      );

      expect(vm.toRecipient().isFreeformWindowOpen, isTrue);
    });

    test('seller consent checkbox blocks continue until checked', () {
      final RecipientDetailsViewModel consentVm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(consentFlag: 2),
      );

      consentVm.loadForConfirm(
        const ShareRecipient(
          name: 'Soham Pandya',
          phoneNumber: '7405364794',
          source: ShareRecipientSource.recent,
          countryCode: '91',
          consentLevel: 0,
        ),
      );

      expect(consentVm.showSellerConsentCheckbox, isTrue);
      expect(consentVm.consentGiven, isFalse);
      expect(consentVm.canContinue, isFalse);

      consentVm.onConsentChanged(true);
      expect(consentVm.canContinue, isTrue);

      consentVm.onConsentChanged(false);
      expect(consentVm.canContinue, isFalse);
      consentVm.dispose();
    });

    test('add mode hides L2 checkbox until recipient lookup settles', () {
      final RecipientDetailsViewModel consentVm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(consentFlag: 2),
        existingLookupDebounce: Duration.zero,
      );

      consentVm.loadForAdd();
      expect(consentVm.showSellerConsentCheckbox, isFalse);

      consentVm.onPhoneChanged('+918888888888');
      consentVm.onNameChanged('Arun');
      expect(consentVm.showSellerConsentCheckbox, isFalse);
      consentVm.dispose();
    });

    test('add mode L2 checkbox shows after lookup miss and requires consent', () async {
      final RecipientDetailsViewModel consentVm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(consentFlag: 2),
        existingLookupDebounce: Duration.zero,
      );

      consentVm.loadForAdd();
      consentVm.onPhoneChanged('+918888888888');
      consentVm.onNameChanged('Arun');
      await _flushLiveLookup();

      expect(consentVm.isAddMode, isTrue);
      expect(consentVm.showSellerConsentCheckbox, isTrue);
      expect(consentVm.canContinue, isFalse);

      consentVm.onConsentChanged(true);
      expect(consentVm.canContinue, isTrue);

      // Same flush Continue uses — must keep the tick and stay enabled.
      consentVm.onPhoneChanged('+918888888888');
      expect(consentVm.consentGiven, isTrue);
      expect(consentVm.showSellerConsentCheckbox, isTrue);
      expect(await consentVm.validateForContinue(), isTrue);
      consentVm.dispose();
    });

    test('add mode L2 checkbox shows when existing number never reached consent 2', () async {
      lookup = StubShareRecipientLookupRepository(
        byPhone: {
          '7483445399': const ShareRecipient(
            name: 'Existing Name',
            phoneNumber: '7483445399',
            source: ShareRecipientSource.recent,
            consentLevel: 1,
            isConversationExistForSeller: false,
          ),
        },
      );
      final RecipientDetailsViewModel consentVm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(consentFlag: 2),
        existingLookupDebounce: Duration.zero,
      );

      consentVm.loadForAdd();
      consentVm.onPhoneChanged('7483445399');
      await _flushLiveLookup();

      expect(consentVm.isAddMode, isTrue);
      expect(consentVm.showSellerConsentCheckbox, isTrue);
      consentVm.dispose();
    });

    test('resolve add with unknown seed shows L2 checkbox after lookup', () async {
      final RecipientDetailsViewModel consentVm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(consentFlag: 2),
      );

      await consentVm.resolve(seedPhone: '+918888888888');

      expect(consentVm.isAddMode, isTrue);
      expect(consentVm.showSellerConsentCheckbox, isTrue);
      consentVm.dispose();
    });

    test('add mode L2 checkbox hides when existing number already reached consent 2', () async {
      lookup = StubShareRecipientLookupRepository(
        byPhone: {
          '7483445399': const ShareRecipient(
            name: 'Existing Name',
            phoneNumber: '7483445399',
            source: ShareRecipientSource.recent,
            consentLevel: 2,
            isConversationExistForSeller: false,
          ),
        },
      );
      final RecipientDetailsViewModel consentVm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(consentFlag: 2),
        existingLookupDebounce: Duration.zero,
      );

      consentVm.loadForAdd();
      consentVm.onPhoneChanged('7483445399');
      consentVm.onNameChanged('Arun');
      await _flushLiveLookup();

      expect(consentVm.isAddMode, isTrue);
      expect(consentVm.showSellerConsentCheckbox, isFalse);
      expect(consentVm.canContinue, isTrue);
      consentVm.dispose();
    });

    test('hidden seller consent checkbox does not block continue', () {
      vm.loadForConfirm(
        const ShareRecipient(
          name: 'Arun Subramanian',
          phoneNumber: '+91 9039081135',
          source: ShareRecipientSource.recent,
          consentLevel: 2,
        ),
      );

      expect(vm.showSellerConsentCheckbox, isFalse);
      expect(vm.consentGiven, isFalse);
      expect(vm.canContinue, isTrue);
    });

    test('opted-out recipient disables continue', () {
      vm.loadForConfirm(
        const ShareRecipient(
          name: 'Opted Out',
          phoneNumber: '+919039081135',
          source: ShareRecipientSource.recent,
          consentLevel: -1,
        ),
      );

      expect(vm.isRecipientOptedOut, isTrue);
      expect(vm.canContinue, isFalse);
      expect(
        RecipientDetailsViewModel.evaluateShowSellerConsentCheckbox(
          recipientConsentLevel: -1,
          shareConfigConsentLevel: ShareConfigConsentLevel.sellerCleared,
        ),
        isFalse,
      );
    });

    test(
      'add mode opted-out lookup with no seller conversation shows banner and blocks continue',
      () async {
        lookup = StubShareRecipientLookupRepository(
          byPhone: {
            '9462603905': const ShareRecipient(
              name: '',
              phoneNumber: '9462603905',
              source: ShareRecipientSource.manual,
              consentLevel: -1,
              isConversationExistForSeller: false,
            ),
          },
        );
        final RecipientDetailsViewModel consentVm = RecipientDetailsViewModel(
          lookupRepository: lookup,
          shareConfig: CommwizShareConfigData(consentFlag: 2),
          existingLookupDebounce: Duration.zero,
        );

        await consentVm.resolve(seedPhone: '9462603905');

        expect(consentVm.isAddMode, isTrue);
        expect(consentVm.resolvedRecipient, isNull);
        expect(consentVm.isRecipientOptedOut, isTrue);
        expect(consentVm.showSellerConsentCheckbox, isFalse);
        expect(consentVm.canContinue, isFalse);
        consentVm.dispose();
      },
    );

    test('seller consent checkbox only for company L2 + recipient 0/1', () {
      expect(
        RecipientDetailsViewModel.evaluateShowSellerConsentCheckbox(
          recipientConsentLevel: 0,
          shareConfigConsentLevel: ShareConfigConsentLevel.sellerCleared,
        ),
        isTrue,
      );
      expect(
        RecipientDetailsViewModel.evaluateShowSellerConsentCheckbox(
          recipientConsentLevel: 1,
          shareConfigConsentLevel: ShareConfigConsentLevel.sellerCleared,
        ),
        isTrue,
      );
      expect(
        RecipientDetailsViewModel.evaluateShowSellerConsentCheckbox(
          recipientConsentLevel: 2,
          shareConfigConsentLevel: ShareConfigConsentLevel.sellerCleared,
        ),
        isFalse,
      );
      expect(
        RecipientDetailsViewModel.evaluateShowSellerConsentCheckbox(
          recipientConsentLevel: 0,
          shareConfigConsentLevel: ShareConfigConsentLevel.preClearedConsent,
        ),
        isFalse,
      );
      expect(
        RecipientDetailsViewModel.evaluateShowSellerConsentCheckbox(
          recipientConsentLevel: 0,
          shareConfigConsentLevel: ShareConfigConsentLevel.recipientCleared,
        ),
        isFalse,
      );
      // Unknown number after lookup (null) treated as notSet → show for L2.
      expect(
        RecipientDetailsViewModel.evaluateShowSellerConsentCheckbox(
          recipientConsentLevel: null,
          shareConfigConsentLevel: ShareConfigConsentLevel.sellerCleared,
        ),
        isTrue,
      );
      expect(
        RecipientDetailsViewModel.evaluateShowSellerConsentCheckbox(
          recipientConsentLevel: null,
          shareConfigConsentLevel: ShareConfigConsentLevel.preClearedConsent,
        ),
        isFalse,
      );
      expect(
        RecipientDetailsViewModel.evaluateShowSellerConsentCheckbox(
          recipientConsentLevel: null,
          shareConfigConsentLevel: ShareConfigConsentLevel.sellerCleared,
          recipientLookupSettled: false,
        ),
        isFalse,
      );
    });

    test('typed valid existing number switches add to confirm with API data', () async {
      vm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(),
        existingLookupDebounce: Duration.zero,
      );
      vm.loadForAdd();
      vm.onNameChanged('Typed Name');
      vm.onPhoneChanged('+919039081135');

      await _flushLiveLookup();

      expect(vm.isAddMode, isFalse);
      expect(vm.isLiveLookingUp, isFalse);
      expect(vm.name, 'Arun Subramanian');
      expect(vm.phone, '+919039081135');
      expect(vm.resolvedRecipient?.consentLevel, 2);
      expect(vm.title, 'Confirm Recipient');
    });

    test('typed valid unknown number stays in add mode', () async {
      vm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(),
        existingLookupDebounce: Duration.zero,
      );
      vm.loadForAdd();
      vm.onPhoneChanged('+918888888888');

      await _flushLiveLookup();

      expect(vm.isAddMode, isTrue);
      expect(vm.isLiveLookingUp, isFalse);
      expect(vm.resolvedRecipient, isNull);
      expect(vm.phone, '+918888888888');
      expect(vm.title, 'Add New Recipient');
    });

    test('typed lookup stays in add when is_conversation_exist_for_seller is false', () async {
      lookup = StubShareRecipientLookupRepository(
        byPhone: {
          '7483445399': const ShareRecipient(
            name: 'Existing Name',
            phoneNumber: '7483445399',
            source: ShareRecipientSource.recent,
            isConversationExistForSeller: false,
          ),
        },
      );
      vm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(),
        existingLookupDebounce: Duration.zero,
      );
      vm.loadForAdd();
      vm.onNameChanged('Typed Name');
      vm.onPhoneChanged('7483445399');

      await _flushLiveLookup();

      expect(vm.isAddMode, isTrue);
      expect(vm.name, 'Typed Name');
      expect(vm.phone, '7483445399');
      expect(vm.title, 'Add New Recipient');
      expect(vm.resolvedRecipient, isNull);
    });

    test('typed name is kept when lookup name is empty', () async {
      lookup = StubShareRecipientLookupRepository(
        byPhone: {
          '+918807861025': const ShareRecipient(
            name: '',
            phoneNumber: '+918807861025',
            source: ShareRecipientSource.recent,
            isConversationExistForSeller: true,
          ),
        },
      );
      vm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(),
        existingLookupDebounce: Duration.zero,
      );
      vm.loadForAdd();
      vm.onNameChanged('Dev');
      vm.onPhoneChanged('+918807861025');

      await _flushLiveLookup();

      expect(vm.isAddMode, isFalse);
      expect(vm.name, 'Dev');
      expect(vm.phone, '+918807861025');
    });

    test('stale lookup is ignored after the phone changes', () async {
      lookup = StubShareRecipientLookupRepository(
        byPhone: {
          '+919039081135': const ShareRecipient(
            name: 'Arun Subramanian',
            phoneNumber: '+919039081135',
            source: ShareRecipientSource.recent,
            consentLevel: 2,
            isConversationExistForSeller: true,
          ),
        },
        delay: const Duration(milliseconds: 40),
      );
      vm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(),
        existingLookupDebounce: Duration.zero,
      );
      vm.loadForAdd();
      vm.onPhoneChanged('+919039081135');
      await Future<void>.delayed(Duration.zero);

      vm.onPhoneChanged('+918888888888');
      await Future<void>.delayed(const Duration(milliseconds: 80));

      expect(vm.isAddMode, isTrue);
      expect(vm.isLiveLookingUp, isFalse);
      expect(vm.phone, '+918888888888');
      expect(vm.resolvedRecipient, isNull);
    });

    test('typed valid number shows live lookup immediately', () {
      vm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(),
        existingLookupDebounce: const Duration(seconds: 30),
      );
      vm.loadForAdd();
      vm.onPhoneChanged('8807861025');

      expect(vm.isLiveLookingUp, isTrue);
      expect(vm.title, 'Add New Recipient');
      expect(vm.isAddMode, isTrue);
    });

    test('continue on existing typed number switches to confirm and waits', () async {
      vm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(),
        existingLookupDebounce: const Duration(seconds: 30),
      );
      vm.loadForAdd();
      vm.onNameChanged('Typed Name');
      vm.onPhoneChanged('+919039081135');

      expect(vm.isAddMode, isTrue);

      final bool canAdvance = await vm.validateForContinue();

      expect(canAdvance, isFalse);
      expect(vm.isAddMode, isFalse);
      expect(vm.name, 'Arun Subramanian');
      expect(vm.title, 'Confirm Recipient');
    });

    test('manual entry adopts recent source_key for confirm alias', () async {
      vm.dispose();
      lookup = StubShareRecipientLookupRepository(
        byPhone: {
          '8807861025': const ShareRecipient(
            name: 'suryaaa',
            phoneNumber: '8807861025',
            source: ShareRecipientSource.recent,
            sourceType: 'manual',
            isConversationExistForSeller: true,
          ),
        },
      );
      vm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(
          externalSources: const <CommwizExternalSource>[
            CommwizExternalSource(sourceKey: 'lms', aliasEditable: false),
            CommwizExternalSource(sourceKey: 'manual', aliasEditable: true),
          ],
        ),
      );

      await vm.resolve(
        selected: const ShareRecipient(
          name: 'suryaaa',
          phoneNumber: '8807861025',
          source: ShareRecipientSource.recent,
          sourceType: 'lms',
        ),
        entrySourceKey: 'manual',
      );

      expect(vm.isAddMode, isFalse);
      expect(vm.isNameAliasEditable, isFalse);
      expect(vm.toRecipient().sourceType, 'lms');
    });

    test('manual deeplink confirm adopts lookup source_key for alias', () async {
      vm.dispose();
      lookup = StubShareRecipientLookupRepository(
        byPhone: {
          '8807861025': const ShareRecipient(
            name: 'suryaaa',
            phoneNumber: '8807861025',
            source: ShareRecipientSource.recent,
            sourceType: 'lms',
            isConversationExistForSeller: true,
          ),
        },
      );
      vm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(
          externalSources: const <CommwizExternalSource>[
            CommwizExternalSource(sourceKey: 'lms', aliasEditable: false),
            CommwizExternalSource(sourceKey: 'manual', aliasEditable: true),
          ],
        ),
      );

      await vm.resolve(
        selected: const ShareRecipient(
          name: 'Deeplink Name',
          phoneNumber: '8807861025',
          source: ShareRecipientSource.manual,
          sourceType: 'manual',
        ),
        forceLockedConfirm: true,
        entrySourceKey: 'manual',
      );

      expect(vm.isAddMode, isFalse);
      expect(vm.isNameAliasEditable, isFalse);
      expect(vm.toRecipient().sourceType, 'lms');
      vm.onNameChanged('Typed Over Lookup');
      expect(vm.name, 'Deeplink Name');
    });

    test('empty deeplink source confirm adopts lookup source_key for alias', () async {
      vm.dispose();
      lookup = StubShareRecipientLookupRepository(
        byPhone: {
          '8807861025': const ShareRecipient(
            name: 'suryaaa',
            phoneNumber: '8807861025',
            source: ShareRecipientSource.recent,
            sourceType: 'lms',
            isConversationExistForSeller: true,
          ),
        },
      );
      vm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(
          externalSources: const <CommwizExternalSource>[
            CommwizExternalSource(sourceKey: 'lms', aliasEditable: false),
            CommwizExternalSource(sourceKey: 'manual', aliasEditable: true),
          ],
        ),
      );

      await vm.resolve(
        selected: const ShareRecipient(
          name: 'Deeplink Name',
          phoneNumber: '8807861025',
          source: ShareRecipientSource.manual,
        ),
        forceLockedConfirm: true,
        entrySourceKey: '',
      );

      expect(vm.isAddMode, isFalse);
      expect(vm.isNameAliasEditable, isFalse);
      expect(vm.toRecipient().sourceType, 'lms');
    });

    test('typed lookup on manual entry adopts recipient API source', () async {
      lookup = StubShareRecipientLookupRepository(
        byPhone: {
          '8807861025': const ShareRecipient(
            name: 'suryaaa',
            phoneNumber: '8807861025',
            source: ShareRecipientSource.recent,
            sourceType: 'lms',
            isConversationExistForSeller: true,
          ),
        },
      );
      vm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(
          externalSources: const <CommwizExternalSource>[
            CommwizExternalSource(sourceKey: 'lms', aliasEditable: false),
            CommwizExternalSource(sourceKey: 'manual', aliasEditable: true),
          ],
        ),
        existingLookupDebounce: Duration.zero,
      );

      await vm.resolve(entrySourceKey: 'manual');
      expect(vm.isAddMode, isTrue);

      vm.onNameChanged('Typed Name');
      vm.onPhoneChanged('8807861025');
      await _flushLiveLookup();

      expect(vm.isAddMode, isFalse);
      expect(vm.name, 'suryaaa');
      expect(vm.isNameAliasEditable, isFalse);
      expect(vm.toRecipient().sourceType, 'lms');
    });

    test('typed lookup on non-manual entry keeps passed source for alias', () async {
      lookup = StubShareRecipientLookupRepository(
        byPhone: {
          '8807861025': const ShareRecipient(
            name: 'suryaaa',
            phoneNumber: '8807861025',
            source: ShareRecipientSource.recent,
            sourceType: 'lms',
            isConversationExistForSeller: true,
          ),
        },
      );
      vm = RecipientDetailsViewModel(
        lookupRepository: lookup,
        shareConfig: CommwizShareConfigData(
          externalSources: const <CommwizExternalSource>[
            CommwizExternalSource(sourceKey: 'lms', aliasEditable: false),
            CommwizExternalSource(sourceKey: 'partner', aliasEditable: true),
          ],
        ),
        existingLookupDebounce: Duration.zero,
      );

      await vm.resolve(entrySourceKey: 'partner');
      vm.onNameChanged('Typed Name');
      vm.onPhoneChanged('8807861025');
      await _flushLiveLookup();

      expect(vm.isAddMode, isFalse);
      expect(vm.isNameAliasEditable, isTrue);
      expect(vm.toRecipient().sourceType, 'lms');
    });
  });
}

/// Timer(Duration.zero) + the lookup Future both yield once.
Future<void> _flushLiveLookup() async {
  await Future<void>.delayed(Duration.zero);
  await Future<void>.delayed(Duration.zero);
}
