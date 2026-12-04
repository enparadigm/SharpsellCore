import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_template.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_templates_request.dart';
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

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    if (!mounted || _requested) return;
    _requested = true;

    final CommwizShareViewModel shareVm = context.read<CommwizShareViewModel>();
    final SelectTemplateViewModel templatesVm = context.read<SelectTemplateViewModel>();

    await templatesVm.load(
      ShareTemplatesRequest.fromRecipient(
        recipient: shareVm.selectedRecipient,
        consentConfirmed: shareVm.consentGiven,
        sourceKey: shareVm.sourceKey,
        pluginName: shareVm.content.pluginName,
        contentType: shareVm.content.contentType,
        contentTypeUrl: shareVm.content.contentTypeUrl,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final SelectTemplateViewModel vm = context.watch<SelectTemplateViewModel>();
    final CommwizShareViewModel shareVm = context.read<CommwizShareViewModel>();
    final ShareSendViewModel sendVm = context.read<ShareSendViewModel>();

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Flexible(
          child: vm.isLoading
              ? const ShareFlowBodyLoader(fillRemaining: true)
              : _TemplateListBody(vm: vm),
        ),
        _TemplateListFooter(
          canSend: vm.canSend,
          onBack: shareVm.backToRecipientDetails,
          onSend: () {
            final ShareTemplate? selected = vm.selected;
            if (selected == null) return;
            context.read<CommwizShareAnalytics>().fireConfirmTemplate(
                  recipient: shareVm.selectedRecipient,
                  entry: shareVm.entry,
                  template: selected,
                );
            sendVm
              ..setAnalytics(context.read<CommwizShareAnalytics>())
              ..setEntry(shareVm.entry)
              ..start(
                template: selected,
                content: shareVm.content,
                recipient: shareVm.selectedRecipient,
                consentConfirmed: shareVm.consentGiven,
              );
          },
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
    final List<ShareTemplate> defaults = vm.defaultTemplates;
    final List<ShareTemplate> others = vm.otherTemplates;

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.spacing16,
        AppSpacing.spacing8,
        AppSpacing.spacing16,
        AppSpacing.spacing24,
      ),
      children: [
        Text(
          vm.availabilityLabel,
          style: BrandTypography.p1Mob.copyWith(color: BrandColors.grey400),
        ),
        if (vm.error != null) ...[
          const SizedBox(height: AppSpacing.spacing12),
          Text(
            vm.error!,
            style: BrandTypography.p2Mob.copyWith(
              color: BrandColors.errorDark,
            ),
          ),
        ],
        if (defaults.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.spacing16),
          Text(
            'Default Template',
            style: BrandTypography.p2Mob.copyWith(
              color: BrandColors.grey600,
            ),
          ),
          const SizedBox(height: AppSpacing.spacing8),
          ..._cards(defaults),
        ],
        if (others.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.spacing16),
          Text(
            'All templates',
            style: BrandTypography.p2Mob.copyWith(
              color: BrandColors.grey600,
            ),
          ),
          const SizedBox(height: AppSpacing.spacing8),
          ..._cards(others),
        ],
        if (!vm.isLoading && vm.isLoaded && vm.error == null && vm.templates.isEmpty) ...[
          const SizedBox(height: AppSpacing.spacing24),
          Center(
            child: Text(
              'No templates available.',
              style: BrandTypography.p1Mob.copyWith(
                color: BrandColors.grey400,
              ),
            ),
          ),
        ],
      ],
    );
  }

  List<Widget> _cards(List<ShareTemplate> templates) {
    return [
      for (final (int index, ShareTemplate template) in templates.indexed) ...[
        if (index > 0) const SizedBox(height: AppSpacing.spacing12),
        TemplateListCard(
          template: template,
          isSelected: vm.isSelected(template),
          onTap: () => vm.select(template),
          onPreview: () => vm.openPreview(template),
        ),
      ],
    ];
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
        const Divider(height: 1, color: BrandColors.grey200),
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
              const SizedBox(width: AppSpacing.spacing8),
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
