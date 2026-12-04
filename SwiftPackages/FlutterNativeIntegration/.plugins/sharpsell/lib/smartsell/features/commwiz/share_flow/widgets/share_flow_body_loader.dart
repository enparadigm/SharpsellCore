import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/common_widgets/circular_loader.dart';

/// Dots GIF loader inside the share sheet / web dialog (no overlay).
///
/// Use [fillRemaining] inside a [Flexible] so the loader sits in leftover
/// body space (Select / templates). Omit it so the initial Confirm lookup
/// hugs the loader. Live typed-number lookup stays on the Add form.
class ShareFlowBodyLoader extends StatelessWidget {
  const ShareFlowBodyLoader({
    super.key,
    this.fillRemaining = false,
  });

  /// Expand to the incoming max size (parent must be a [Flexible]/[Expanded]).
  final bool fillRemaining;

  @override
  Widget build(BuildContext context) {
    const Widget loader = CircularLoader();
    if (fillRemaining) {
      return const SizedBox.expand(child: Center(child: loader));
    }
    return loader;
  }
}
