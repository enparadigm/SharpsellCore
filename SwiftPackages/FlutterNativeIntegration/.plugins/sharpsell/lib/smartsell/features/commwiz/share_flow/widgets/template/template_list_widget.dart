import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_template.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/utils/commwiz_share_analytics.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/view_models/commwiz_share_view_model.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/view_models/template/select_template_view_model.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/view_models/template/share_send_view_model.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/share_flow_body_loader.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/template/template_list_card.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Choose Template step: default + all templates, then Send on WhatsApp.
///

class TemplateListWidget extends StatefulWidget {
  const TemplateListWidget({super.key});

  @override
  State<TemplateListWidget> createState() => _TemplateListWidgetState();
}

class _TemplateListWidgetState extends State<TemplateListWidget> {
  bool _requested = false;
  bool _autoSendStarted = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    if (!mounted || _requested) return;
    _requested = true;
    if (context.read<ShareSendViewModel>().isActive) return;

    final CommwizShareViewModel shareVm = context.read<CommwizShareViewModel>();
    final SelectTemplateViewModel templatesVm = context.read<SelectTemplateViewModel>();

    await templatesVm.loadFromShare(
      recipient: shareVm.selectedRecipient,
      consentConfirmed: shareVm.consentGiven,
      sourceKey: shareVm.sourceKey,
      pluginName: shareVm.content.pluginName,
      contentType: shareVm.content.contentType,
      contentTypeUrl: shareVm.content.contentTypeUrl,
    );
    if (!mounted) return;
    _maybeAutoSend();
  }

  /// Auto-send when exactly one template is available, or when the API
  /// returns no templates with `has_fallback`.
  void _maybeAutoSend() {
    if (_autoSendStarted) return;
    final ShareSendViewModel sendVm = context.read<ShareSendViewModel>();
    if (sendVm.isActive) return;
    final SelectTemplateViewModel templatesVm = context.read<SelectTemplateViewModel>();
    if (!templatesVm.shouldAutoSend) return;
    if (templatesVm.shouldSendWithoutTemplate) {
      _autoSendStarted = true;
      _startSend();
      return;
    }
    final ShareTemplate? template = templatesVm.selected;
    if (template == null) return;

    _autoSendStarted = true;
    _startSend(template: template);
  }

  void _startSend({ShareTemplate? template}) {
    final CommwizShareViewModel shareVm = context.read<CommwizShareViewModel>();
    final CommwizShareAnalytics analytics = context.read<CommwizShareAnalytics>();
    if (template != null) {
      analytics.fireConfirmTemplate(
        recipient: shareVm.selectedRecipient,
        entry: shareVm.entry,
        template: template,
      );
    }
    context.read<ShareSendViewModel>()
      ..setAnalytics(analytics)
      ..setEntry(shareVm.entry)
      ..start(
        template: template,
        content: shareVm.content,
        recipient: shareVm.selectedRecipient,
        consentConfirmed: shareVm.consentGiven,
      );
  }

  @override
  Widget build(BuildContext context) {
    final SelectTemplateViewModel vm = context.watch<SelectTemplateViewModel>();
    final CommwizShareViewModel shareVm = context.read<CommwizShareViewModel>();
    final bool hideList = vm.isLoading || vm.shouldAutoSend;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Flexible(
          child:
              hideList ? const ShareFlowBodyLoader(fillRemaining: true) : _TemplateListBody(vm: vm),
        ),
        if (!vm.shouldAutoSend)
          Container(
            color: BrandColors.white,
            child: _TemplateListFooter(
              canSend: vm.canSend,
              onBack: shareVm.backToRecipientDetails,
              onSend: () {
                final ShareTemplate? selected = vm.selected;
                if (selected == null) return;
                _startSend(template: selected);
              },
            ),
          ),
      ],
    );
  }
}

class _TemplateListBody extends StatelessWidget {
  const _TemplateListBody({required this.vm});

  final SelectTemplateViewModel vm;

  @override
  Widget build(BuildContext context) {
    if (_showEmptyState(vm)) {
      return const _TemplateListEmptyState();
    }

    final List<ShareTemplate> defaults = vm.defaultTemplates;
    final List<ShareTemplate> others = vm.otherTemplates;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.spacing16,
            vertical: AppSpacing.spacing12,
          ),
          decoration: const BoxDecoration(
            color: BrandColors.white,
            border: Border(
              bottom: BorderSide(color: BrandColors.grey100),
            ),
          ),
          child: Text(
            vm.availabilityLabel,
            style: BrandTypography.p1Mob.copyWith(
              color: BrandColors.grey800,
            ),
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.only(bottom: AppSpacing.spacing8),
            children: [
              if (vm.error != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.spacing16,
                    AppSpacing.spacing12,
                    AppSpacing.spacing16,
                    0,
                  ),
                  child: Text(
                    vm.error!,
                    style: BrandTypography.p2Mob.copyWith(
                      color: BrandColors.errorDark,
                    ),
                  ),
                ),
              if (defaults.isNotEmpty) ...[
                _sectionTitle('Default Template', top: AppSpacing.spacing16),
                ..._cards(defaults),
              ],
              if (others.isNotEmpty) ...[
                _sectionTitle('All templates', top: AppSpacing.spacing8),
                ..._cards(others),
              ],
            ],
          ),
        ),
      ],
    );
  }

  /// Empty list or L3 deadlock (`blocked` with no templates). Load failures
  /// keep the error line in the list instead. `has_fallback` auto-sends.
  bool _showEmptyState(SelectTemplateViewModel vm) {
    return !vm.isLoading &&
        vm.isLoaded &&
        vm.templates.isEmpty &&
        !vm.hasFallback &&
        (vm.error == null || vm.blocked);
  }

  List<Widget> _cards(List<ShareTemplate> templates) {
    return [
      for (final (int index, ShareTemplate template) in templates.indexed) ...[
        if (index > 0) const SizedBox(height: AppSpacing.spacing12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spacing16),
          child: TemplateListCard(
            template: template,
            isSelected: vm.isSelected(template),
            onTap: () => vm.select(template),
            onPreview: () => vm.openPreview(template),
          ),
        ),
      ],
    ];
  }

  Widget _sectionTitle(String label, {required double top}) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.spacing16,
        top,
        AppSpacing.spacing16,
        AppSpacing.spacing8,
      ),
      child: Text(
        label,
        style: BrandTypography.p2Mob.copyWith(color: BrandColors.grey600),
      ),
    );
  }
}

/// Centered empty state when no WhatsApp templates match this media/recipient.
///
/// Figma: Choose template empty — node `4267:61427`.
class _TemplateListEmptyState extends StatelessWidget {
  const _TemplateListEmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: SmartsellSpacingConstants.maxWidthConstant),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.spacing16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 120,
                height: 120,
                child: SvgPicture.asset(
                  'assets/images/no_content.svg',
                  package: 'sharpsell',
                  width: 120,
                  height: 120,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: AppSpacing.spacing12),
              Text(
                'No templates found!',
                style: BrandTypography.h3Mob.copyWith(
                  color: BrandColors.black,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.spacing8),
              Text(
                'Sorry, there are no appropriate templates available '
                'for this media for this recipient. Please contact your admin.',
                style: BrandTypography.p1Mob.copyWith(
                  color: BrandColors.black,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TemplateListFooter extends StatelessWidget {
  const _TemplateListFooter({
    required this.canSend,
    required this.onBack,
    required this.onSend,
  });

  final bool canSend;
  final VoidCallback onBack;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Divider(height: 1, color: BrandColors.grey100),
        Padding(
          padding: const EdgeInsets.all(AppSpacing.spacing16),
          child: Row(
            children: [
              Expanded(
                child: SharpsellButton(
                  hierarchy: ButtonHierarchy.text,
                  label: 'Back',
                  onPressed: onBack,
                ),
              ),
              const SizedBox(width: AppSpacing.spacing12),
              Expanded(
                child: SharpsellButton(
                  hierarchy: ButtonHierarchy.filled,
                  label: 'Send on Whatsapp',
                  state: canSend ? ButtonState.default_ : ButtonState.disabled,
                  onPressed: canSend ? onSend : null,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
