import 'package:sharpsell/module/module_name.dart';
import 'package:sharpsell/module/module_registry.dart';

class ShouldShowCertificateTileCommand {
  Future<bool> run() async {
    return ModuleRegistry.isAvailable(SharpsellModuleName.launchpad);
  }
}
