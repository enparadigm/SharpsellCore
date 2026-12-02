// © 2026 Daily, Co. All Rights Reserved

import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';

import 'model.dart';
import 'util.dart';

/// The media permissions an input change would need: the camera if the camera ends up enabled,
/// the microphone if the microphone does.
///
/// [current] is what applies to whatever [update] leaves unset. `fromDefaults` resolves inside
/// daily-core, where Dart cannot see it, so it counts as enabled: asking for a permission that
/// then goes unused costs a prompt, while not asking leaves the device silently unavailable.
@visibleForTesting
Set<Permission> mediaPermissionsFor(InputSettings current, Update<InputSettingsUpdate>? update) {
  final bool camera;
  final bool microphone;
  switch (update) {
    case null:
      camera = current.camera.isEnabled;
      microphone = current.microphone.isEnabled;
    case InputSettingsUpdate(camera: final cameraUpdate, microphone: final microphoneUpdate):
      camera = switch (cameraUpdate) {
        null => current.camera.isEnabled,
        CameraInputSettingsUpdate(:final isEnabled) => _isEnabled(isEnabled, current.camera.isEnabled),
        _ => true,
      };
      microphone = switch (microphoneUpdate) {
        null => current.microphone.isEnabled,
        MicrophoneInputSettingsUpdate(:final isEnabled) => _isEnabled(isEnabled, current.microphone.isEnabled),
        _ => true,
      };
    default:
      camera = true;
      microphone = true;
  }
  return {if (camera) Permission.camera, if (microphone) Permission.microphone};
}

bool _isEnabled(Update<bool>? update, bool current) => switch (update) {
  null => current,
  BoolUpdate(:final value) => value,
  _ => true,
};

/// Asks for the media permissions an input change needs, on Android, before it is made.
///
/// daily-android expects the application to have been granted them already, so they are asked
/// for here, at the calls that can turn a device on. On iOS the platform prompts on first
/// capture, so nothing is needed.
///
/// Whatever the user answers, the change goes ahead: a denied device is simply not captured.
Future<void> requestMediaPermissions(InputSettings current, Update<InputSettingsUpdate>? update) async {
  if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;

  final permissions = mediaPermissionsFor(current, update);
  if (permissions.isEmpty) return;

  try {
    // One call rather than one per permission: Android shows them in a single dialog.
    final statuses = await permissions.toList().request();
    log.fine(() => 'Media permissions: $statuses');
  } catch (error, trace) {
    // A missing permission is not worth failing the call over; the device just will not start.
    log.warning(() => 'Failed to request media permissions', error, trace);
  }
}
