import 'package:flutter_test/flutter_test.dart';
import 'package:sharpsell/services/contact_service.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_recipient.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/repositories/select_recipient/device_contacts_repository.dart';

void main() {
  group('ContactServiceDeviceContactsRepository.mapDeviceContacts', () {
    test('drops identical name and number duplicates', () {
      const List<DeviceContact> contacts = <DeviceContact>[
        DeviceContact(
          displayName: 'Monika',
          phoneNumbers: <String>['+918344533186', '+918344533186'],
        ),
        DeviceContact(
          displayName: 'Monika',
          phoneNumbers: <String>['+918344533186'],
        ),
      ];

      final List<ShareRecipient> rows =
          ContactServiceDeviceContactsRepository.mapDeviceContacts(contacts);

      expect(rows, hasLength(1));
      expect(rows.single.name, 'Monika');
      expect(rows.single.phoneNumber, '+918344533186');
    });

    test('treats spacing and +91 variants as the same number', () {
      const List<DeviceContact> contacts = <DeviceContact>[
        DeviceContact(
          displayName: 'Moni Jio',
          phoneNumbers: <String>['8072 391 923'],
        ),
        DeviceContact(
          displayName: 'Moni Jio',
          phoneNumbers: <String>['8072391923'],
        ),
        DeviceContact(
          displayName: 'Moon Agiliztech',
          phoneNumbers: <String>['+91 88843 04331', '+918884304331'],
        ),
        DeviceContact(
          displayName: 'Mouli',
          phoneNumbers: <String>['+91 83008 97495'],
        ),
        DeviceContact(
          displayName: 'Mouli',
          phoneNumbers: <String>['+918300897495'],
        ),
      ];

      final List<ShareRecipient> rows =
          ContactServiceDeviceContactsRepository.mapDeviceContacts(contacts);

      expect(rows.map((ShareRecipient r) => r.name).toList(), <String>[
        'Moni Jio',
        'Moon Agiliztech',
        'Mouli',
      ]);
      expect(rows[0].phoneNumber, '8072 391 923');
      expect(rows[1].phoneNumber, '+91 88843 04331');
      expect(rows[2].phoneNumber, '+91 83008 97495');
    });

    test('keeps the same person when they have two different numbers', () {
      const List<DeviceContact> contacts = <DeviceContact>[
        DeviceContact(
          displayName: 'Arun',
          phoneNumbers: <String>['8807861025', '9876543210'],
        ),
      ];

      final List<ShareRecipient> rows =
          ContactServiceDeviceContactsRepository.mapDeviceContacts(contacts);

      expect(rows, hasLength(2));
      expect(rows.map((ShareRecipient r) => r.phoneNumber).toList(), <String>[
        '8807861025',
        '9876543210',
      ]);
    });
  });
}
