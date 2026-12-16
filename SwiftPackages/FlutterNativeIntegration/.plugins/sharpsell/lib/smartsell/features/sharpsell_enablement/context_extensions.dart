import 'package:flutter/material.dart' show BuildContext;
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

/// Context extensions for the sharpsell_enablement feature.
///
/// Provides access to [SmartsellDatabase] via [BuildContext].
extension EnablementContextExtensions on BuildContext {
  /// Returns the [SmartsellDatabase] provided in the widget tree.
  SmartsellDatabase get db {
    return read<SmartsellDatabase>();
  }
}
