import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';
import 'package:sharpsell/smartsell/app/common_widgets/html_text.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/utils/commwiz_share_analytics.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/utils/recipient_field_validators.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/view_models/commwiz_share_view_model.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/view_models/recipient_details/recipient_details_view_model.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/view_models/template/share_send_view_model.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/share_flow_body_loader.dart';
import 'package:sharpsell/smartsell/features/commwiz/utils/commwiz_share_config_helper.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Unified Confirm / Add recipient step.
///
/// Calls `GET /commwiz/share/recipient` with the selected (or seeded) phone:
/// - `is_conversation_exist_for_seller` true → Confirm UI
/// - that flag false / `recipient: null`: `source_key` `manual` → Add;
///   any other `source_key` → Confirm with source-sent name/number
///   (LMS `recipient_name` / `recipient_number`; name stays empty if omitted)
///
/// While in Add, a valid typed number is looked up again. A seller
/// conversation switches this step to Confirm with the API payload.
///
/// **Change Recipient** on Confirm uses the same source as Recipient
/// Name: non-`manual` entry keeps the landing source; `manual` uses the
/// recipient API `source_key`. See
/// [CommwizShareViewModel.showChangeRecipient].
/// **Add new recipient** on the picker is unchanged — still the sheet
/// entry `recipient_mode`.
class RecipientDetailsWidget extends StatefulWidget {
  const RecipientDetailsWidget({super.key});

  @override
  State<RecipientDetailsWidget> createState() => _RecipientDetailsWidgetState();
}

class _RecipientDetailsWidgetState extends State<RecipientDetailsWidget> {
  late final TextEditingController _phoneController;
  late final TextEditingController _nameController;
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    _phoneController = TextEditingController();
    _nameController = TextEditingController();
    WidgetsBinding.instance.addPostFrameCallback((_) => _bootstrap());
  }

  Future<void> _bootstrap() async {
    if (!mounted || _initialized) return;
    _initialized = true;

    final CommwizShareViewModel shareVm = context.read<CommwizShareViewModel>();
    final RecipientDetailsViewModel details = context.read<RecipientDetailsViewModel>();

    await details.resolve(
      selected: shareVm.selectedRecipient,
      seedPhone: shareVm.addRecipientSeedPhone,
      forceLockedConfirm: shareVm.isRecipientLocked || shareVm.confirmOnLookupMiss,
      entrySourceKey: shareVm.sourceKey,
    );
    if (!mounted) return;

    _syncControllers(details);
  }

  void _onBack(BuildContext context, CommwizShareViewModel shareVm) {
    final bool fromAdd = context.read<RecipientDetailsViewModel>().isAddMode;
    if (!shareVm.backToSelectRecipient(fromAdd: fromAdd)) {
      RouterCommands.pop(context, pathParameters: true);
    }
  }

  void _syncControllers(RecipientDetailsViewModel details) {
    if (_phoneController.text != details.phone) {
      _phoneController.text = details.phone;
    }
    if (_nameController.text != details.name) {
      _nameController.text = details.name;
    }
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final RecipientDetailsViewModel details = context.watch<RecipientDetailsViewModel>();
    final CommwizShareViewModel shareVm = context.read<CommwizShareViewModel>();

    // Initial resolve has no form yet. Live lookup (typed 10-digit number)
    // stays on Add New Recipient and only covers that form.
    if (details.isLookingUp || !details.isResolved) {
      return const ShareFlowBodyLoader();
    }

    // Controllers may need a one-shot sync after async resolve.
    if (_phoneController.text != details.phone || _nameController.text != details.name) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _syncControllers(details);
      });
    }

    final Widget form = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (details.lookupError != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.spacing16,
              AppSpacing.spacing8,
              AppSpacing.spacing16,
              0,
            ),
            child: Text(
              details.lookupError!,
              style: BrandTypography.p2Mob.copyWith(color: BrandColors.errorDark),
            ),
          ),
        Flexible(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.spacing16,
              AppSpacing.spacing12,
              AppSpacing.spacing16,
              AppSpacing.spacing12,
            ),
            child: details.isAddMode
                ? _AddRecipientFields(
                    phoneController: _phoneController,
                    nameController: _nameController,
                    details: details,
                  )
                : _ConfirmRecipientFields(
                    nameController: _nameController,
                    details: details,
                    // API source_key is used only when the sheet opened as
                    // manual — same as Recipient Name.
                    showChangeRecipient: shareVm.showChangeRecipientFor(
                      recipientSourceKey: details.resolvedRecipient?.sourceType,
                    ),
                    onChangeRecipient: shareVm.openChangeRecipient,
                  ),
          ),
        ),
        _RecipientFormFooter(
          canContinue: details.canContinue,
          onBack: () => _onBack(context, shareVm),
          onContinue: () => _onContinue(shareVm, details),
        ),
      ],
    );

    if (!details.isLiveLookingUp) return form;

    // Cover only this form. A loose [Center] would grow to the sheet max.
    return Stack(
      children: [
        form,
        const Positioned.fill(child: _LiveLookupLoader()),
      ],
    );
  }

  Future<void> _onContinue(CommwizShareViewModel shareVm, RecipientDetailsViewModel details) async {
    if (details.isAddMode) {
      details.onPhoneChanged(_phoneController.text);
    }
    details.onNameChanged(_nameController.text);
    if (!await details.validateForContinue()) return;

    final recipient = details.toRecipient();
    context.read<CommwizShareAnalytics>().fireConfirmRecipient(
      recipient: recipient,
      entry: shareVm.entry,
    );

    shareVm.continueToTemplates(recipient: recipient, consentGiven: details.consentGiven);
    if (!shareVm.shouldSendFreeformDirectly) return;
    if (!mounted) return;
    context.read<ShareSendViewModel>()
      ..setAnalytics(context.read<CommwizShareAnalytics>())
      ..setEntry(shareVm.entry)
      ..start(
        content: shareVm.content,
        recipient: recipient,
        consentConfirmed: details.consentGiven,
      );
  }
}

FooterInfo? _nameFieldFooter(RecipientDetailsViewModel details) {
  final String? error = details.nameError;
  if (error != null) {
    return FooterInfo(
      footerText: error,
      characterLimitForUI: RecipientFieldValidators.nameMaxLength,
    );
  }
  if (!details.isAddMode &&
      !details.isNameAliasEditable &&
      details.nameAliasChangeHint.isNotEmpty) {
    return FooterInfo(footerText: details.nameAliasChangeHint);
  }
  return null;
}

/// Loader over the Add New Recipient form while a typed number is looked up.
///
/// Parent must be [Positioned.fill] so this stays inside the form and the
/// sheet does not grow to the screen.
class _LiveLookupLoader extends StatelessWidget {
  const _LiveLookupLoader();

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: ColoredBox(
        color: BrandColors.white.withValues(alpha: 0.6),
        child: const Center(child: CircularLoader()),
      ),
    );
  }
}

class _AddRecipientFields extends StatelessWidget {
  const _AddRecipientFields({
    required this.phoneController,
    required this.nameController,
    required this.details,
  });

  final TextEditingController phoneController;
  final TextEditingController nameController;
  final RecipientDetailsViewModel details;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SharpsellTextField(
          controller: phoneController,
          headerInfo: const HeaderInfo(headingText: 'Recipient Number', showAsterisk: true),
          hintText: 'Enter 10 digit recipient number.',
          inputType: InputFieldType.phone,
          validator: RecipientFieldValidators.validatePhone,
          footerInfo: details.phoneError != null
              ? FooterInfo(footerText: details.phoneError)
              : null,
          onTextChanged: (String text, _) {
            details.onPhoneChanged(text);
          },
        ),
        const SizedBox(height: AppSpacing.spacing12),
        SharpsellTextField(
          controller: nameController,
          headerInfo: const HeaderInfo(headingText: 'Recipient Name', showAsterisk: true),
          hintText: 'Enter Recipient Name',
          inputType: InputFieldType.text,
          validator: RecipientFieldValidators.validateName,
          footerInfo: _nameFieldFooter(details),
          onTextChanged: (String text, _) {
            details.onNameChanged(text);
          },
        ),
        if (details.isRecipientOptedOut) ...[
          const SizedBox(height: AppSpacing.spacing16),
          const _OptedOutBanner(),
        ] else if (details.showSellerConsentCheckbox) ...[
          const SizedBox(height: AppSpacing.spacing16),
          _ConsentRow(
            value: details.consentGiven,
            onChanged: details.onConsentChanged,
            header: CommwizShareConfigHelper.consentHeader,
            description: CommwizShareConfigHelper.consentDescription,
          ),
        ],
      ],
    );
  }
}

class _ConfirmRecipientFields extends StatelessWidget {
  const _ConfirmRecipientFields({
    required this.nameController,
    required this.details,
    required this.onChangeRecipient,
    required this.showChangeRecipient,
  });

  final TextEditingController nameController;
  final RecipientDetailsViewModel details;
  final VoidCallback onChangeRecipient;
  final bool showChangeRecipient;

  @override
  Widget build(BuildContext context) {
    final bool showNameAliasHint =
        details.isNameAliasEditable && details.nameAliasChangeHint.isNotEmpty;
    final FooterInfo? phoneFooter = details.phoneError != null
        ? FooterInfo(footerText: details.phoneError)
        : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (showChangeRecipient)
          _FieldLabelRow(
            label: 'Recipient Number',
            trailing: GestureDetector(
              onTap: onChangeRecipient,
              behavior: HitTestBehavior.opaque,
              child: Text(
                'Change Recipient',
                style: BrandTypography.h5Mob.copyWith(color: BrandColors.brandPrimaryLight),
              ),
            ),
          ),
        SharpsellTextField(
          key: ValueKey('confirm-phone-${details.displayPhone}'),
          initialValue: details.displayPhone,
          headerInfo: showChangeRecipient
              ? null
              : const HeaderInfo(headingText: 'Recipient Number', showAsterisk: true),
          enabled: false,
          // text (not phone): phone formatters strip `x` from masked values.
          inputType: InputFieldType.text,
          footerInfo: phoneFooter,
        ),
        const SizedBox(height: AppSpacing.spacing12),
        SharpsellTextField(
          controller: nameController,
          headerInfo: const HeaderInfo(headingText: 'Recipient Name', showAsterisk: true),
          hintText: 'Enter Recipient Name',
          inputType: InputFieldType.text,
          enabled: details.isNameAliasEditable,
          footerInfo: _nameFieldFooter(details),
          autoValidateMode: AutovalidateMode.always,
          validator: RecipientFieldValidators.validateName,
          onTextChanged: details.isNameAliasEditable
              ? (String text, _) {
                  details.onNameChanged(text);
                }
              : null,
        ),
        if (showNameAliasHint) ...[
          const SizedBox(height: AppSpacing.spacing4),
          HtmlText(
            details.nameAliasChangeHint,
            style: BrandTypography.p1Mob.copyWith(color: BrandColors.grey600),
          ),
        ],
        if (details.isRecipientOptedOut) ...[
          const SizedBox(height: AppSpacing.spacing16),
          const _OptedOutBanner(),
        ] else if (details.showSellerConsentCheckbox) ...[
          const SizedBox(height: AppSpacing.spacing12),
          _ConsentRow(
            value: details.consentGiven,
            onChanged: details.onConsentChanged,
            header: CommwizShareConfigHelper.consentHeader,
            description: CommwizShareConfigHelper.consentDescription,
          ),
        ],
      ],
    );
  }
}

class _FieldLabelRow extends StatelessWidget {
  const _FieldLabelRow({required this.label, this.trailing});

  final String label;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.spacing4),
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: [
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: BrandTypography.p2Mob.copyWith(color: BrandColors.grey600),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: AppSpacing.spacing2),
                  child: Text('*', style: BrandTypography.p2Mob.copyWith(color: BrandColors.error)),
                ),
              ],
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

class _ConsentRow extends StatefulWidget {
  const _ConsentRow({
    required this.value,
    required this.onChanged,
    required this.header,
    required this.description,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final String header;
  final String description;

  @override
  State<_ConsentRow> createState() => _ConsentRowState();
}

class _ConsentRowState extends State<_ConsentRow> {
  bool _expanded = false;

  bool get _hasDescription => widget.description.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 20,
          height: 20,
          child: OverflowBox(
            alignment: Alignment.center,
            minWidth: 20,
            minHeight: 20,
            maxWidth: 48,
            maxHeight: 48,
            child: SharpsellCheckbox(
              initialValue: widget.value,
              onChanged: (bool? next) => widget.onChanged(next ?? false),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.spacing8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () => widget.onChanged(!widget.value),
                child: Text(
                  widget.header,
                  style: BrandTypography.p1Mob.copyWith(color: BrandColors.black),
                ),
              ),
              if (_hasDescription && !_expanded)
                GestureDetector(
                  onTap: () => setState(() => _expanded = true),
                  child: Text(
                    'View more',
                    style: BrandTypography.p2Mob.copyWith(color: BrandColors.brandPrimaryLight),
                  ),
                ),
              if (_expanded && _hasDescription) ...[
                const SizedBox(height: AppSpacing.spacing8),
                HtmlText(widget.description, style: BrandTypography.p1Mob),
                const SizedBox(height: AppSpacing.spacing4),
                GestureDetector(
                  onTap: () => setState(() => _expanded = false),
                  child: Text(
                    'View less',
                    style: BrandTypography.p2Mob.copyWith(color: BrandColors.brandPrimaryLight),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// Pinned footer: Back (link) + Continue (filled), equal full-width halves.
///
/// Figma: Confirm / Add Recipient footer — both actions share the row.
class _RecipientFormFooter extends StatelessWidget {
  const _RecipientFormFooter({
    required this.canContinue,
    required this.onBack,
    required this.onContinue,
  });

  final bool canContinue;
  final VoidCallback onBack;
  final VoidCallback onContinue;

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
                  label: 'Continue',
                  state: canContinue ? ButtonState.default_ : ButtonState.disabled,
                  onPressed: canContinue ? onContinue : null,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Opted-out / withdrawn consent banner (recipient_consent_level = -1).
///
/// Figma: Confirm Recipient — Consent revoked / Error State
class _OptedOutBanner extends StatelessWidget {
  const _OptedOutBanner();

  static const String _title = 'Cannot send message.';

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.spacing8),
      decoration: BoxDecoration(
        color: BrandColors.errorLight,
        borderRadius: BorderRadius.circular(AppSpacing.spacing8),
        border: Border.all(color: BrandColors.error),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.warning_amber_outlined, size: 20, color: BrandColors.black),
          const SizedBox(width: AppSpacing.spacing8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_title, style: BrandTypography.p2Mob.copyWith(color: BrandColors.black)),
                const SizedBox(height: AppSpacing.spacing2),
                Text(
                  CommwizShareConfigHelper.consentReoptInMessage,
                  style: BrandTypography.p3Mob.copyWith(color: BrandColors.black),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
