import 'package:flutter_test/flutter_test.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/share_config_response.dart';

void main() {
  group('RecipientMode', () {
    test('fromJson maps API strings to enum', () {
      final locked = CommwizExternalSource.fromJson({
        'recipient_mode': 'locked',
      });
      final existingOnly = CommwizExternalSource.fromJson({
        'recipient_mode': 'existing_only',
      });
      final open = CommwizExternalSource.fromJson({
        'recipient_mode': 'open',
      });

      expect(locked.recipientMode, RecipientMode.locked);
      expect(existingOnly.recipientMode, RecipientMode.existingOnly);
      expect(open.recipientMode, RecipientMode.open);
    });

    test('toJson writes API strings', () {
      expect(
        const CommwizExternalSource(recipientMode: RecipientMode.locked)
            .toJson()['recipient_mode'],
        'locked',
      );
      expect(
        const CommwizExternalSource(recipientMode: RecipientMode.existingOnly)
            .toJson()['recipient_mode'],
        'existing_only',
      );
      expect(
        const CommwizExternalSource(recipientMode: RecipientMode.open)
            .toJson()['recipient_mode'],
        'open',
      );
    });

    test('apiValue matches wire format', () {
      expect(RecipientMode.locked.apiValue, 'locked');
      expect(RecipientMode.existingOnly.apiValue, 'existing_only');
      expect(RecipientMode.open.apiValue, 'open');
    });
  });
}
