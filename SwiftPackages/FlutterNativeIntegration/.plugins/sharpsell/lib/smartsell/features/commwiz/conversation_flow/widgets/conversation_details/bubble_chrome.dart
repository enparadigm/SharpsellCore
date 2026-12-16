import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_more_button.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_reaction.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/ui/chat_reaction.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_action_menu.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
import 'package:sharpsell_design_library/app/app.dart';

export 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_action_menu.dart'
    show BubbleMenuAction, BubbleMenuOption;

/// Shared shell for chat bubbles: alignment, fill, radius, tail, more menu,
/// and optional reaction chip.
class BubbleChrome extends StatelessWidget {
  const BubbleChrome({
    required this.direction,
    required this.child,
    this.padding,
    this.clipContent = true,
    this.showTail = true,
    this.showMoreButton = true,
    this.onMorePressed,
    this.menuActions = const [],
    this.reactions = const [],
    this.onReactionTap,
    this.quotedName,
    this.quotedText,
    this.onQuoteTap,
    super.key,
  });

  static const double maxBubbleWidth = 287;
  static const double bubbleRadius = 12;

  /// Figma bubble shell: px/pt `spacing4`, pb `spacing6`.
  static const EdgeInsets shellPadding = EdgeInsets.fromLTRB(
    AppSpacing.spacing4,
    AppSpacing.spacing4,
    AppSpacing.spacing4,
    AppSpacing.spacing6,
  );

  /// Figma "Message + Padding" inside the shell: px `spacing6`, pt `spacing4`.
  static const EdgeInsets messagePadding = EdgeInsets.fromLTRB(
    AppSpacing.spacing6,
    AppSpacing.spacing4,
    AppSpacing.spacing6,
    0,
  );

  /// Figma reaction sits 4px over the bubble's bottom edge.
  static const double reactionOverlap = AppSpacing.spacing4;

  final CommwizDirection direction;
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final bool clipContent;
  final bool showTail;
  final bool showMoreButton;
  final VoidCallback? onMorePressed;
  final List<BubbleMenuOption> menuActions;

  /// Reactions shown under the bubble (empty = no chip; UI caps at 2).
  final List<ChatReaction> reactions;
  final VoidCallback? onReactionTap;

  /// Quoted-reply strip inside the bubble. Shown when [quotedText] is set.
  final String? quotedName;
  final String? quotedText;
  final VoidCallback? onQuoteTap;

  bool get _isOutbound => direction.isOutbound;
  bool get _hasReactions => reactions.isNotEmpty;
  bool get _hasQuote => quotedText?.trim().isNotEmpty ?? false;

  @override
  Widget build(BuildContext context) {
    // Figma `Primary/PrimaryLight10%Opaque` — brand secondary at 10% over
    // white, not 15%. The border is the 20% step, not 30%.
    final Color fillColor = _isOutbound
        ? Color.alphaBlend(
            BrandColors.brandSecondaryLight10,
            BrandColors.white,
          )
        : BrandColors.white;
    final Color borderColor = _isOutbound ? BrandColors.brandSecondaryLight20 : BrandColors.grey200;

    final EdgeInsetsGeometry contentPadding = padding ?? shellPadding;

    final Widget innerChild = _hasQuote
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.spacing2),
                child: GestureDetector(
                  onTap: onQuoteTap,
                  behavior: HitTestBehavior.opaque,
                  child: _QuoteStrip(
                    name: quotedName?.trim() ?? '',
                    text: quotedText!.trim(),
                    isOutbound: _isOutbound,
                  ),
                ),
              ),
              child,
            ],
          )
        : child;

    final Widget content = Padding(padding: contentPadding, child: innerChild);

    final Widget bubble = ConstrainedBox(
      constraints: const BoxConstraints(
        minWidth: 88,
        maxWidth: maxBubbleWidth,
      ),
      child: CustomPaint(
        painter: _BubbleShapePainter(
          fillColor: fillColor,
          borderColor: borderColor,
          isOutbound: _isOutbound,
          showTail: showTail,
        ),
        child: clipContent
            ? ClipPath(
                clipper: const _BubbleBodyClipper(),
                child: content,
              )
            : content,
      ),
    );

    // The painter draws the tail outside this box. Keep this Stack unclipped so
    // the 7.5 px Figma overhang remains part of the visible silhouette.
    final Widget bubbleWithTail = showTail
        ? Stack(
            clipBehavior: Clip.none,
            children: [bubble],
          )
        : bubble;

    final Widget actionMenu = BubbleActionMenu(
      direction: direction,
      menuActions: menuActions,
      onMenuOpened: onMorePressed,
    );

    // More button stays vertically centered on the bubble only (not reaction).
    final Widget bubbleRow = Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (showMoreButton && _isOutbound) ...[
          actionMenu,
          const SizedBox(width: BubbleMoreButton.gapToBubble),
        ],
        bubbleWithTail,
        if (showMoreButton && !_isOutbound) ...[
          const SizedBox(width: BubbleMoreButton.gapToBubble),
          actionMenu,
        ],
      ],
    );

    // Figma: outbound reaction end + px 10; inbound start + px 18.
    return Align(
      alignment: _isOutbound ? Alignment.centerRight : Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.spacing24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: _isOutbound ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            bubbleRow,
            if (_hasReactions)
              Transform.translate(
                offset: const Offset(0, -reactionOverlap),
                child: Padding(
                  padding: EdgeInsets.only(
                    left: _isOutbound ? 0 : AppSpacing.spacing16,
                    right: _isOutbound ? AppSpacing.spacing8 : 0,
                  ),
                  child: BubbleReaction(
                    reactions: reactions,
                    onTap: onReactionTap,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Builds the bubble body and its Figma tail as a single painted silhouette.
///
/// The child is still sized by the body rectangle, while the tail is painted
/// outside that rectangle and made visible by BubbleChrome's unclipped Stack.
class _BubbleShapePainter extends CustomPainter {
  const _BubbleShapePainter({
    required this.fillColor,
    required this.borderColor,
    required this.isOutbound,
    required this.showTail,
  });

  static const double _tailWidth = 15;
  static const double _tailHeight = 19;
  static const double _tailOverhang = 6.5;
  static const double _borderWidth = 1;
  static const double _shadowElevation = 3;

  final Color fillColor;
  final Color borderColor;
  final bool isOutbound;
  final bool showTail;

  static Path bodyPath(Size size) => Path()
    ..addRRect(
      RRect.fromRectAndRadius(
        Offset.zero & size,
        const Radius.circular(BubbleChrome.bubbleRadius),
      ),
    );

  Path _tailPath(Size size) {
    final double top = size.height - _tailHeight;
    final double leadingEdge = _tailWidth - _tailOverhang;

    double x(double sourceX) =>
        isOutbound ? size.width - leadingEdge + sourceX : leadingEdge - sourceX;
    double y(double sourceY) => top + sourceY;

    // Exact fill contour from assets/images/commwiz_tail.svg.
    return Path()
      ..moveTo(x(7.5), y(4))
      ..lineTo(x(7.5), y(0))
      ..lineTo(x(0), y(0))
      ..lineTo(x(0), y(14))
      ..cubicTo(
        x(3.65938),
        y(17.2528),
        x(10.6252),
        y(17.8604),
        x(13.1),
        y(17.9739),
      )
      ..cubicTo(
        x(13.4071),
        y(17.988),
        x(13.5646),
        y(17.6021),
        x(13.3479),
        y(17.3841),
      )
      ..cubicTo(
        x(11.7002),
        y(15.727),
        x(7.5),
        y(10.8328),
        x(7.5),
        y(4),
      )
      ..close();
  }

  Path _fillPath(Size size) {
    final Path body = bodyPath(size);
    if (!showTail) return body;

    // A geometric union gives the body and tail one continuous outline without
    // relying on overlapping contours or SVG layering.
    return Path.combine(PathOperation.union, body, _tailPath(size));
  }

  @override
  void paint(Canvas canvas, Size size) {
    final Path shape = _fillPath(size);
    final Paint paint = Paint()
      ..color = fillColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawShadow(
      shape,
      BrandColors.black.withValues(alpha: 0.15),
      _shadowElevation,
      false,
    );
    canvas.drawPath(shape, paint);
    canvas.drawPath(
      shape,
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = _borderWidth
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _BubbleShapePainter oldDelegate) {
    return oldDelegate.fillColor != fillColor ||
        oldDelegate.borderColor != borderColor ||
        oldDelegate.isOutbound != isOutbound ||
        oldDelegate.showTail != showTail;
  }
}

/// Clips content to the painted bubble body without clipping its outside tail.
class _BubbleBodyClipper extends CustomClipper<Path> {
  const _BubbleBodyClipper();

  @override
  Path getClip(Size size) => _BubbleShapePainter.bodyPath(size);

  @override
  bool shouldReclip(covariant _BubbleBodyClipper oldClipper) => false;
}

/// Compact quoted-reply strip shown inside any bubble type.
class _QuoteStrip extends StatelessWidget {
  const _QuoteStrip({
    required this.name,
    required this.text,
    required this.isOutbound,
  });

  final String name;
  final String text;
  final bool isOutbound;

  static const double _radius = 8;
  static const double _accentWidth = AppSpacing.spacing4;

  @override
  Widget build(BuildContext context) {
    final Color boxColor = isOutbound ? BrandColors.white : BrandColors.grey100;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: boxColor,
        borderRadius: BorderRadius.circular(_radius),
      ),
      clipBehavior: Clip.antiAlias,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: _accentWidth,
              color: BrandColors.brandSecondaryLight,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.spacing8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (name.isNotEmpty) ...[
                      Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: BrandTypography.p2Mob.copyWith(
                          color: BrandColors.brandSecondaryLight,
                        ),
                      ),
                      SizedBox(height: AppSpacing.spacing2),
                    ],
                    Text(
                      text,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: BrandTypography.p3Mob,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
