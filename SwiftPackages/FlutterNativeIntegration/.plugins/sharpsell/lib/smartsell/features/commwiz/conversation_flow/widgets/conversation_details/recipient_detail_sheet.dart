import 'package:flutter/material.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/commwiz_alert_card.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/recipient_avatar.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_composer_state.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/utils/recipient_field_validators.dart';
import 'package:sharpsell/standard_components/page_header.dart';
import 'package:sharpsell/standard_components/primary_popup.dart';
import 'package:sharpsell/standard_components/sharpsell_dynamic_sheet.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Recipient profile hosted in [SharpsellDynamicSheet] as a dialog on all
/// breakpoints (mobile and web).
///
/// Figma: Recipient Detail (`4267:53949` default, `4267:53978` locked,
/// `4267:54037` dirty).
class RecipientDetailSheet {
  RecipientDetailSheet._();

  static Future<void> show({
    required BuildContext context,
    required String recipientName,
    required Future<({bool success, String? message})> Function(String name)
        onSave,
    String? phoneNumber,
    String? source,
    bool canEditName = true,
    String? previousConversationId,
    VoidCallback? onViewPreviousConversation,
  }) async {
    await showDialog<void>(
      context: context,
      useRootNavigator: true,
      builder: (BuildContext ctx) => PrimaryPopup(
        child: Dialog(
          insetPadding: EdgeInsets.all(AppSpacing.spacing16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: _RecipientDetailBody(
            recipientName: recipientName,
            phoneNumber: phoneNumber,
            source: source,
            canEditName: canEditName,
            onSave: onSave,
            previousConversationId: previousConversationId,
            onViewPreviousConversation: onViewPreviousConversation,
          ),
        ),
      ),
    );
  }
}

class _RecipientDetailBody extends StatefulWidget {
  const _RecipientDetailBody({
    required this.recipientName,
    required this.canEditName,
    required this.onSave,
    this.phoneNumber,
    this.source,
    this.previousConversationId,
    this.onViewPreviousConversation,
  });

  final String recipientName;
  final String? phoneNumber;
  final String? source;
  final bool canEditName;
  final String? previousConversationId;
  final VoidCallback? onViewPreviousConversation;
  final Future<({bool success, String? message})> Function(String name) onSave;

  @override
  State<_RecipientDetailBody> createState() => _RecipientDetailBodyState();
}

class _RecipientDetailBodyState extends State<_RecipientDetailBody> {
  late final TextEditingController _numberController;
  late final TextEditingController _nameController;
  bool _isSaving = false;

  String get _originalName => widget.recipientName.trim();

  String get _currentName => _nameController.text.trim();

  bool get _isDirty =>
      widget.canEditName && _currentName != _originalName;

  bool isValidationFailed = false;

  bool get _canSubmit =>
      widget.canEditName &&
          !_isSaving &&
          !isValidationFailed &&
          _isDirty;

  @override
  void initState() {
    super.initState();
    _numberController = TextEditingController(text: widget.phoneNumber ?? '');
    _nameController = TextEditingController(text: widget.recipientName)
      ..addListener(_onNameChanged);
  }

  void _onNameChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _numberController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _onSave() async {
    if (!_canSubmit) return;
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() => _isSaving = true);
    final ({bool success, String? message}) result =
    await widget.onSave(_currentName);
    if (!mounted) return;
    setState(() => _isSaving = false);
    final String? message = result.message?.trim();
    if (message != null && message.isNotEmpty) {
      ToastNew.show(
        context: context,
        title: message,
        type: result.success ? ToastType.success : ToastType.error,
      );
    }
    if (result.success) {
      RouterCommands.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SharpsellDynamicSheet(
      headerSettings: ModalHeaderSettings(
        heading: 'Recipient Detail',
        tag: widget.source,
        showCloseButton: true,
      ),
      footerSettings: ModalFooterSettings(
        linkButton: SharpsellButtonSettings(
          text: 'Cancel',
          onTap: () => RouterCommands.pop(context),
        ),
        accentButton: SharpsellButtonSettings(
          text: 'Save',
          onTap: _canSubmit ? _onSave : null,
        ),
      ),
      isForDialog: true,
      isDividedEnabled: true,
      isPaddingRequired: false,
      shouldPopOnAction: false,
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.spacing16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: RecipientAvatar(
                  name: widget.recipientName,
                  phoneNumber: widget.phoneNumber,
                  size: 72,
                  textStyle: BrandTypography.h1Mob,
                ),
              ),
              SizedBox(height: AppSpacing.spacing12),
              SharpsellTextField(
                controller: _numberController,
                enabled: false,
                headerInfo: const HeaderInfo(
                  headingText: 'Recipient Number',
                  showAsterisk: true,
                ),
                inputType: InputFieldType.text,
              ),
              SizedBox(height: AppSpacing.spacing12),
              SharpsellTextField(
                controller: _nameController,
                enabled: widget.canEditName,
                headerInfo: const HeaderInfo(
                  headingText: 'Recipient Name',
                  showAsterisk: true,
                ),
                footerInfo: FooterInfo(
                  characterLimitForUI: isValidationFailed
                      ? RecipientFieldValidators.nameMaxLength+1
                      : null,
                ),
                validator: RecipientFieldValidators.validateName,
                inputType: InputFieldType.text,
                onValidationChanged: (isValid, error) {
                  setState(() {
                    isValidationFailed = !isValid;
                  });
                },
              ),
              if (!isValidationFailed && (_isDirty || !widget.canEditName)) ...[
                SizedBox(height: AppSpacing.spacing4),
                Text(
                  widget.canEditName ? 'Updating this name will change how this recipient appears in your conversation list.' : 'Name can’t be changed due to your company settings.',
                  style: BrandTypography.p1Mob,
                )
              ],
              if (widget.previousConversationId != null) ...[
                SizedBox(height: AppSpacing.spacing12),
                CommwizAlertCard(
                  title: CommwizPreviousConversationNotice.title,
                  body: CommwizPreviousConversationNotice.body,
                  linkLabel: CommwizPreviousConversationNotice.linkLabel,
                  onLinkTap: widget.onViewPreviousConversation == null
                      ? null
                      : () {
                          RouterCommands.pop(context);
                          widget.onViewPreviousConversation!();
                        },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
