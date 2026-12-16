import 'package:flutter_test/flutter_test.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/share_config_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_entry.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_step.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_recipient.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/view_models/commwiz_share_view_model.dart';

void main() {
  group('CommwizShareViewModel', () {
    late CommwizShareViewModel vm;

    setUp(() {
      vm = CommwizShareViewModel();
    });

    tearDown(() {
      vm.dispose();
    });

    test('starts on selectRecipient', () {
      expect(vm.step, CommwizShareStep.selectRecipient);
      expect(vm.selectedRecipient, isNull);
      expect(vm.showSelectRecipientBack, isFalse);
    });

    test('selectRecipient stores recipient and advances to recipientDetails', () {
      const ShareRecipient recipient = ShareRecipient(
        name: 'Eleanor Pena',
        phoneNumber: '+91 9039081135',
        source: ShareRecipientSource.recent,
      );

      vm.selectRecipient(recipient);

      expect(vm.selectedRecipient, recipient);
      expect(vm.step, CommwizShareStep.recipientDetails);
    });

    test('selectRecipient ignores opted-out recipients', () {
      const ShareRecipient optedOut = ShareRecipient(
        name: 'Wade K',
        phoneNumber: '+91 9039081135',
        source: ShareRecipientSource.recent,
        consentLevel: -1,
      );

      vm.selectRecipient(optedOut);

      expect(vm.selectedRecipient, isNull);
      expect(vm.step, CommwizShareStep.selectRecipient);
    });

    test('openAddRecipient moves to recipientDetails with optional seed', () {
      vm.openAddRecipient(seedPhone: '+91-90390');
      expect(vm.step, CommwizShareStep.recipientDetails);
      expect(vm.addRecipientSeedPhone, '+91-90390');
      expect(vm.selectedRecipient, isNull);
    });

    test('continueToTemplates advances with updated name', () {
      vm.selectRecipient(
        const ShareRecipient(
          name: 'Old',
          phoneNumber: '+91 9039081135',
          source: ShareRecipientSource.phonebook,
        ),
      );

      vm.continueToTemplates(
        recipient: const ShareRecipient(
          name: 'Arun Subramanian',
          phoneNumber: '+91 9039081135',
          source: ShareRecipientSource.phonebook,
        ),
        consentGiven: true,
      );

      expect(vm.step, CommwizShareStep.templates);
      expect(vm.selectedRecipient?.name, 'Arun Subramanian');
      expect(vm.consentGiven, isTrue);
      expect(vm.shouldSendFreeformDirectly, isFalse);
    });

    test('skips templates when free-form window is open, even with empty share text', () {
      final CommwizShareViewModel emptyCopyVm = CommwizShareViewModel();
      emptyCopyVm.selectRecipient(
        const ShareRecipient(
          name: 'Sana',
          phoneNumber: '9844908336',
          source: ShareRecipientSource.recent,
          isFreeformWindowOpen: true,
        ),
      );

      emptyCopyVm.continueToTemplates(
        recipient: const ShareRecipient(
          name: 'Sana',
          phoneNumber: '9844908336',
          source: ShareRecipientSource.recent,
          isFreeformWindowOpen: true,
        ),
        consentGiven: true,
      );

      expect(emptyCopyVm.step, CommwizShareStep.recipientDetails);
      expect(emptyCopyVm.shouldSendFreeformDirectly, isTrue);
      emptyCopyVm.dispose();
    });

    test('skips templates when free-form window is open and share text is set', () {
      final CommwizShareViewModel freeformVm = CommwizShareViewModel(
        content: const CommwizShareContent(shareText: 'Watch this'),
      );
      freeformVm.selectRecipient(
        const ShareRecipient(
          name: 'Sana',
          phoneNumber: '9844908336',
          source: ShareRecipientSource.recent,
          isFreeformWindowOpen: true,
        ),
      );

      freeformVm.continueToTemplates(
        recipient: const ShareRecipient(
          name: 'Sana',
          phoneNumber: '9844908336',
          source: ShareRecipientSource.recent,
          isFreeformWindowOpen: true,
        ),
        consentGiven: true,
      );

      expect(freeformVm.step, CommwizShareStep.recipientDetails);
      expect(freeformVm.shouldSendFreeformDirectly, isTrue);
      freeformVm.dispose();
    });

    test('backToRecipientDetails returns from templates', () {
      vm.selectRecipient(
        const ShareRecipient(
          name: 'Arun',
          phoneNumber: '+91 9039081135',
          source: ShareRecipientSource.phonebook,
        ),
      );
      vm.continueToTemplates(
        recipient: const ShareRecipient(
          name: 'Arun',
          phoneNumber: '+91 9039081135',
          source: ShareRecipientSource.phonebook,
        ),
        consentGiven: false,
      );

      vm.backToRecipientDetails();

      expect(vm.step, CommwizShareStep.recipientDetails);
    });

    test('backToSelectRecipient returns to picker', () {
      vm.openAddRecipient();
      expect(vm.backToSelectRecipient(), isTrue);
      expect(vm.step, CommwizShareStep.selectRecipient);
      expect(vm.showSelectRecipientBack, isFalse);
    });

    test('sourceKey comes from applied entry prospect', () {
      final CommwizShareViewModel sourcedVm = CommwizShareViewModel(
        entry: const CommwizShareEntry(
          prospect: CommwizShareProspectContext(
            source: 'lms',
            prospectName: 'Arun',
            prospectNumber: '+919039081135',
          ),
          initialStep: CommwizShareStep.recipientDetails,
          showPhonebook: false,
          showAddRecipient: false,
          isRecipientLocked: true,
        ),
      );

      expect(sourcedVm.sourceKey, 'lms');
      sourcedVm.dispose();
    });

    test('manual sourceKey uses recent source_key after select', () {
      final CommwizShareViewModel manualVm = CommwizShareViewModel(
        entry: const CommwizShareEntry(
          prospect: CommwizShareProspectContext(
            source: 'manual',
            prospectName: '',
            prospectNumber: '',
          ),
          initialStep: CommwizShareStep.selectRecipient,
          showPhonebook: true,
          showAddRecipient: true,
          isRecipientLocked: false,
        ),
      );

      expect(manualVm.sourceKey, 'manual');
      manualVm.selectRecipient(
        const ShareRecipient(
          name: 'Surya',
          phoneNumber: '8807861025',
          source: ShareRecipientSource.recent,
          sourceType: 'lms',
        ),
      );
      expect(manualVm.sourceKey, 'lms');
      manualVm.dispose();
    });

    test('non-manual sourceKey ignores recent source_key', () {
      final CommwizShareViewModel partnerVm = CommwizShareViewModel(
        entry: const CommwizShareEntry(
          prospect: CommwizShareProspectContext(
            source: 'partner',
            prospectName: '',
            prospectNumber: '',
          ),
          initialStep: CommwizShareStep.selectRecipient,
          showPhonebook: false,
          showAddRecipient: false,
          isRecipientLocked: false,
        ),
      );

      partnerVm.selectRecipient(
        const ShareRecipient(
          name: 'Surya',
          phoneNumber: '8807861025',
          source: ShareRecipientSource.recent,
          sourceType: 'lms',
        ),
      );
      expect(partnerVm.sourceKey, 'partner');
      partnerVm.dispose();
    });

    test('manual sourceKey uses lookup source after continue from add', () {
      final CommwizShareViewModel manualVm = CommwizShareViewModel(
        entry: const CommwizShareEntry(
          prospect: CommwizShareProspectContext(
            source: 'manual',
            prospectName: '',
            prospectNumber: '',
          ),
          initialStep: CommwizShareStep.selectRecipient,
          showPhonebook: true,
          showAddRecipient: true,
          isRecipientLocked: false,
        ),
      );

      manualVm.openAddRecipient();
      expect(manualVm.sourceKey, 'manual');
      expect(manualVm.selectedRecipient, isNull);

      manualVm.continueToTemplates(
        recipient: const ShareRecipient(
          name: 'suryaaa',
          phoneNumber: '8807861025',
          source: ShareRecipientSource.recent,
          sourceType: 'lms',
        ),
        consentGiven: false,
      );
      expect(manualVm.sourceKey, 'lms');
      manualVm.dispose();
    });

    test('locked entry starts on recipientDetails and blocks back', () {
      final CommwizShareViewModel lockedVm = CommwizShareViewModel(
        entry: const CommwizShareEntry(
          prospect: CommwizShareProspectContext(
            source: 'lms',
            prospectName: 'Arun',
            prospectNumber: '+919039081135',
          ),
          initialStep: CommwizShareStep.recipientDetails,
          showPhonebook: false,
          showAddRecipient: false,
          isRecipientLocked: true,
          matchedExternalSource: CommwizExternalSource(
            sourceName: 'LMS',
            sourceKey: 'lms',
            recipientMode: RecipientMode.locked,
          ),
          lockedRecipient: ShareRecipient(
            name: 'Arun',
            phoneNumber: '+919039081135',
            source: ShareRecipientSource.manual,
            sourceType: 'lms',
          ),
        ),
      );

      expect(lockedVm.step, CommwizShareStep.recipientDetails);
      expect(lockedVm.isRecipientLocked, isTrue);
      expect(lockedVm.showChangeRecipient, isFalse);
      expect(lockedVm.selectedRecipient?.phoneNumber, '+919039081135');
      expect(lockedVm.backToSelectRecipient(), isFalse);
      expect(lockedVm.step, CommwizShareStep.recipientDetails);
      expect(lockedVm.confirmOnLookupMiss, isTrue);
      lockedVm.dispose();
    });

    test('non-manual prospect number starts confirm without locking', () {
      final CommwizShareViewModel prefillVm = CommwizShareViewModel(
        entry: const CommwizShareEntry(
          prospect: CommwizShareProspectContext(
            source: 'partner',
            prospectName: 'Dev',
            prospectNumber: '999',
          ),
          initialStep: CommwizShareStep.recipientDetails,
          showPhonebook: false,
          showAddRecipient: false,
          isRecipientLocked: false,
          matchedExternalSource: CommwizExternalSource(
            sourceName: 'PartnerApp',
            sourceKey: 'partner',
            recipientMode: RecipientMode.existingOnly,
          ),
          lockedRecipient: ShareRecipient(
            name: 'Dev',
            phoneNumber: '999',
            source: ShareRecipientSource.manual,
            sourceType: 'partner',
          ),
        ),
      );

      expect(prefillVm.step, CommwizShareStep.recipientDetails);
      expect(prefillVm.isRecipientLocked, isFalse);
      expect(prefillVm.confirmOnLookupMiss, isTrue);
      expect(prefillVm.showChangeRecipient, isTrue);
      expect(prefillVm.selectedRecipient?.phoneNumber, '999');
      expect(prefillVm.backToSelectRecipient(), isFalse);
      expect(prefillVm.step, CommwizShareStep.recipientDetails);
      expect(prefillVm.showSelectRecipientBack, isFalse);

      prefillVm.openChangeRecipient();
      expect(prefillVm.step, CommwizShareStep.selectRecipient);
      expect(prefillVm.showSelectRecipientBack, isTrue);

      prefillVm.backToRecipientDetails();
      expect(prefillVm.step, CommwizShareStep.recipientDetails);

      prefillVm.selectRecipient(
        const ShareRecipient(
          name: 'Other',
          phoneNumber: '+911111111111',
          source: ShareRecipientSource.recent,
        ),
      );
      expect(prefillVm.confirmOnLookupMiss, isFalse);
      prefillVm.dispose();
    });

    test('open/existingOnly show Change Recipient on confirm', () {
      final CommwizShareViewModel openVm = CommwizShareViewModel(
        entry: const CommwizShareEntry(
          prospect: CommwizShareProspectContext(
            source: 'open',
            prospectName: '',
            prospectNumber: '',
          ),
          initialStep: CommwizShareStep.selectRecipient,
          showPhonebook: true,
          showAddRecipient: true,
          isRecipientLocked: false,
          matchedExternalSource: CommwizExternalSource(
            sourceName: 'OpenPortal',
            recipientMode: RecipientMode.open,
          ),
        ),
      );
      expect(openVm.showChangeRecipient, isTrue);
      openVm.dispose();

      final CommwizShareViewModel existingVm = CommwizShareViewModel(
        entry: const CommwizShareEntry(
          prospect: CommwizShareProspectContext(
            source: 'partner',
            prospectName: '',
            prospectNumber: '',
          ),
          initialStep: CommwizShareStep.selectRecipient,
          showPhonebook: false,
          showAddRecipient: false,
          isRecipientLocked: false,
          matchedExternalSource: CommwizExternalSource(
            sourceName: 'PartnerApp',
            recipientMode: RecipientMode.existingOnly,
          ),
        ),
      );
      expect(existingVm.showChangeRecipient, isTrue);
      existingVm.dispose();
    });

    test('Change Recipient uses the same source as Recipient Name', () {
      final CommwizShareConfigData config = CommwizShareConfigData(
        externalSources: <CommwizExternalSource>[
          CommwizExternalSource(sourceKey: 'lms', recipientMode: RecipientMode.locked),
          CommwizExternalSource(sourceKey: 'manual', recipientMode: RecipientMode.open),
          CommwizExternalSource(sourceKey: 'partner', recipientMode: RecipientMode.existingOnly),
        ],
      );

      // Empty / omitted entry is treated as manual → API key wins.
      expect(
        CommwizShareViewModel.evaluateShowChangeRecipient(
          entryRecipientMode: null,
          isRecipientLocked: false,
          recipientSourceKey: 'lms',
          shareConfig: config,
        ),
        isFalse,
      );
      // Non-manual entry keeps the landing source (locked), not API `manual`.
      expect(
        CommwizShareViewModel.evaluateShowChangeRecipient(
          entryRecipientMode: RecipientMode.locked,
          isRecipientLocked: true,
          entrySource: 'lms',
          recipientSourceKey: 'manual',
          shareConfig: config,
        ),
        isFalse,
      );
      // Non-manual open/existingOnly entry keeps landing source, not API `lms`.
      expect(
        CommwizShareViewModel.evaluateShowChangeRecipient(
          entryRecipientMode: RecipientMode.existingOnly,
          isRecipientLocked: false,
          entrySource: 'partner',
          recipientSourceKey: 'lms',
          shareConfig: config,
        ),
        isTrue,
      );
      expect(
        CommwizShareViewModel.evaluateShowChangeRecipient(
          entryRecipientMode: RecipientMode.locked,
          isRecipientLocked: true,
          entrySource: 'lms',
          recipientSourceKey: 'unknown',
          shareConfig: config,
        ),
        isFalse,
      );
      expect(
        CommwizShareViewModel.evaluateShowChangeRecipient(
          entryRecipientMode: null,
          isRecipientLocked: false,
          recipientSourceKey: '',
          shareConfig: config,
        ),
        isTrue,
      );

      final CommwizShareViewModel manualVm = CommwizShareViewModel(
        entry: const CommwizShareEntry(
          prospect: CommwizShareProspectContext(
            source: 'manual',
            prospectName: '',
            prospectNumber: '',
          ),
          initialStep: CommwizShareStep.selectRecipient,
          showPhonebook: true,
          showAddRecipient: true,
          isRecipientLocked: false,
        ),
      );
      expect(manualVm.showChangeRecipient, isTrue);
      expect(
        manualVm.showChangeRecipientFor(recipientSourceKey: 'lms', shareConfig: config),
        isFalse,
      );
      expect(
        manualVm.showChangeRecipientFor(recipientSourceKey: 'manual', shareConfig: config),
        isTrue,
      );
      expect(
        manualVm.showChangeRecipientFor(recipientSourceKey: 'partner', shareConfig: config),
        isTrue,
      );
      manualVm.dispose();

      final CommwizShareViewModel lmsVm = CommwizShareViewModel(
        entry: const CommwizShareEntry(
          prospect: CommwizShareProspectContext(
            source: 'lms',
            prospectName: 'Arun',
            prospectNumber: '+919039081135',
          ),
          initialStep: CommwizShareStep.recipientDetails,
          showPhonebook: false,
          showAddRecipient: false,
          isRecipientLocked: true,
          matchedExternalSource: CommwizExternalSource(
            sourceName: 'LMS',
            sourceKey: 'lms',
            recipientMode: RecipientMode.locked,
          ),
        ),
      );
      expect(
        lmsVm.showChangeRecipientFor(recipientSourceKey: 'manual', shareConfig: config),
        isFalse,
      );
      expect(
        lmsVm.showChangeRecipientFor(recipientSourceKey: 'partner', shareConfig: config),
        isFalse,
      );
      lmsVm.dispose();
    });

    test('existingOnly that opened on picker still returns to picker', () {
      final CommwizShareViewModel existingVm = CommwizShareViewModel(
        entry: const CommwizShareEntry(
          prospect: CommwizShareProspectContext(
            source: 'partner',
            prospectName: '',
            prospectNumber: '',
          ),
          initialStep: CommwizShareStep.selectRecipient,
          showPhonebook: false,
          showAddRecipient: false,
          isRecipientLocked: false,
          matchedExternalSource: CommwizExternalSource(
            sourceName: 'PartnerApp',
            recipientMode: RecipientMode.existingOnly,
          ),
        ),
      );

      existingVm.selectRecipient(
        const ShareRecipient(
          name: 'Recent',
          phoneNumber: '+911111111111',
          source: ShareRecipientSource.recent,
        ),
      );
      expect(existingVm.backToSelectRecipient(), isTrue);
      expect(existingVm.step, CommwizShareStep.selectRecipient);
      expect(existingVm.showSelectRecipientBack, isFalse);

      existingVm.selectRecipient(
        const ShareRecipient(
          name: 'Recent',
          phoneNumber: '+911111111111',
          source: ShareRecipientSource.recent,
        ),
      );
      existingVm.openChangeRecipient();
      expect(existingVm.showSelectRecipientBack, isTrue);
      existingVm.backToRecipientDetails();
      expect(existingVm.step, CommwizShareStep.recipientDetails);
      existingVm.dispose();
    });

    test('Change Recipient from Confirm shows picker Back', () {
      final CommwizShareViewModel manualVm = CommwizShareViewModel(
        entry: const CommwizShareEntry(
          prospect: CommwizShareProspectContext(
            source: 'manual',
            prospectName: 'Dev',
            prospectNumber: '999',
          ),
          initialStep: CommwizShareStep.recipientDetails,
          showPhonebook: true,
          showAddRecipient: true,
          isRecipientLocked: false,
          lockedRecipient: ShareRecipient(
            name: 'Dev',
            phoneNumber: '999',
            source: ShareRecipientSource.manual,
            sourceType: 'manual',
          ),
        ),
      );

      manualVm.openChangeRecipient();
      expect(manualVm.showSelectRecipientBack, isTrue);
      manualVm.backToRecipientDetails();
      expect(manualVm.step, CommwizShareStep.recipientDetails);

      expect(manualVm.backToSelectRecipient(), isFalse);
      expect(manualVm.step, CommwizShareStep.recipientDetails);
      manualVm.dispose();
    });

    test('open mode Change Recipient shows picker Back', () {
      final CommwizShareViewModel openVm = CommwizShareViewModel(
        entry: const CommwizShareEntry(
          prospect: CommwizShareProspectContext(
            source: 'open',
            prospectName: 'Dev',
            prospectNumber: '999',
          ),
          initialStep: CommwizShareStep.recipientDetails,
          showPhonebook: true,
          showAddRecipient: true,
          isRecipientLocked: false,
          matchedExternalSource: CommwizExternalSource(
            sourceName: 'OpenPortal',
            recipientMode: RecipientMode.open,
          ),
          lockedRecipient: ShareRecipient(
            name: 'Dev',
            phoneNumber: '999',
            source: ShareRecipientSource.manual,
            sourceType: 'open',
          ),
        ),
      );

      expect(openVm.backToSelectRecipient(), isFalse);
      expect(openVm.step, CommwizShareStep.recipientDetails);

      openVm.openChangeRecipient();
      expect(openVm.step, CommwizShareStep.selectRecipient);
      expect(openVm.showSelectRecipientBack, isTrue);
      openVm.backToRecipientDetails();
      expect(openVm.step, CommwizShareStep.recipientDetails);
      expect(openVm.backToSelectRecipient(), isFalse);
      expect(openVm.step, CommwizShareStep.recipientDetails);

      openVm.openChangeRecipient();
      openVm.openAddRecipient();
      expect(openVm.backToSelectRecipient(fromAdd: true), isTrue);
      expect(openVm.step, CommwizShareStep.selectRecipient);
      openVm.dispose();
    });
  });
}
