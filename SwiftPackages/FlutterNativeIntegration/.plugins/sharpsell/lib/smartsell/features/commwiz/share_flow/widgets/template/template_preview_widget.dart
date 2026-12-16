import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_template.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Full-sheet WhatsApp-style preview of one share template.
///
/// Header chrome follows [ShareTemplate.contentType]:
/// - text — TEXT HEADER title when the API sends one, otherwise no header
/// - image — shared poster
/// - video — poster + play glyph, not tappable
/// - pdf — thumbnail + file row
///
/// Image/video/PDF fill the header with the plugin share (DVC screenshot /
/// POTD URL / parent video poster), not template API media. Template
/// `BUTTONS` are visual-only.
class TemplatePreviewWidget extends StatelessWidget {
  const TemplatePreviewWidget({
    required this.template,
    required this.mediaUrl,
    required this.onBack,
    required this.onClose,
    required this.onSelect,
    super.key,
    this.previewBytes,
  });

  /// Template whose BODY / FOOTER / BUTTONS are rendered in the bubble.
  final ShareTemplate template;

  /// Remote preview image (POTD poster, parent video thumbnail).
  final String mediaUrl;

  /// In-memory screenshot (DVC card) used when [mediaUrl] is empty.
  final Uint8List? previewBytes;

  /// Returns to the template list without changing selection.
  final VoidCallback onBack;

  /// Closes the entire share sheet.
  final VoidCallback onClose;

  /// Selects this template and dismisses the preview.
  final VoidCallback onSelect;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: 50,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.spacing16,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Preview - ${template.name}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: BrandTypography.h3Mob,
                  ),
                ),
                SharpsellIconButton(
                  icon: const Icon(Icons.close),
                  hierarchy: IconButtonHierarchy.standard,
                  size: IconButtonSize.default_,
                  onPressed: onClose,
                ),
              ],
            ),
          ),
        ),
        const Divider(height: 1, color: BrandColors.grey200),
        Expanded(
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                'assets/images/commwiz/conversation_background.png',
                package: 'sharpsell',
                repeat: ImageRepeat.repeat,
              ),
              Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.spacing16,
                    vertical: AppSpacing.spacing24,
                  ),
                  child: _PreviewBubble(
                    template: template,
                    mediaUrl: mediaUrl,
                    previewBytes: previewBytes,
                  ),
                ),
              ),
            ],
          ),
        ),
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
                  label: 'Select this template',
                  onPressed: onSelect,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Chat bubble: optional header media or TEXT HEADER, BODY, FOOTER, CTA rows.
class _PreviewBubble extends StatelessWidget {
  const _PreviewBubble({
    required this.template,
    required this.mediaUrl,
    required this.previewBytes,
  });

  final ShareTemplate template;
  final String mediaUrl;
  final Uint8List? previewBytes;


  @override
  Widget build(BuildContext context) {
    final ShareTemplateContentType mediaType = template.contentType;
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 280),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.spacing4,
              AppSpacing.spacing4,
              AppSpacing.spacing4,
              AppSpacing.spacing6,
            ),
            decoration: BoxDecoration(
              color: BrandColors.grey100,
              borderRadius: BorderRadius.circular(AppSpacing.spacing12),
              border: Border.all(
                color: BrandColors.black.withValues(alpha: 0.3),
                width: 0.5,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (mediaType.showsPreviewMedia)
                  _PreviewMedia(
                    contentType: mediaType,
                    mediaUrl: mediaUrl,
                    previewBytes: previewBytes,
                    title: template.headerText,
                  ),
                if (template.showsTextHeader)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.spacing6,
                      AppSpacing.spacing4,
                      AppSpacing.spacing6,
                      0,
                    ),
                    child: Text(
                      template.headerText,
                      style: BrandTypography.p2Mob.copyWith(
                        color: BrandColors.black,
                      ),
                    ),
                  ),
                if (template.bodyText.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.spacing6,
                      AppSpacing.spacing4,
                      AppSpacing.spacing6,
                      0,
                    ),
                    child: _PreviewBodyText(text: template.bodyText),
                  ),
                if (template.footerText.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.spacing6,
                      AppSpacing.spacing4,
                      AppSpacing.spacing6,
                      0,
                    ),
                    child: Text(
                      template.footerText,
                      style: BrandTypography.p5Mob.copyWith(
                        color: BrandColors.grey600,
                      ),
                    ),
                  ),
                if (template.buttonLabels.isNotEmpty) const SizedBox(height: AppSpacing.spacing2),
                for (final String label in template.buttonLabels) _PreviewActionRow(label: label),
              ],
            ),
          ),
          const Positioned(
            right: -8,
            bottom: AppSpacing.spacing2,
            child: _BubbleTail(),
          ),
        ],
      ),
    );
  }
}

/// Image, video, or PDF header for the template's `content_type`.
class _PreviewMedia extends StatelessWidget {
  const _PreviewMedia({
    required this.contentType,
    required this.mediaUrl,
    required this.previewBytes,
    required this.title,
  });

  final ShareTemplateContentType contentType;
  final String mediaUrl;
  final Uint8List? previewBytes;
  final String title;

  @override
  Widget build(BuildContext context) {
    switch (contentType) {
      case ShareTemplateContentType.video:
        return _VideoMedia(mediaUrl: mediaUrl, previewBytes: previewBytes);
      case ShareTemplateContentType.pdf:
        return _PdfMedia(
          mediaUrl: mediaUrl,
          previewBytes: previewBytes,
          title: title,
        );
      case ShareTemplateContentType.image:
        return _ImageMedia(mediaUrl: mediaUrl, previewBytes: previewBytes);
      case ShareTemplateContentType.text:
      case ShareTemplateContentType.unknown:
        return const SizedBox.shrink();
    }
  }
}

/// Media header bounds. Height otherwise follows the poster aspect ratio.
///
/// Figma Media: min 123, max 359 (4:5 at bubble width).
const double _mediaMinHeight = 125;
const double _mediaMaxHeight = 360;

/// Image header — full bubble width; height follows aspect ratio.
class _ImageMedia extends StatelessWidget {
  const _ImageMedia({required this.mediaUrl, required this.previewBytes});

  final String mediaUrl;
  final Uint8List? previewBytes;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppSpacing.spacing8),
      child: ColoredBox(
        color: BrandColors.grey200,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: _mediaMinHeight,
            maxHeight: _mediaMaxHeight,
          ),
          child: _PreviewNetworkImage(
            url: mediaUrl,
            bytes: previewBytes,
            fit: BoxFit.fitWidth,
            alignment: Alignment.bottomCenter,
            expandVertically: false,
            emptyHeight: _mediaMinHeight,
          ),
        ),
      ),
    );
  }
}

/// Video header: thumbnail + play glyph. Height follows the poster,
/// within the same bounds as the image header. Play is decorative.
class _VideoMedia extends StatelessWidget {
  const _VideoMedia({required this.mediaUrl, required this.previewBytes});

  final String mediaUrl;
  final Uint8List? previewBytes;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppSpacing.spacing8),
      child: ColoredBox(
        color: BrandColors.grey200,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: _mediaMinHeight,
            maxHeight: _mediaMaxHeight,
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              _PreviewNetworkImage(
                url: mediaUrl,
                bytes: previewBytes,
                fit: BoxFit.fitWidth,
                alignment: Alignment.bottomCenter,
                expandVertically: false,
                emptyHeight: _mediaMinHeight,
              ),
              const IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: BrandColors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.play_arrow_rounded,
                    size: 36,
                    color: BrandColors.black,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// PDF header: thumbnail + document icon and HEADER title from the API.
class _PdfMedia extends StatelessWidget {
  const _PdfMedia({
    required this.mediaUrl,
    required this.previewBytes,
    required this.title,
  });

  final String mediaUrl;
  final Uint8List? previewBytes;
  final String title;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppSpacing.spacing8),
      child: ColoredBox(
        color: BrandColors.grey200,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 95,
              width: double.infinity,
              child: _PreviewNetworkImage(url: mediaUrl, bytes: previewBytes),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.spacing8,
                AppSpacing.spacing8,
                AppSpacing.spacing8,
                AppSpacing.spacing12,
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.picture_as_pdf,
                    size: 22,
                    color: BrandColors.error,
                  ),
                  const SizedBox(width: AppSpacing.spacing8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title.isNotEmpty ? title : 'Document',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: BrandTypography.p4Mob.copyWith(
                            color: BrandColors.black,
                          ),
                        ),
                        Text(
                          'pdf',
                          style: BrandTypography.p5Mob.copyWith(
                            color: BrandColors.blackAlpha50,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Renders [bytes] (DVC screenshot) first, else [url], else a grey slot.
class _PreviewNetworkImage extends StatelessWidget {
  const _PreviewNetworkImage({
    required this.url,
    this.bytes,
    this.fit,
    this.alignment = Alignment.center,
    this.expandVertically = true,
    this.emptyHeight,
  });

  final String url;
  final Uint8List? bytes;
  final BoxFit? fit;
  final Alignment alignment;

  /// When true, fill the parent height (PDF thumbnail). When false, height
  /// follows the image aspect ratio (image and video posters).
  final bool expandVertically;
  final double? emptyHeight;

  @override
  Widget build(BuildContext context) {
    final double? height = expandVertically ? double.infinity : null;
    if (bytes != null && bytes!.isNotEmpty) {
      return Image.memory(
        bytes!,
        fit: fit ?? BoxFit.cover,
        width: double.infinity,
        height: height,
        alignment: alignment,
        errorBuilder: (_, __, ___) => _emptySlot(),
      );
    }
    final String trimmed = url.trim();
    if (trimmed.isEmpty) {
      return _emptySlot();
    }
    return Image.network(
      trimmed,
      fit: fit ?? BoxFit.contain,
      width: double.infinity,
      height: height,
      alignment: alignment,
      errorBuilder: (_, __, ___) => _emptySlot(),
    );
  }

  Widget _emptySlot() {
    if (emptyHeight == null) {
      return const ColoredBox(color: BrandColors.grey200);
    }
    return SizedBox(
      width: double.infinity,
      height: emptyHeight,
      child: const ColoredBox(color: BrandColors.grey200),
    );
  }
}

/// BODY text collapsed to 4 lines; **Read more** expands the full API string.
class _PreviewBodyText extends StatefulWidget {
  const _PreviewBodyText({required this.text});

  final String text;

  @override
  State<_PreviewBodyText> createState() => _PreviewBodyTextState();
}

class _PreviewBodyTextState extends State<_PreviewBodyText> {
  static const int _collapsedMaxLines = 4;
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final TextStyle style = BrandTypography.p1Mob.copyWith(
      color: BrandColors.black,
    );
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        // Measure before painting so "Read more" only shows when needed.
        final TextPainter painter = TextPainter(
          text: TextSpan(text: widget.text, style: style),
          maxLines: _collapsedMaxLines,
          textDirection: TextDirection.ltr,
        )..layout(maxWidth: constraints.maxWidth);
        final bool overflows = painter.didExceedMaxLines;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.text,
              maxLines: _expanded ? null : _collapsedMaxLines,
              overflow: _expanded ? TextOverflow.visible : TextOverflow.ellipsis,
              style: style,
            ),
            if (overflows && !_expanded)
              Padding(
                padding: const EdgeInsets.only(top: 3),
                child: GestureDetector(
                  onTap: () => setState(() => _expanded = true),
                  behavior: HitTestBehavior.opaque,
                  child: Text(
                    'Read more',
                    style: BrandTypography.p6Mob.copyWith(
                      color: BrandColors.brandSecondaryLight,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

/// Non-interactive CTA row from template `BUTTONS` (`IgnorePointer`).
class _PreviewActionRow extends StatelessWidget {
  const _PreviewActionRow({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.spacing8,
        ),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: BrandColors.black.withValues(alpha: 0.3),
              width: 0.5,
            ),
          ),
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: BrandTypography.p1Mob.copyWith(
            color: BrandColors.grey600,
          ),
        ),
      ),
    );
  }
}

/// WhatsApp-style tail on the bottom-right of the bubble.
class _BubbleTail extends StatelessWidget {
  const _BubbleTail();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(15, 18),
      painter: _BubbleTailPainter(),
    );
  }
}

/// Fills the bubble's bottom-right tail to match WhatsApp chat chrome.
class _BubbleTailPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = BrandColors.grey100
      ..style = PaintingStyle.fill;
    final Path path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, size.height * 0.35)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
