import 'package:flutter/material.dart';
import 'package:sharpsell_design_library/app/app.dart';

// A stateless widget that takes a string and renders it with rich text,
// automatically applying a bold style to text wrapped in **asterisks**.
class BoldSupportedText extends StatelessWidget {

  // The raw input string containing the text and potential markdown markers.
  final String text;

  // Standard constructor, requiring the text string to be passed in.
  const BoldSupportedText(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    // This list will hold the individual pieces of text (spans) that make up the final UI.
    final List<InlineSpan> spans = [];

    // Tracks the index of the last character we processed in the string.
    int lastEnd = 0;

    // 1. Create a regular expression looking for **something**.
    //    `\*\*` matches literal asterisks.
    //    `(.+?)` creates a capture group for 1 or more characters (non-greedy).
    // 2. allMatches(text) finds every instance of this pattern in the input string.
    // 3. We loop through each match found.
    for (final match in RegExp(r'\*\*(.+?)\*\*').allMatches(text)) {

      // If there is normal text BEFORE the current bold match (start of match > our last position),
      // we need to add that normal text to our spans list first.
      if (match.start > lastEnd) {
        spans.add(TextSpan(
          // Extract the normal text from where we last left off up to the start of the ** marker.
          text: text.substring(lastEnd, match.start),
          // Apply the default un-bolded style.
          style: BrandTypography.p1Mob,
        ));
      }

      // Now, add the actual bold text to the spans list.
      spans.add(TextSpan(
        // match.group(1) extracts just the text INSIDE the asterisks (ignoring the ** themselves).
        text: match.group(1),
        // Apply the bold style.
        style: BrandTypography.p2Mob,
      ));

      // Update our tracker to the end of the current match, so the next iteration
      // knows where to start looking for normal text.
      lastEnd = match.end;
    }

    // After the loop finishes, check if there is any remaining normal text at the very end of the string.
    if (lastEnd < text.length) {
      spans.add(TextSpan(
        // Extract everything from the end of the last match to the end of the string.
        text: text.substring(lastEnd),
        // Apply the default un-bolded style.
        style: BrandTypography.p1Mob,
      ));
    }

    // Combine all the individual spans (normal, bold, normal, etc.) into one rich text widget.
    return Text.rich(TextSpan(children: spans));
  }
}
