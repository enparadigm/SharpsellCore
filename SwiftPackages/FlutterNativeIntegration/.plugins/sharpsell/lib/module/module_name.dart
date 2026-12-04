/// Canonical identifiers for optional Sharpsell feature modules.
///
/// Use this enum instead of string literals when checking module availability
/// ([ModuleRegistry.isAvailable]) or referring to a module by name. The [value]
/// is the string used in [SharpsellModule.name] and in scripts (e.g. modules.yaml).
enum SharpsellModuleName {
  /// Pitchwiz (Conversational Roleplay) and Reviewer Dashboard.
  pitchwiz('pitchwiz'),

  /// Timer Challenge (SmartSkill).
  timerChallenge('timer_challenge'),

  /// BI Automation forms, plan list, and presentations.
  biAutomation('bi_automation'),

  /// CoPilot (voice bot).
  copilot('copilot'),

  /// Insights (Reels Studio / Sales Reels).
  insights('insights'),

  /// Launchpad (learning / course content).
  launchpad('launchpad'),

  /// LMS (Lead Management / Opportunity Dashboard).
  lms('lms'),

  /// SIM and device binding gate.
  simDeviceBinding('sim_device_binding');

  const SharpsellModuleName(this.value);

  /// String value used in [SharpsellModule.name] and config.
  final String value;
}
