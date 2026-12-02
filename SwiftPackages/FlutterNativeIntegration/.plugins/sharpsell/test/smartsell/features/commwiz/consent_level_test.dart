import 'package:flutter_test/flutter_test.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/share_config_response.dart';

void main() {
  group('ConsentLevel', () {
    test('fromApi maps every documented level', () {
      expect(ConsentLevel.fromApi(-1), ConsentLevel.withdrawn);
      expect(ConsentLevel.fromApi(0), ConsentLevel.notSet);
      expect(ConsentLevel.fromApi(1), ConsentLevel.implicit);
      expect(ConsentLevel.fromApi(2), ConsentLevel.sellerConfirmed);
      expect(ConsentLevel.fromApi(3), ConsentLevel.explicit);
    });

    test('fromApi returns null for null or unknown values', () {
      expect(ConsentLevel.fromApi(null), isNull);
      expect(ConsentLevel.fromApi(99), isNull);
    });

    test('labels match product names', () {
      expect(ConsentLevel.notSet.label, 'Not set');
      expect(ConsentLevel.implicit.label, 'Implicit');
      expect(ConsentLevel.sellerConfirmed.label, 'Seller-confirmed');
      expect(ConsentLevel.explicit.label, 'Explicit');
      expect(ConsentLevel.withdrawn.label, 'Withdrawn');
    });

    test('isOptedOut and isGranted helpers', () {
      expect(ConsentLevel.isOptedOut(-1), isTrue);
      expect(ConsentLevel.isOptedOut(2), isFalse);
      expect(ConsentLevel.implicit.isGranted, isTrue);
      expect(ConsentLevel.sellerConfirmed.isGranted, isTrue);
      expect(ConsentLevel.explicit.isGranted, isTrue);
      expect(ConsentLevel.notSet.isGranted, isFalse);
      expect(ConsentLevel.withdrawn.isGranted, isFalse);
    });
  });

  group('ShareConfigConsentLevel', () {
    test('fromApi maps 1–3 and treats everything else as unknown', () {
      expect(
        ShareConfigConsentLevel.fromApi(1),
        ShareConfigConsentLevel.preClearedConsent,
      );
      expect(
        ShareConfigConsentLevel.fromApi(2),
        ShareConfigConsentLevel.sellerCleared,
      );
      expect(
        ShareConfigConsentLevel.fromApi(3),
        ShareConfigConsentLevel.recipientCleared,
      );
      expect(
        ShareConfigConsentLevel.fromApi(null),
        ShareConfigConsentLevel.unknown,
      );
      expect(
        ShareConfigConsentLevel.fromApi(0),
        ShareConfigConsentLevel.unknown,
      );
      expect(
        ShareConfigConsentLevel.fromApi(99),
        ShareConfigConsentLevel.unknown,
      );
    });

    test('CommwizShareConfigData.mappedConsentFlag uses fromApi', () {
      expect(
        CommwizShareConfigData(consentFlag: 2).mappedConsentFlag,
        ShareConfigConsentLevel.sellerCleared,
      );
      expect(
        CommwizShareConfigData().mappedConsentFlag,
        ShareConfigConsentLevel.unknown,
      );
    });
  });
}
