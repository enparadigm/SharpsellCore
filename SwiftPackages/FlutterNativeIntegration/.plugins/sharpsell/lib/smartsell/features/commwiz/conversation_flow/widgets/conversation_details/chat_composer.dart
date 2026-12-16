import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/commwiz_alert_card.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_composer_state.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Bottom chat input bar (composer).
///
/// Figma InputContainer (3486:32522) — empty / filled / multiline / reply.
/// When [state] is not `enabled` the input is replaced by a
/// [ComposerStatusNotice] explaining why — deleted recipient, changed business
/// number, or a lapsed 24h window. The old behaviour was that the input
/// is replaced by a notice (a free-form send would come back `422`).
class ChatComposer extends StatefulWidget {
  const ChatComposer({
    this.controller,
    this.focusNode,
    this.replySnippet,
    this.placeholder = 'Type something',
    this.onSend,
    this.onCancelReply,
    this.onKeyboardHide,
    this.state = CommwizComposerState.enabled,
    this.isSending = false,
    this.hasNextConversation = false,
    this.onViewConversation,
    super.key,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;

  /// When non-null, shows the “Replying to …” header.
  final String? replySnippet;

  final String placeholder;

  /// Returns true when the message was accepted, so the field can clear.
  final Future<bool> Function(String text)? onSend;
  final VoidCallback? onCancelReply;
  final VoidCallback? onKeyboardHide;

  /// False when the 24h free-form window has closed.
  /// Whether the input is live, and if not, why — the notice copy comes from
  /// this. Replaces an earlier bare `enabled` bool, which could only express
  /// "closed window" and would have mislabelled a deleted recipient.
  final CommwizComposerState state;

  /// Blocks a second send while the first is in flight.
  final bool isSending;

  /// Forwarded to [ComposerStatusNotice] — see there.
  final bool hasNextConversation;
  final VoidCallback? onViewConversation;

  @override
  State<ChatComposer> createState() => _ChatComposerState();
}

class _ChatComposerState extends State<ChatComposer> {
  TextEditingController? _ownedController;
  FocusNode? _ownedFocus;

  TextEditingController get _controller => widget.controller ?? _ownedController!;
  FocusNode get _focusNode => widget.focusNode ?? _ownedFocus!;

  @override
  void initState() {
    super.initState();
    if (widget.controller == null) {
      _ownedController = TextEditingController();
    }
    if (widget.focusNode == null) {
      _ownedFocus = FocusNode();
    }
    _controller.addListener(_onTextChanged);
  }

  @override
  void didUpdateWidget(covariant ChatComposer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller?.removeListener(_onTextChanged);
      _ownedController?.removeListener(_onTextChanged);
      if (widget.controller == null) {
        _ownedController ??= TextEditingController();
      } else {
        _ownedController?.dispose();
        _ownedController = null;
      }
      _controller.addListener(_onTextChanged);
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    _ownedController?.dispose();
    _ownedFocus?.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    if (mounted) setState(() {});
  }

  bool get _canSend =>
      widget.state.isEnabled && !widget.isSending && _controller.text.trim().isNotEmpty;

  Future<void> _handleSend() async {
    if (!_canSend) return;
    final String text = _controller.text.trim();
    final Future<bool>? result = widget.onSend?.call(text);
    final bool sent = result == null ? false : await result;
    if (sent && mounted) _controller.clear();
  }

  void _handleKeyboardHide() {
    _focusNode.unfocus();
    widget.onKeyboardHide?.call();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.state.isEnabled) {
      return ComposerStatusNotice(
        state: widget.state,
        hasNextConversation: widget.hasNextConversation,
        onViewConversation: widget.onViewConversation,
      );
    }

    final bool hasReply = widget.replySnippet != null && widget.replySnippet!.trim().isNotEmpty;

    return Material(
      color: BrandColors.white,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: BrandColors.white,
          border: Border(
            top: BorderSide(color: BrandColors.grey200),
          ),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: EdgeInsets.all(AppSpacing.spacing12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (hasReply) ...[
                  _ReplyHeader(
                    snippet: widget.replySnippet!.trim(),
                    onCancel: widget.onCancelReply,
                  ),
                  SizedBox(height: AppSpacing.spacing12),
                ],
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _KeyboardHidePill(onTap: _handleKeyboardHide),
                    SizedBox(width: AppSpacing.spacing8),
                    Expanded(
                      // Figma input-container 6264:59463: 40px tall, px spacing8,
                      // py spacing4, hint centered in the box.
                      child: Container(
                        constraints: const BoxConstraints(
                          minHeight: AppSpacing.spacing40,
                        ),
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.spacing8,
                          vertical: AppSpacing.spacing4,
                        ),
                        decoration: BoxDecoration(
                          color: BrandColors.white,
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: BrandColors.grey200),
                        ),
                        child: TextField(
                          controller: _controller,
                          focusNode: _focusNode,
                          minLines: 1,
                          maxLines: 3,
                          enabled: !widget.isSending,
                          keyboardType: TextInputType.multiline,
                          textInputAction: TextInputAction.newline,
                          style: BrandTypography.h4Mob,
                          cursorColor: BrandColors.brandPrimaryLight,
                          decoration: InputDecoration(
                            isCollapsed: true,
                            filled: false,
                            contentPadding: EdgeInsets.zero,
                            hintText: widget.placeholder,
                            hintStyle: BrandTypography.h4Mob.copyWith(
                              color: BrandColors.grey400,
                            ),
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            disabledBorder: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: AppSpacing.spacing8),
                    _SendButton(
                      enabled: _canSend,
                      busy: widget.isSending,
                      onTap: _handleSend,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ReplyHeader extends StatelessWidget {
  const _ReplyHeader({
    required this.snippet,
    this.onCancel,
  });

  final String snippet;
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          'Replying to',
          style: BrandTypography.p3Mob.copyWith(
            color: BrandColors.grey400,
          ),
        ),
        SizedBox(width: AppSpacing.spacing8),
        Expanded(
          child: Text(
            snippet,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: BrandTypography.p1Mob.copyWith(
              color: BrandColors.grey600,
            ),
          ),
        ),
        SizedBox(width: AppSpacing.spacing8),
        GestureDetector(
          onTap: onCancel,
          behavior: HitTestBehavior.opaque,
          child: Text(
            'Cancel',
            style: BrandTypography.p2Mob.copyWith(
              color: BrandColors.brandPrimaryLight,
            ),
          ),
        ),
      ],
    );
  }
}

class _KeyboardHidePill extends StatelessWidget {
  const _KeyboardHidePill({this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: BrandColors.grey100,
      shape: const StadiumBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const StadiumBorder(),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.spacing16,
            vertical: AppSpacing.spacing6,
          ),
          child: const Icon(
            Icons.keyboard_hide,
            size: 20,
            color: BrandColors.grey600,
          ),
        ),
      ),
    );
  }
}

class _SendButton extends StatelessWidget {
  const _SendButton({
    required this.enabled,
    this.busy = false,
    this.onTap,
  });

  /// Whether the button itself is tappable — unrelated to the composer's
  /// blocked/unblocked state; this is just "is there text to send".
  final bool enabled;

  final bool busy;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: enabled ? BrandColors.brandPrimaryLight : BrandColors.grey200,
      shape: const CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: enabled ? onTap : null,
        customBorder: const CircleBorder(),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.spacing8),
          child: busy
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : Icon(
                  Icons.send_outlined,
                  size: 24,
                  color: enabled ? BrandColors.white : BrandColors.grey400,
                ),
        ),
      ),
    );
  }
}

/// Replaces the input when the composer is blocked.
///
/// Figma `4267:53655` → the bar keeps its white fill and 1px `grey2` top
/// border and pads 12 on every side; the `Alerts` card sits inside that inset
/// with radius 8 and a uniform 8 padding, icon/text at gap 8 and title/body at
/// gap 2.
///
/// One widget for all four reasons — only the copy and the severity differ, and
/// both live on [CommwizComposerState] rather than being buried here.
class ComposerStatusNotice extends StatelessWidget {
  const ComposerStatusNotice({
    required this.state,
    super.key,
    this.hasNextConversation = false,
    this.onViewConversation,
  });

  final CommwizComposerState state;

  /// True when `next_conversation_id` is set, which selects the wording that
  /// links onward instead of telling the seller to start over.
  final bool hasNextConversation;

  /// Opens the thread that superseded this one. When null the link renders as
  /// plain text — the copy still reads correctly without it.
  final VoidCallback? onViewConversation;

  @override
  Widget build(BuildContext context) {
    final String? title = state.title;
    final String? body = state.body(hasNextConversation: hasNextConversation);
    if (title == null && body == null) return const SizedBox.shrink();

    return SafeArea(
      top: false,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: BrandColors.white,
          border: Border(top: BorderSide(color: BrandColors.grey200)),
        ),
        padding: EdgeInsets.all(AppSpacing.spacing12),
        child: CommwizAlertCard(
          severity: state.severity,
          title: title,
          body: body,
          linkLabel: state.linkLabel(hasNextConversation: hasNextConversation),
          onLinkTap: onViewConversation,
        ),
      ),
    );
  }
}
