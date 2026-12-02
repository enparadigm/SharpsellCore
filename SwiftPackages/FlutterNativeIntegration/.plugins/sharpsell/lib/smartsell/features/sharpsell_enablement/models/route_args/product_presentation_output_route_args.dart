import 'package:sharpsell/smartsell/app/navigation/plugin_sync.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/product_presentation_output.dart';

/// Route args for product presentation output that also marks navigation as
/// skip-sync for [PluginBootstrapBody].
class ProductPresentationOutputRouteArgs extends SkipPluginSync {
  const ProductPresentationOutputRouteArgs(this.presentationOutput);

  final ProductPresentationOutput presentationOutput;
}
