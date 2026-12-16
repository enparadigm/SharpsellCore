/// Optional hook so the binding module can refresh its config when company
/// sync succeeds, without sharpsell depending on that module.
class BindingConfigRefresh {
  BindingConfigRefresh._();

  static Future<void> Function()? refresh;

  static Future<void> notify() async {
    final Future<void> Function()? refreshConfig = refresh;
    if (refreshConfig == null) return;
    try {
      await refreshConfig();
    } catch (_) {}
  }
}
