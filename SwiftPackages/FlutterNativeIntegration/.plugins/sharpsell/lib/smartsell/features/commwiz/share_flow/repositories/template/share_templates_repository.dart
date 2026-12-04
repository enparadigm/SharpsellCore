import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/share_templates_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_template.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_templates_request.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';

/// Result of `POST /commwiz/share/templates`.
class ShareTemplatesResult {
  const ShareTemplatesResult({
    required this.templates,
    required this.count,
    required this.blocked,
    this.hasFallback = false,
    this.reasonCode,
    this.message,
  });

  final List<ShareTemplate> templates;
  final int count;
  final bool blocked;
  final bool hasFallback;
  final String? reasonCode;
  final String? message;
}

abstract class ShareTemplatesRepository {
  Future<ShareTemplatesResult> fetch(ShareTemplatesRequest request);
}

/// `POST /pyapi/commwiz/share/templates`.
class ApiShareTemplatesRepository implements ShareTemplatesRepository {
  ApiShareTemplatesRepository({required this.api});

  final RestClient api;

  @override
  Future<ShareTemplatesResult> fetch(ShareTemplatesRequest request) async {
    try {
      final ShareTemplatesResponse response = await api.postCommwizShareTemplates(request.toJson());
      final ShareTemplatesData? data = response.data;
      final List<ShareTemplate> templates = (data?.templates ?? const <ShareTemplateDto>[])
          .map(ShareTemplate.fromDto)
          .where((ShareTemplate t) => t.id.isNotEmpty || t.name.isNotEmpty)
          .toList(growable: false);

      return ShareTemplatesResult(
        templates: templates,
        count: data?.count ?? templates.length,
        blocked: data?.blocked ?? false,
        hasFallback: data?.hasFallback ?? false,
        reasonCode: data?.reasonCode,
        message: response.message,
      );
    } catch (e, stackTrace) {
      Log.e('CommWiz - failed to load share templates: $e\n$stackTrace');
      rethrow;
    }
  }
}

/// In-memory stub used for UI development and unit tests.
class StubShareTemplatesRepository implements ShareTemplatesRepository {
  StubShareTemplatesRepository({
    this.result,
    this.error,
    this.delay = Duration.zero,
  });

  final ShareTemplatesResult? result;
  final Object? error;
  final Duration delay;

  @override
  Future<ShareTemplatesResult> fetch(ShareTemplatesRequest request) async {
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }
    if (error != null) {
      throw error!;
    }
    return result ??
        const ShareTemplatesResult(
          templates: <ShareTemplate>[],
          count: 0,
          blocked: false,
        );
  }
}
