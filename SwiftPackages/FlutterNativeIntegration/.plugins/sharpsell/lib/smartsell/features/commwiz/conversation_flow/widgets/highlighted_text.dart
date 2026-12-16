import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Text with every occurrence of [query] tinted.
///
/// The search API returns no match offsets — `message_hits[].message` is just a
/// decrypted snippet — so the highlight is computed client-side by
/// case-insensitive substring match. That mirrors what the server matched on
/// closely enough for names, numbers and message bodies.
///
/// Renders as plain [Text] when [query] is empty, so the same widget serves
/// both the search and non-search states of a row.
class HighlightedText extends StatelessWidget {
  const HighlightedText({
    required this.text,
    required this.query,
    required this.style,
    super.key,
    this.maxLines = 1,
    this.foreground,
    this.background,
  });

  /// In-chat search: amber match tint, no line cap (full bubble bodies).
  ///
  /// Brand pink is invisible against an outbound bubble; amber stays readable
  /// on both inbound white and outbound primary-tint fills.
  const HighlightedText.inChat({
    required this.text,
    required this.query,
    required this.style,
    super.key,
    this.foreground,
    this.background,
  }) : maxLines = null;

  final String text;
  final String query;
  final TextStyle style;

  /// Null means unlimited lines — used by chat bubbles. List rows keep `1`.
  final int? maxLines;

  /// Defaults to the brand tint used by the conversation-list search. In-chat
  /// search overrides these — the design highlights matches amber there, since
  /// brand pink would be invisible against an outbound bubble.
  final Color? foreground;
  final Color? background;

  TextOverflow get _overflow => maxLines == null ? TextOverflow.visible : TextOverflow.ellipsis;

  @override
  Widget build(BuildContext context) {
    final String needle = query.trim();
    if (needle.isEmpty || text.isEmpty) {
      return Text(
        text,
        maxLines: maxLines,
        overflow: _overflow,
        style: style,
      );
    }

    final Color brand = BrandColors.brandSecondaryLight;
    final TextStyle matchStyle = style.copyWith(
      color: foreground ?? brand,
      background: Paint()..color = background ?? brand.withValues(alpha: 0.2),
    );

    return Text.rich(
      TextSpan(children: _spans(needle, style, matchStyle)),
      maxLines: maxLines,
      overflow: _overflow,
    );
  }

  List<TextSpan> _spans(
    String needle,
    TextStyle normal,
    TextStyle match,
  ) {
    final String haystack = text.toLowerCase();
    final String lowerNeedle = needle.toLowerCase();
    final List<TextSpan> spans = [];

    int cursor = 0;
    while (cursor < text.length) {
      final int hit = haystack.indexOf(lowerNeedle, cursor);
      if (hit == -1) {
        spans.add(TextSpan(text: text.substring(cursor), style: normal));
        break;
      }
      if (hit > cursor) {
        spans.add(TextSpan(text: text.substring(cursor, hit), style: normal));
      }
      // Slice from the original string, not the lowercased one, so the
      // rendered casing is preserved.
      spans.add(
        TextSpan(
          text: text.substring(hit, hit + needle.length),
          style: match,
        ),
      );
      cursor = hit + needle.length;
    }

    return spans;
  }
}
