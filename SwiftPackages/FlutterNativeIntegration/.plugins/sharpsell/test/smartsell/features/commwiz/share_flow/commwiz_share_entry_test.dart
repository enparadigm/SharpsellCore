import 'package:flutter_test/flutter_test.dart';
import 'package:sharpsell/smartsell/app/providers/lead_context_notifier.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/share_config_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_entry.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_step.dart';

void main() {
  final CommwizShareConfigData config = CommwizShareConfigData(
    externalSources: const <CommwizExternalSource>[
      CommwizExternalSource(
        sourceName: 'LMS',
        sourceKey: 'lms',
        recipientMode: RecipientMode.locked,
      ),
      CommwizExternalSource(
        sourceName: 'PartnerApp',
        sourceKey: 'partner',
        recipientMode: RecipientMode.existingOnly,
      ),
      CommwizExternalSource(
        sourceName: 'OpenPortal',
        sourceKey: 'open',
        recipientMode: RecipientMode.open,
      ),
    ],
  );

  group('CommwizShareEntry.resolveProspectContext', () {
    test('prefers LMS lead payload', () {
      final CommwizShareProspectContext prospect = CommwizShareEntry.resolveProspectContext(
        leadPayload: const LeadContextPayload(
          correlationId: 'c1',
          firstName: 'Arun',
          lastName: 'S',
          phone: '+919039081135',
          context: 'ctx',
        ),
        clientData: <String, dynamic>{
          'source': 'partner',
          'recipient_name': 'Other',
          'recipient_number': '111',
        },
      );

      expect(prospect.source, 'lms');
      expect(prospect.prospectName, 'Arun S');
      expect(prospect.prospectNumber, '+919039081135');
    });

    test('falls back to client data then manual', () {
      final CommwizShareProspectContext fromClient = CommwizShareEntry.resolveProspectContext(
        clientData: <String, dynamic>{
          'source': 'partner',
          'recipient_name': 'Dev',
          'recipient_number': '999',
        },
      );
      expect(fromClient.source, 'partner');
      expect(fromClient.prospectNumber, '999');

      final CommwizShareProspectContext manual = CommwizShareEntry.resolveProspectContext();
      expect(manual.source, 'manual');
      expect(manual.prospectNumber, isEmpty);
    });

    test('plugin valid number overlays name onto empty manual', () {
      final CommwizShareProspectContext prospect = CommwizShareEntry.resolveProspectContext(
        pluginProspectName: 'Surya',
        pluginProspectNumber: '9039081135',
      );

      expect(prospect.source, 'manual');
      expect(prospect.prospectName, 'Surya');
      expect(prospect.prospectNumber, '9039081135');
      expect(prospect.shouldOpenConfirmWithProspect, isTrue);
    });

    test('plugin valid number does not overlay LMS', () {
      final CommwizShareProspectContext prospect = CommwizShareEntry.resolveProspectContext(
        leadPayload: const LeadContextPayload(
          correlationId: 'c1',
          firstName: 'Arun',
          lastName: 'S',
          phone: '+919039081135',
          context: 'ctx',
        ),
        pluginProspectName: 'Surya',
        pluginProspectNumber: '8807861025',
      );

      expect(prospect.source, 'lms');
      expect(prospect.prospectName, 'Arun S');
      expect(prospect.prospectNumber, '+919039081135');
    });

    test('plugin valid number does not overlay deeplink client data', () {
      final CommwizShareProspectContext prospect = CommwizShareEntry.resolveProspectContext(
        clientData: <String, dynamic>{
          'source': 'partner',
          'recipient_name': 'Dev',
          'recipient_number': '999',
        },
        pluginProspectName: 'Surya',
        pluginProspectNumber: '8807861025',
      );

      expect(prospect.source, 'partner');
      expect(prospect.prospectName, 'Dev');
      expect(prospect.prospectNumber, '999');
    });

    test('plugin invalid number does not overlay LMS', () {
      final CommwizShareProspectContext prospect = CommwizShareEntry.resolveProspectContext(
        leadPayload: const LeadContextPayload(
          correlationId: 'c1',
          firstName: 'Arun',
          lastName: 'S',
          phone: '+919039081135',
          context: 'ctx',
        ),
        pluginProspectName: 'Surya',
        pluginProspectNumber: '12',
      );

      expect(prospect.source, 'lms');
      expect(prospect.prospectName, 'Arun S');
      expect(prospect.prospectNumber, '+919039081135');
    });

    test('empty source is treated as manual', () {
      final CommwizShareProspectContext empty = CommwizShareEntry.resolveProspectContext(
        clientData: <String, dynamic>{
          'source': '',
          'recipient_name': 'Dev',
          'recipient_number': '999',
        },
      );
      expect(empty.source, 'manual');
      expect(empty.isManualSource, isTrue);
      expect(empty.prospectName, 'Dev');
      expect(empty.prospectNumber, '999');
      expect(empty.shouldOpenConfirmWithProspect, isTrue);
    });

    test('effectiveSourceKey prefers recipient source only when entry is manual', () {
      expect(
        CommwizShareProspectContext.effectiveSourceKey(
          entrySource: 'manual',
          recipientSourceType: 'lms',
        ),
        'lms',
      );
      expect(
        CommwizShareProspectContext.effectiveSourceKey(
          entrySource: '',
          recipientSourceType: 'partner',
        ),
        'partner',
      );
      expect(
        CommwizShareProspectContext.effectiveSourceKey(
          entrySource: 'lms',
          recipientSourceType: 'partner',
        ),
        'lms',
      );
      expect(
        CommwizShareProspectContext.effectiveSourceKey(
          entrySource: 'manual',
          recipientSourceType: '',
        ),
        'manual',
      );
      expect(
        CommwizShareProspectContext.effectiveSourceKey(
          entrySource: null,
          recipientSourceType: null,
        ),
        isNull,
      );
    });

    test('client data source_name is replaced with source_key', () {
      final CommwizShareProspectContext prospect = CommwizShareEntry.resolveProspectContext(
        clientData: <String, dynamic>{
          'source': 'PartnerApp',
          'recipient_name': 'Dev',
          'recipient_number': '999',
        },
        config: config,
      );

      expect(prospect.source, 'partner');
      expect(prospect.prospectName, 'Dev');
      expect(prospect.prospectNumber, '999');
    });

    test('client data source_name match is case-insensitive', () {
      final CommwizShareProspectContext prospect = CommwizShareEntry.resolveProspectContext(
        clientData: <String, dynamic>{
          'source': 'partnerapp',
        },
        config: config,
      );

      expect(prospect.source, 'partner');
    });
  });

  group('CommwizShareEntry.resolve', () {
    test('locked + phone → recipientDetails with locked recipient', () {
      final CommwizShareEntry entry = CommwizShareEntry.resolve(
        leadPayload: const LeadContextPayload(
          correlationId: 'c1',
          firstName: 'Arun',
          lastName: 'S',
          phone: '+919039081135',
          context: 'ctx',
        ),
        config: config,
      );

      expect(entry.initialStep, CommwizShareStep.recipientDetails);
      expect(entry.isRecipientLocked, isTrue);
      expect(entry.showPhonebook, isFalse);
      expect(entry.showAddRecipient, isFalse);
      expect(entry.lockedRecipient?.phoneNumber, '+919039081135');
      expect(entry.lockedRecipient?.name, 'Arun S');
    });

    test('existingOnly with source_name uses source_key on prospect', () {
      final CommwizShareEntry entry = CommwizShareEntry.resolve(
        clientData: <String, dynamic>{
          'source': 'PartnerApp',
          'recipient_name': 'Dev',
          'recipient_number': '999',
        },
        config: config,
      );

      expect(entry.prospect.source, 'partner');
      expect(entry.initialStep, CommwizShareStep.recipientDetails);
      expect(entry.recipientMode, RecipientMode.existingOnly);
      expect(entry.lockedRecipient?.sourceType, 'partner');
    });

    test('existingOnly with prospect number → confirm, not locked', () {
      final CommwizShareEntry entry = CommwizShareEntry.resolve(
        clientData: <String, dynamic>{
          'source': 'partner',
          'recipient_name': 'Dev',
          'recipient_number': '999',
        },
        config: config,
      );

      expect(entry.initialStep, CommwizShareStep.recipientDetails);
      expect(entry.isRecipientLocked, isFalse);
      expect(entry.showPhonebook, isFalse);
      expect(entry.showAddRecipient, isFalse);
      expect(entry.lockedRecipient?.phoneNumber, '999');
      expect(entry.lockedRecipient?.name, 'Dev');
      expect(entry.lockedRecipient?.sourceType, 'partner');
    });

    test('existingOnly without prospect number → selectRecipient', () {
      final CommwizShareEntry entry = CommwizShareEntry.resolve(
        clientData: <String, dynamic>{
          'source': 'partner',
          'recipient_name': 'Dev',
          'recipient_number': '',
        },
        config: config,
      );

      expect(entry.initialStep, CommwizShareStep.selectRecipient);
      expect(entry.showPhonebook, isFalse);
      expect(entry.showAddRecipient, isFalse);
      expect(entry.isRecipientLocked, isFalse);
      expect(entry.lockedRecipient, isNull);
    });

    test('open → selectRecipient with phonebook/add', () {
      final CommwizShareEntry entry = CommwizShareEntry.resolve(
        clientData: <String, dynamic>{
          'source': 'open',
          'recipient_name': '',
          'recipient_number': '',
        },
        config: config,
      );

      expect(entry.initialStep, CommwizShareStep.selectRecipient);
      expect(entry.showPhonebook, isTrue);
      expect(entry.showAddRecipient, isTrue);
    });

    test('open with prospect number → confirm, not locked', () {
      final CommwizShareEntry entry = CommwizShareEntry.resolve(
        clientData: <String, dynamic>{
          'source': 'open',
          'recipient_name': 'Dev',
          'recipient_number': '+919039081135',
        },
        config: config,
      );

      expect(entry.initialStep, CommwizShareStep.recipientDetails);
      expect(entry.isRecipientLocked, isFalse);
      expect(entry.showPhonebook, isTrue);
      expect(entry.showAddRecipient, isTrue);
      expect(entry.lockedRecipient?.phoneNumber, '+919039081135');
    });

    test('unknown source with prospect number → confirm', () {
      final CommwizShareEntry entry = CommwizShareEntry.resolve(
        clientData: <String, dynamic>{
          'source': 'salesforce',
          'recipient_name': 'Dev',
          'recipient_number': '999',
        },
        config: config,
      );

      expect(entry.initialStep, CommwizShareStep.recipientDetails);
      expect(entry.isRecipientLocked, isFalse);
      expect(entry.lockedRecipient?.phoneNumber, '999');
      expect(entry.lockedRecipient?.sourceType, 'salesforce');
    });

    test('unknown source defaults to open picker', () {
      final CommwizShareEntry entry = CommwizShareEntry.resolve(
        clientData: <String, dynamic>{
          'source': 'unknown',
        },
        config: config,
      );

      expect(entry.initialStep, CommwizShareStep.selectRecipient);
      expect(entry.showPhonebook, isTrue);
      expect(entry.showAddRecipient, isTrue);
    });

    test('empty source with number and name → confirm, not locked', () {
      final CommwizShareEntry entry = CommwizShareEntry.resolve(
        clientData: <String, dynamic>{
          'source': '',
          'recipient_name': 'Dev',
          'recipient_number': '999',
        },
        config: config,
      );

      expect(entry.prospect.source, 'manual');
      expect(entry.initialStep, CommwizShareStep.recipientDetails);
      expect(entry.isRecipientLocked, isFalse);
      expect(entry.showPhonebook, isTrue);
      expect(entry.showAddRecipient, isTrue);
      expect(entry.lockedRecipient?.phoneNumber, '999');
      expect(entry.lockedRecipient?.name, 'Dev');
      expect(entry.lockedRecipient?.sourceType, isNull);
    });

    test('manual source with number and name → confirm, not locked', () {
      final CommwizShareEntry entry = CommwizShareEntry.resolve(
        clientData: <String, dynamic>{
          'source': 'manual',
          'recipient_name': 'Dev',
          'recipient_number': '999',
        },
        config: config,
      );

      expect(entry.prospect.source, 'manual');
      expect(entry.initialStep, CommwizShareStep.recipientDetails);
      expect(entry.isRecipientLocked, isFalse);
      expect(entry.lockedRecipient?.phoneNumber, '999');
      expect(entry.lockedRecipient?.name, 'Dev');
      expect(entry.lockedRecipient?.sourceType, isNull);
    });

    test('empty/manual source without number → selectRecipient', () {
      final CommwizShareEntry empty = CommwizShareEntry.resolve(
        clientData: <String, dynamic>{
          'source': '',
        },
        config: config,
      );
      expect(empty.prospect.source, 'manual');
      expect(empty.initialStep, CommwizShareStep.selectRecipient);
      expect(empty.lockedRecipient, isNull);

      final CommwizShareEntry cold = CommwizShareEntry.resolve(config: config);
      expect(cold.prospect.source, 'manual');
      expect(cold.initialStep, CommwizShareStep.selectRecipient);
    });

    test('plugin valid number in manual mode → confirm with name and number', () {
      final CommwizShareEntry entry = CommwizShareEntry.resolve(
        pluginProspectName: 'Surya',
        pluginProspectNumber: '9039081135',
        config: config,
      );

      expect(entry.prospect.source, 'manual');
      expect(entry.initialStep, CommwizShareStep.recipientDetails);
      expect(entry.isRecipientLocked, isFalse);
      expect(entry.lockedRecipient?.name, 'Surya');
      expect(entry.lockedRecipient?.phoneNumber, '9039081135');
    });

    test('plugin invalid number in manual mode → selectRecipient', () {
      final CommwizShareEntry entry = CommwizShareEntry.resolve(
        pluginProspectName: 'Surya',
        pluginProspectNumber: '123',
        config: config,
      );

      expect(entry.prospect.source, 'manual');
      expect(entry.initialStep, CommwizShareStep.selectRecipient);
      expect(entry.lockedRecipient, isNull);
    });

    test('plugin valid number keeps LMS prospect and flags', () {
      final CommwizShareEntry entry = CommwizShareEntry.resolve(
        leadPayload: const LeadContextPayload(
          correlationId: 'c1',
          firstName: 'Arun',
          lastName: 'S',
          phone: '+919039081135',
          context: 'ctx',
        ),
        pluginProspectName: 'Surya',
        pluginProspectNumber: '8807861025',
        config: config,
      );

      expect(entry.prospect.source, 'lms');
      expect(entry.initialStep, CommwizShareStep.recipientDetails);
      expect(entry.isRecipientLocked, isTrue);
      expect(entry.lockedRecipient?.name, 'Arun S');
      expect(entry.lockedRecipient?.phoneNumber, '+919039081135');
    });

    test('plugin valid number keeps deeplink prospect over parent', () {
      final CommwizShareEntry entry = CommwizShareEntry.resolve(
        clientData: <String, dynamic>{
          'source': 'partner',
          'recipient_name': 'Dev',
          'recipient_number': '999',
        },
        pluginProspectName: 'Surya',
        pluginProspectNumber: '8807861025',
        config: config,
      );

      expect(entry.prospect.source, 'partner');
      expect(entry.initialStep, CommwizShareStep.recipientDetails);
      expect(entry.isRecipientLocked, isFalse);
      expect(entry.lockedRecipient?.name, 'Dev');
      expect(entry.lockedRecipient?.phoneNumber, '999');
    });

    test('plugin empty number keeps LMS prospect and flags', () {
      final CommwizShareEntry entry = CommwizShareEntry.resolve(
        leadPayload: const LeadContextPayload(
          correlationId: 'c1',
          firstName: 'Arun',
          lastName: 'S',
          phone: '+919039081135',
          context: 'ctx',
        ),
        pluginProspectName: 'Surya',
        pluginProspectNumber: '',
        config: config,
      );

      expect(entry.prospect.source, 'lms');
      expect(entry.lockedRecipient?.name, 'Arun S');
      expect(entry.lockedRecipient?.phoneNumber, '+919039081135');
    });
  });
}
