import 'package:flutter/foundation.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_recipient.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_template.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_templates_request.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/repositories/template/share_templates_repository.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_error_reporter.dart';

/// Loads and selects WhatsApp templates for the Choose Template step.
class SelectTemplateViewModel extends ChangeNotifier {
  SelectTemplateViewModel({
    required ShareTemplatesRepository repository,
  }) : _repository = repository;

  final ShareTemplatesRepository _repository;

  List<ShareTemplate> _templates = const <ShareTemplate>[];
  ShareTemplate? _selected;
  ShareTemplate? _previewTemplate;
  bool _isLoading = false;
  bool _isLoaded = false;
  bool _blocked = false;
  bool _hasFallback = false;
  String? _reasonCode;
  String? _error;
  int _count = 0;
  int _loadGeneration = 0;

  bool get isLoading => _isLoading;
  bool get isLoaded => _isLoaded;
  bool get blocked => _blocked;
  bool get hasFallback => _hasFallback;
  String? get reasonCode => _reasonCode;
  String? get error => _error;
  int get count => _count;
  ShareTemplate? get selected => _selected;

  /// Template currently shown in the full-sheet preview, or `null`.
  ShareTemplate? get previewTemplate => _previewTemplate;
  List<ShareTemplate> get templates => List<ShareTemplate>.unmodifiable(_templates);

  List<ShareTemplate> get defaultTemplates =>
      _templates.where((ShareTemplate t) => t.isDefault).toList(growable: false);

  List<ShareTemplate> get otherTemplates =>
      _templates.where((ShareTemplate t) => !t.isDefault).toList(growable: false);

  String get availabilityLabel {
    final int n = _count > 0 ? _count : _templates.length;
    return '$n template(s) available for this recipient.';
  }

  bool get canSend => !_isLoading && !_blocked && _selected != null && _templates.isNotEmpty;

  /// Empty list + `has_fallback` — send without `template_id`.
  bool get shouldSendWithoutTemplate =>
      !_blocked && _error == null && _hasFallback && _templates.isEmpty;

  /// Skip the list and send immediately.
  bool get shouldAutoSend =>
      shouldSendWithoutTemplate ||
      (!_blocked && _error == null && _templates.length == 1 && _selected != null);

  bool isSelected(ShareTemplate template) => _selected?.id == template.id;

  /// Loads templates for the current share recipient and content.
  Future<void> loadFromShare({
    required ShareRecipient? recipient,
    required bool consentConfirmed,
    required String pluginName,
    required CommwizShareContentType contentType,
    required String contentTypeUrl,
    String? sourceKey,
  }) {
    return load(
      ShareTemplatesRequest.fromRecipient(
        recipient: recipient,
        consentConfirmed: consentConfirmed,
        sourceKey: sourceKey,
        pluginName: pluginName,
        contentType: contentType,
        contentTypeUrl: contentTypeUrl,
      ),
    );
  }

  Future<void> load(ShareTemplatesRequest request) async {
    final int generation = ++_loadGeneration;
    _isLoading = true;
    _error = null;
    _blocked = false;
    _hasFallback = false;
    _reasonCode = null;
    notifyListeners();

    try {
      final ShareTemplatesResult result = await _repository.fetch(request);
      if (generation != _loadGeneration) return;

      _templates = result.templates;
      _count = result.count;
      _blocked = result.blocked;
      _hasFallback = result.hasFallback;
      _reasonCode = result.reasonCode;
      _isLoaded = true;
      _isLoading = false;

      if (_blocked) {
        _selected = null;
        _previewTemplate = null;
        _error = (result.message ?? '').trim().isNotEmpty
            ? result.message
            : 'Templates are not available for this recipient.';
      } else {
        _selected = _pickInitialSelection(_templates);
      }
      notifyListeners();
    } catch (e, stackTrace) {
      if (generation != _loadGeneration) return;
      _isLoading = false;
      _isLoaded = true;
      _templates = const <ShareTemplate>[];
      _selected = null;
      _previewTemplate = null;
      _error = 'Could not load templates. Please try again.';
      reportCommwizFailure('loadTemplates', e, stackTrace);
      notifyListeners();
    }
  }

  void select(ShareTemplate template) {
    if (_blocked || _selected?.id == template.id) return;
    _selected = template;
    notifyListeners();
  }

  /// Opens the WhatsApp-style preview overlay for [template] (eye icon).
  void openPreview(ShareTemplate template) {
    _previewTemplate = template;
    notifyListeners();
  }

  /// Dismisses the preview and returns to the template list.
  void closePreview() {
    if (_previewTemplate == null) return;
    _previewTemplate = null;
    notifyListeners();
  }

  /// Selects the previewed template and closes the preview.
  void selectFromPreview() {
    final ShareTemplate? preview = _previewTemplate;
    if (preview == null || _blocked) return;
    _selected = preview;
    _previewTemplate = null;
    notifyListeners();
  }

  /// First default template, else the first in the list.
  ShareTemplate? _pickInitialSelection(List<ShareTemplate> templates) {
    if (templates.isEmpty) return null;
    for (final ShareTemplate template in templates) {
      if (template.isDefault) return template;
    }
    return templates.first;
  }
}
