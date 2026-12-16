import 'package:sharpsell/services/contact_service.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_recipient.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/utils/recipient_field_validators.dart';

/// Loads the device phonebook for the Select Recipient step.
abstract class DeviceContactsRepository {
  Future<List<ShareRecipient>> fetch();
}

/// Wraps [ContactService.getDeviceContacts].
class ContactServiceDeviceContactsRepository implements DeviceContactsRepository {
  @override
  Future<List<ShareRecipient>> fetch() async {
    final List<DeviceContact> contacts = await ContactService.getDeviceContacts();
    return mapDeviceContacts(contacts);
  }

  /// One row per unique local number. Spacing / `+91` variants of the same
  /// phone collapse so the picker does not list duplicates.
  static List<ShareRecipient> mapDeviceContacts(List<DeviceContact> contacts) {
    final List<ShareRecipient> recipients = <ShareRecipient>[];
    final Set<String> seenPhones = <String>{};

    for (final DeviceContact contact in contacts) {
      for (final String phone in contact.phoneNumbers) {
        final String trimmedPhone = phone.trim();
        if (trimmedPhone.isEmpty) continue;
        final String key = RecipientFieldValidators.localMobileDigits(trimmedPhone);
        if (key.isEmpty || !seenPhones.add(key)) continue;
        recipients.add(
          ShareRecipient(
            name: contact.displayName,
            phoneNumber: trimmedPhone,
            source: ShareRecipientSource.phonebook,
          ),
        );
      }
    }

    return recipients;
  }
}

/// Injectable fake for unit tests.
class FakeDeviceContactsRepository implements DeviceContactsRepository {
  FakeDeviceContactsRepository({
    this.contacts = const <ShareRecipient>[],
    this.delay = Duration.zero,
  });

  final List<ShareRecipient> contacts;
  final Duration delay;

  @override
  Future<List<ShareRecipient>> fetch() async {
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }
    return List<ShareRecipient>.from(contacts);
  }
}
