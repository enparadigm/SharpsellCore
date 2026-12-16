import 'package:flutter_test/flutter_test.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/utils/recipient_field_validators.dart';

void main() {
  group('RecipientFieldValidators.validateName', () {
    test('empty', () {
      expect(RecipientFieldValidators.validateName(''), "Can't be empty.");
    });

    test('too short', () {
      expect(
        RecipientFieldValidators.validateName('Ab'),
        'Minimum 3 characters required.',
      );
    });

    test('too long', () {
      expect(
        RecipientFieldValidators.validateName('a' * 81),
        'Maximum 80 characters allowed.',
      );
    });

    test('valid', () {
      expect(RecipientFieldValidators.validateName('Arun'), isNull);
    });
  });

  group('RecipientFieldValidators.validatePhone', () {
    test('empty', () {
      expect(RecipientFieldValidators.validatePhone(''), "Can't be empty.");
    });

    test('invalid short', () {
      expect(
        RecipientFieldValidators.validatePhone('+91-90390'),
        'Mobile number is not valid.',
      );
    });

    test('accepts 10-digit forms with or without +91', () {
      expect(RecipientFieldValidators.validatePhone('8807861025'), isNull);
      expect(RecipientFieldValidators.validatePhone('+918807861025'), isNull);
      expect(RecipientFieldValidators.validatePhone('+91-8807861025'), isNull);
      expect(RecipientFieldValidators.validatePhone('918807861025'), isNull);
      expect(RecipientFieldValidators.validatePhone('+91 8807861025'), isNull);
    });

    test('accepts a leading 0 before a 10-digit mobile', () {
      expect(RecipientFieldValidators.validatePhone('08807861025'), isNull);
      expect(RecipientFieldValidators.validatePhone('099876 55432'), isNull);
      expect(RecipientFieldValidators.validatePhone('0 99876 55432'), isNull);
      expect(RecipientFieldValidators.localMobileDigits('099876 55432'), '9987655432');
    });

    test('rejects non-10-digit local numbers', () {
      expect(
        RecipientFieldValidators.validatePhone('880786102'),
        'Mobile number is not valid.',
      );
      expect(
        RecipientFieldValidators.validatePhone('+911111111111'),
        'Mobile number is not valid.',
      );
    });

    test('masked numbers do not fail', () {
      expect(
        RecipientFieldValidators.validatePhone('+91-xxxxxx1135'),
        isNull,
      );
      expect(
        RecipientFieldValidators.validatePhone('7405******'),
        isNull,
      );
      expect(
        RecipientFieldValidators.validatePhone('+91-7405xxxxxx'),
        isNull,
      );
    });
  });

  group('RecipientFieldValidators.formatPhoneForMaskedDisplay', () {
    test('shows the API masked string as-is', () {
      expect(
        RecipientFieldValidators.formatPhoneForMaskedDisplay('7405******'),
        '7405******',
      );
      expect(
        RecipientFieldValidators.formatPhoneForMaskedDisplay('+91-xxxxxx1135'),
        '+91-xxxxxx1135',
      );
    });

    test('apiMaskedPhone keeps only already-masked API values', () {
      expect(RecipientFieldValidators.apiMaskedPhone('7624******'), '7624******');
      expect(RecipientFieldValidators.apiMaskedPhone('7624820444'), isNull);
      expect(RecipientFieldValidators.apiMaskedPhone(''), isNull);
    });

    test('isMaskedPhone detects * and x runs', () {
      expect(RecipientFieldValidators.isMaskedPhone('7405******'), isTrue);
      expect(RecipientFieldValidators.isMaskedPhone('+91-xxxxxx1135'), isTrue);
      expect(RecipientFieldValidators.isMaskedPhone('9039081135'), isFalse);
    });
  });

  group('RecipientFieldValidators.preferUnmaskedPhone', () {
    test('prefers unmasked over a masked recipient_phone', () {
      expect(
        RecipientFieldValidators.preferUnmaskedPhone(
          fallback: '7624******',
          unmasked: '7624820444',
          maybeMasked: '7624******',
        ),
        '7624820444',
      );
    });

    test('keeps an unmasked phone_number when unmasked key is absent', () {
      expect(
        RecipientFieldValidators.preferUnmaskedPhone(
          fallback: '8807861025',
          maybeMasked: '8807861025',
        ),
        '8807861025',
      );
    });

    test('falls back when only a masked number is present', () {
      expect(
        RecipientFieldValidators.preferUnmaskedPhone(
          fallback: '7624******',
          maybeMasked: '7624******',
        ),
        '7624******',
      );
    });
  });
}
