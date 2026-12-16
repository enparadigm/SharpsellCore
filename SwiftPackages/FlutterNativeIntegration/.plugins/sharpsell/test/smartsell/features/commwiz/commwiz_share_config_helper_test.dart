import 'package:flutter_test/flutter_test.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/share_config_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';

void main() {
  final CommwizShareConfigData config = CommwizShareConfigData(
    isCommwizShareEnabled: true,
    externalSources: const <CommwizExternalSource>[
      CommwizExternalSource(
        sourceKey: 'lms',
        status: true,
      ),
      CommwizExternalSource(
        sourceKey: 'partner',
        status: false,
      ),
    ],
  );

  group('shouldShowInvalidEntryPointToast', () {
    test('false when CommWiz share is disabled, even if source status is false', () {
      expect(
        CommwizShareConfigHelper.shouldShowInvalidEntryPointToast(
          source: 'partner',
          shareConfig: config,
          isCommwizShareEnabled: false,
        ),
        isFalse,
      );
    });

    test('true when CommWiz is enabled and matched source status is false', () {
      expect(
        CommwizShareConfigHelper.shouldShowInvalidEntryPointToast(
          source: 'partner',
          shareConfig: config,
          isCommwizShareEnabled: true,
        ),
        isTrue,
      );
    });

    test('false when CommWiz is enabled and matched source status is true', () {
      expect(
        CommwizShareConfigHelper.shouldShowInvalidEntryPointToast(
          source: 'lms',
          shareConfig: config,
          isCommwizShareEnabled: true,
        ),
        isFalse,
      );
    });

    test('true for unmatched sources', () {
      expect(
        CommwizShareConfigHelper.shouldShowInvalidEntryPointToast(
          source: 'manual',
          shareConfig: config,
          isCommwizShareEnabled: true,
        ),
        isTrue,
      );
    });

    test('true for empty source', () {
      expect(
        CommwizShareConfigHelper.shouldShowInvalidEntryPointToast(
          source: '',
          shareConfig: config,
          isCommwizShareEnabled: true,
        ),
        isTrue,
      );
    });
  });

  group('resolveSourceKey', () {
    final CommwizShareConfigData namedConfig = CommwizShareConfigData(
      externalSources: const <CommwizExternalSource>[
        CommwizExternalSource(
          sourceName: 'PartnerApp',
          sourceKey: 'partner',
        ),
      ],
    );

    test('empty source becomes manual', () {
      expect(CommwizShareConfigHelper.resolveSourceKey('', namedConfig), 'manual');
      expect(CommwizShareConfigHelper.resolveSourceKey(null, namedConfig), 'manual');
    });

    test('source_name is replaced with source_key', () {
      expect(
        CommwizShareConfigHelper.resolveSourceKey('PartnerApp', namedConfig),
        'partner',
      );
    });

    test('source_key is kept', () {
      expect(
        CommwizShareConfigHelper.resolveSourceKey('partner', namedConfig),
        'partner',
      );
    });

    test('unmatched source is kept', () {
      expect(
        CommwizShareConfigHelper.resolveSourceKey('salesforce', namedConfig),
        'salesforce',
      );
    });
  });
}
