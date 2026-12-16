import 'package:flutter_test/flutter_test.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_template.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_templates_request.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/repositories/template/share_templates_repository.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/view_models/template/select_template_view_model.dart';

ShareTemplate _template({
  required String id,
  required String name,
  bool isDefault = false,
  String body = 'Hi there',
  String footer = "Reply with 'STOP' to unsubscribe",
}) {
  return ShareTemplate(
    id: id,
    name: name,
    contentType: ShareTemplateContentType.image,
    isDefault: isDefault,
    isConsentTemplate: false,
    bodyText: body,
    footerText: footer,
  );
}

ShareTemplatesRequest get _request => const ShareTemplatesRequest(
      recipientPhone: '+919039081135',
      recipientName: 'Arun',
      consentConfirmed: true,
      pluginName: 'digital_visiting_card',
      contentType: CommwizShareContentType.image,
      contentTypeUrl: 'https://example.com/card.png',
      sourceKey: 'manual',
    );

void main() {
  group('SelectTemplateViewModel', () {
    test('selects default template and splits sections', () async {
      final ShareTemplate defaultTemplate = _template(
        id: 'def',
        name: 'Default',
        isDefault: true,
      );
      final ShareTemplate other = _template(id: 'other', name: 'Other');
      final SelectTemplateViewModel vm = SelectTemplateViewModel(
        repository: StubShareTemplatesRepository(
          result: ShareTemplatesResult(
            templates: [other, defaultTemplate],
            count: 2,
            blocked: false,
          ),
        ),
      );

      await vm.load(_request);

      expect(vm.isLoading, isFalse);
      expect(vm.defaultTemplates, [defaultTemplate]);
      expect(vm.otherTemplates, [other]);
      expect(vm.selected, defaultTemplate);
      expect(vm.canSend, isTrue);
      expect(
        vm.availabilityLabel,
        '2 template(s) available for this recipient.',
      );

      vm.select(other);
      expect(vm.selected, other);
      vm.dispose();
    });

    test('openPreview and selectFromPreview', () async {
      final ShareTemplate first = _template(id: 'a', name: 'A', isDefault: true);
      final ShareTemplate second = _template(id: 'b', name: 'B');
      final SelectTemplateViewModel vm = SelectTemplateViewModel(
        repository: StubShareTemplatesRepository(
          result: ShareTemplatesResult(
            templates: [first, second],
            count: 2,
            blocked: false,
          ),
        ),
      );

      await vm.load(_request);
      expect(vm.selected, first);
      expect(vm.previewTemplate, isNull);

      vm.openPreview(second);
      expect(vm.previewTemplate, second);
      expect(vm.selected, first);

      vm.selectFromPreview();
      expect(vm.previewTemplate, isNull);
      expect(vm.selected, second);
      vm.dispose();
    });

    test('stores hasFallback from the templates result', () async {
      final ShareTemplate only = _template(id: 'only', name: 'Only', isDefault: true);
      final SelectTemplateViewModel vm = SelectTemplateViewModel(
        repository: StubShareTemplatesRepository(
          result: ShareTemplatesResult(
            templates: [only],
            count: 1,
            blocked: false,
            hasFallback: true,
          ),
        ),
      );

      await vm.load(_request);

      expect(vm.hasFallback, isTrue);
      expect(vm.selected, only);
      vm.dispose();
    });

    test('blocked response clears selection and sets error', () async {
      final SelectTemplateViewModel vm = SelectTemplateViewModel(
        repository: StubShareTemplatesRepository(
          result: const ShareTemplatesResult(
            templates: <ShareTemplate>[],
            count: 0,
            blocked: true,
            message: 'Recipient is blocked',
          ),
        ),
      );

      await vm.load(_request);

      expect(vm.blocked, isTrue);
      expect(vm.selected, isNull);
      expect(vm.canSend, isFalse);
      expect(vm.error, 'Recipient is blocked');
      vm.dispose();
    });

    test('shouldAutoSend is true when templates are empty and hasFallback', () async {
      final SelectTemplateViewModel vm = SelectTemplateViewModel(
        repository: StubShareTemplatesRepository(
          result: const ShareTemplatesResult(
            templates: <ShareTemplate>[],
            count: 0,
            blocked: false,
            hasFallback: true,
          ),
        ),
      );

      await vm.load(_request);

      expect(vm.hasFallback, isTrue);
      expect(vm.templates, isEmpty);
      expect(vm.shouldSendWithoutTemplate, isTrue);
      expect(vm.shouldAutoSend, isTrue);
      expect(vm.canSend, isFalse);
      vm.dispose();
    });

    test('shouldAutoSend is false when templates are empty without fallback', () async {
      final SelectTemplateViewModel vm = SelectTemplateViewModel(
        repository: StubShareTemplatesRepository(
          result: const ShareTemplatesResult(
            templates: <ShareTemplate>[],
            count: 0,
            blocked: false,
          ),
        ),
      );

      await vm.load(_request);

      expect(vm.shouldSendWithoutTemplate, isFalse);
      expect(vm.shouldAutoSend, isFalse);
      vm.dispose();
    });

    test('shouldAutoSend is true when exactly one template is returned', () async {
      final ShareTemplate only = _template(id: 'only', name: 'Only', isDefault: true);
      final SelectTemplateViewModel vm = SelectTemplateViewModel(
        repository: StubShareTemplatesRepository(
          result: ShareTemplatesResult(
            templates: [only],
            count: 1,
            blocked: false,
          ),
        ),
      );

      await vm.load(_request);

      expect(vm.shouldAutoSend, isTrue);
      expect(vm.selected, only);
      expect(vm.canSend, isTrue);
      vm.dispose();
    });

    test('shouldAutoSend is false when multiple templates are returned', () async {
      final SelectTemplateViewModel vm = SelectTemplateViewModel(
        repository: StubShareTemplatesRepository(
          result: ShareTemplatesResult(
            templates: [
              _template(id: 'a', name: 'A', isDefault: true),
              _template(id: 'b', name: 'B'),
            ],
            count: 2,
            blocked: false,
          ),
        ),
      );

      await vm.load(_request);

      expect(vm.shouldAutoSend, isFalse);
      vm.dispose();
    });

    test('shouldAutoSend is false when blocked', () async {
      final SelectTemplateViewModel vm = SelectTemplateViewModel(
        repository: StubShareTemplatesRepository(
          result: ShareTemplatesResult(
            templates: [
              _template(id: 'only', name: 'Only', isDefault: true),
            ],
            count: 1,
            blocked: true,
            message: 'Recipient is blocked',
          ),
        ),
      );

      await vm.load(_request);

      expect(vm.shouldAutoSend, isFalse);
      vm.dispose();
    });

    test('fetch failure shows generic error', () async {
      final SelectTemplateViewModel vm = SelectTemplateViewModel(
        repository: StubShareTemplatesRepository(
          error: Exception('network'),
        ),
      );

      await vm.load(_request);

      expect(vm.error, 'Could not load templates. Please try again.');
      expect(vm.canSend, isFalse);
      vm.dispose();
    });
  });
}
