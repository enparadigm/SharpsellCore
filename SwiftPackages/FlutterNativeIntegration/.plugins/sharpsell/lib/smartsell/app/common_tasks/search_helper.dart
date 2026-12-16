import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';

class SearchHelper {
  static List<TextSpan> highlightOccurrences(
    BuildContext context,
    String source,
    String query,
  ) {
    if (query.isEmpty || !source.containsIgnoreCase(query)) {
      return [TextSpan(text: source)];
    }
    final matches = query.toLowerCase().allMatches(source.toLowerCase());

    int lastMatchEnd = 0;

    final List<TextSpan> children = [];
    for (var i = 0; i < matches.length; i++) {
      final match = matches.elementAt(i);

      if (match.start != lastMatchEnd) {
        children.add(TextSpan(
          text: source.substring(lastMatchEnd, match.start),
        ),);
      }

      children.add(TextSpan(
        text: source.substring(match.start, match.end),
        style: context.theme.textTheme.heading4Dark.bold,
      ),);

      if (i == matches.length - 1 && match.end != source.length) {
        children.add(TextSpan(
          text: source.substring(match.end, source.length),
        ),);
      }

      lastMatchEnd = match.end;
    }
    return children;
  }
}
