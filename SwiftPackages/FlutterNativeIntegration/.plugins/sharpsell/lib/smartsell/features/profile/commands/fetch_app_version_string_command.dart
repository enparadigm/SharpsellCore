import 'package:package_info_plus/package_info_plus.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';

class FetchAppVersionStringCommand {
  Future<String> run() async {
    final PackageInfo packageInfo = await PackageInfo.fromPlatform();
    final String selectedEnv = SharpsellPreference().getConfig()?.getBaseUrlName() ?? "";
    final String appVersionStr = "App Version V.${packageInfo.version}";
    if (selectedEnv.isEmpty) {
      return appVersionStr;
    } else {
      return "${selectedEnv.toUpperCase()} | $appVersionStr";
    }
  }
}
