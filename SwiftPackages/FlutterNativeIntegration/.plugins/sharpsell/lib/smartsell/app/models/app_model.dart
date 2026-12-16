import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/models/network/user_signature.dart';

/// App-level state shared across the app (signature + home refresh).
///
/// This mirrors the `main_v2` approach: provide a concrete `AppModel` and read it
/// via `context.appModel`, rather than an interface indirection.
final class AppModel {
  AppModel._();
  static final AppModel _instance = AppModel._();
  factory AppModel() => _instance;

  final ValueNotifier<UserSignature?> userSignature =
      ValueNotifier(SharpsellPreference().getSignature());

  String? get userName => userSignature.value?.getEditedName();

  /// Module/plugin state lives here so core doesn't need to depend on module types.
  ///
  /// Access it via module-side extensions that provide typed getters/setters.
  final Map<String, Object?> _pluginState = <String, Object?>{};

  final Map<String, StreamController<Object>> _pluginEvents =
      <String, StreamController<Object>>{};

  /// Global "refresh home" stream (optional).
  final StreamController<Object> _refreshHomeEventController =
      StreamController<Object>.broadcast();

  Stream<Object> get refreshHomeEvent => _refreshHomeEventController.stream;

  void refreshHome([Object? reason]) {
    _refreshHomeEventController.add(reason ?? Object());
  }

  T? getPluginState<T>(String key) => _pluginState[key] as T?;

  void setPluginState(String key, Object? value) {
    _pluginState[key] = value;
  }

  Stream<Object> pluginEvents(String key) {
    return _pluginEvents.putIfAbsent(key, StreamController<Object>.broadcast).stream;
  }

  void emitPluginEvent(String key, [Object? event]) {
    _pluginEvents.putIfAbsent(key, StreamController<Object>.broadcast).add(event ?? Object());
  }

  /// Reloads signature from preferences.
  ///
  /// Deferred to the next frame so updating [userSignature] does not notify
  /// [ValueListenableBuilder] listeners during an active build (e.g. [State.initState]).
  void loadSignature() {
    final SchedulerBinding binding = SchedulerBinding.instance;
    binding.addPostFrameCallback((_) {
      userSignature.value = SharpsellPreference().getSignature();
    });
  }
}

