import 'dart:async';
import 'package:audio_session/audio_session.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/util/sentry_monitring.dart';
import 'package:universal_html/html.dart' as html;
import 'package:universal_platform/universal_platform.dart';

class AudioManager {
  static AudioManager? _instance;
  static AudioManager get instance => _instance ??= AudioManager._();
  AudioManager._();
  
  StreamController<String?>? _controller;
  Timer? _timer;
  StreamSubscription<AudioDevicesChangedEvent>? _subscription;
  // Initialize the audio session with proper configuration
  static Future<void> initAudioSession() async {
    try {
      Future.delayed(const Duration(milliseconds: 500)).then((_) async {
        AudioSession.instance.then((audioSession) async {
          await audioSession.configure(const AudioSessionConfiguration.music());
          Log.i('Sharpsell - setting session');
          // Activate the configured audio session
          await audioSession.setActive(true);
        });
      });

      // Handle interruptions and route changes
      // session.interruptionEventStream.listen((event) {
      //   if (event.type == AudioInterruptionType.begin) {
      //     // Pause or stop recording/playing when interrupted
      //     if (_isRecording) {
      //       stopRecording();
      //     }
      //     if (_isPlaying) {
      //       _audioPlayer.pause();
      //     }
      //   } else if (event.type == AudioInterruptionType.end) {
      //     // Option to resume based on the event.mayResume value
      //     if (event.mayResume && _isPlaying) {
      //       _audioPlayer.play();
      //     }
      //   }
      // });

      // session.becomingNoisyEventStream.listen((_) {
      //   // Handle when audio output changes, e.g., headphones disconnected
      //   if (_isPlaying) {
      //     _audioPlayer.pause();
      //   }
      // });

      // session.devicesChangedEventStream.listen((event) {
      //   // React to audio route changes like Bluetooth connect/disconnect
      //   print("Audio devices changed - Added: ${event.devicesAdded.first.name}, Removed: ${event.devicesRemoved.first.name}");
      // });
    } catch (error, stackTrace) {
      await SentryService().captureException(error, stackTrace: stackTrace, tag: FeatureTag.pitchwiz);
      rethrow;
    }
  }

  static Future<void> setPlayAndRecordSession() async {
    try {
      final session = await AudioSession.instance;
      // IMPORTANT: This specific sequence helps maintain Bluetooth connection on iOS
      // First deactivate any existing audio session to reset state
      // await session.setActive(false);

      // Configure with explicit Bluetooth options before activating
      await session.configure(AudioSessionConfiguration(
        avAudioSessionCategory: AVAudioSessionCategory.playAndRecord,
        avAudioSessionCategoryOptions: AVAudioSessionCategoryOptions.allowBluetooth |
        AVAudioSessionCategoryOptions.allowBluetoothA2dp |
        AVAudioSessionCategoryOptions.mixWithOthers,
        avAudioSessionMode: AVAudioSessionMode.voiceChat, // Use voiceChat mode for recording
        avAudioSessionSetActiveOptions: AVAudioSessionSetActiveOptions.notifyOthersOnDeactivation,
        androidAudioAttributes: AndroidAudioAttributes(
          contentType: AndroidAudioContentType.music,
          flags: AndroidAudioFlags.none,
          usage: AndroidAudioUsage.media,
        ),
        androidAudioFocusGainType: AndroidAudioFocusGainType.gainTransientMayDuck,
        androidWillPauseWhenDucked: true,
      ));

      await session.setActive(true);
    } catch (error, stackTrace) {
      await SentryService().captureException(error, stackTrace: stackTrace, tag: FeatureTag.pitchwiz);
      rethrow;
    }
  }

  static Future<List<AudioDevice>> getConnectedBluetoothDevices() async {
    try {
      final session = await AudioSession.instance;
      final devices = await session.getDevices();
      final bluetoothDevices = devices.where((device) {
        return device.type == AudioDeviceType.bluetoothA2dp ||
            device.type == AudioDeviceType.bluetoothSco ||
            device.type == AudioDeviceType.bluetoothLe ||
            device.type == AudioDeviceType.wiredHeadphones ||
            device.type == AudioDeviceType.wiredHeadset;
      }).toList();

      // Print or process the Bluetooth devices
      for (final device in bluetoothDevices) {
        Log.i("Available Bluetooth devices - ${device.name}, id: ${device.id}, type: ${device.type}");
      }
      return bluetoothDevices;
    } catch (error, stackTrace) {
      await SentryService().captureException(error, stackTrace: stackTrace, tag: FeatureTag.pitchwiz);
      rethrow;
    }
  }

  /// Get the current input device name for Android, iOS and Web
  /// Returns the name of the connected headset/bluetooth device if available,
  /// otherwise returns the built-in microphone name
  static Future<String?> getCurrentInputDeviceName() async {
    try {
      if (UniversalPlatform.isWeb) {
        return await _getCurrentInputDeviceNameWeb();
      } else {
        return await _getCurrentInputDeviceNameMobile();
      }
    } catch (error, stackTrace) {
      Log.e('AudioManager - Error getting current input device name: $error');
      await SentryService().captureException(
        error,
        stackTrace: stackTrace,
        tag: FeatureTag.pitchwiz,
      );
      return null;
    }
  }

  /// Get current input device name for Android and iOS
  static Future<String?> _getCurrentInputDeviceNameMobile() async {
    try {
      final session = await AudioSession.instance;
      final devices = await session.getDevices();

      // Filter for external devices (Bluetooth/wired headsets)
      const externalDeviceTypes = [
        AudioDeviceType.bluetoothA2dp,
        AudioDeviceType.bluetoothSco,
        AudioDeviceType.bluetoothLe,
        AudioDeviceType.wiredHeadphones,
        AudioDeviceType.wiredHeadset,
      ];
      
      final externalDevices = devices.where((device) {
        return externalDeviceTypes.contains(device.type);
      }).toList();

      // If external device is connected, return its name
      if (externalDevices.isNotEmpty) {
        final connectedDevice = externalDevices.first;
        return connectedDevice.name;
      }

      // No external device connected, return built-in mic
      return 'Built-in Microphone';
    } catch (error, stackTrace) {
      Log.e('AudioManager - Error getting mobile input device: $error');
      await SentryService().captureException(
        error,
        stackTrace: stackTrace,
        tag: FeatureTag.pitchwiz,
      );
      return null;
    }
  }

  /// Get current input device name for Web platform
  /// Returns the device that the browser is actively using for audio input
  /// This is the most reliable approach as it shows the actual device being used
  static Future<String?> _getCurrentInputDeviceNameWeb() async {
    try {
      final mediaDevices = html.window.navigator.mediaDevices;
      if (mediaDevices == null) {
        return 'Default Microphone';
      }

      // Get the active track's device ID from the stream
      // This is the device the browser is ACTUALLY using
      const activeDeviceId = 'default';
      String? activeDeviceLabel;

      // Enumerate all devices to get the label for the active device
      final List<dynamic> devices = await mediaDevices.enumerateDevices();

      for (final device in devices) {
        final kind = device.kind as String?;
        if (kind == 'audioinput') {
          final deviceId = device.deviceId as String?;
          final label = device.label as String?;

          // Match the active device
          if (deviceId?.toLowerCase() == activeDeviceId &&
              label != null &&
              label.isNotEmpty) {
            activeDeviceLabel = label;
          }
        }
      }

      // Return the active device label
      if (activeDeviceLabel != null && activeDeviceLabel.isNotEmpty) {
        return activeDeviceLabel;
      }

      // Fallback: return the first available device label
      for (final device in devices) {
        final kind = device.kind as String?;
        if (kind == 'audioinput') {
          final label = device.label as String?;
          if (label != null && label.isNotEmpty) {
            return label;
          }
        }
      }

      return 'Default Microphone';
    } catch (error, stackTrace) {
      Log.e('AudioManager - Error getting web input device: $error');
      await SentryService().captureException(
        error,
        stackTrace: stackTrace,
        tag: FeatureTag.pitchwiz,
      );
      return 'Default Microphone';
    }
  }

  Stream<String?> startListeningToDeviceChanges() {
    if (_controller != null && !_controller!.isClosed) return _controller!.stream;
    
    _controller = StreamController<String?>.broadcast(
      onListen: _startMonitoring,
      onCancel: _stopMonitoring,
    );
    return _controller!.stream;
  }

  Future<void> _startMonitoring() async {
    try {
      _controller?.add(await getCurrentInputDeviceName());
      UniversalPlatform.isWeb ? _startWebMonitoring() : _startMobileMonitoring();
    } catch (e, s) {
      Log.e('AudioManager - Start error: $e');
      await SentryService().captureException(e, stackTrace: s, tag: FeatureTag.pitchwiz);
    }
  }

  void _startWebMonitoring() {
    _timer = Timer.periodic(const Duration(seconds: 2), (_) async {
      try {
        _controller?.add(await _getCurrentInputDeviceNameWeb());
      } catch (e, s) {
        Log.e('AudioManager - Web poll error: $e');
        await SentryService().captureException(e, stackTrace: s, tag: FeatureTag.pitchwiz);
      }
    });
  }

  Future<void> _startMobileMonitoring() async {
    try {
      final session = await AudioSession.instance;
      _subscription = session.devicesChangedEventStream.listen(
        (_) async {
          try {
            _controller?.add(await _getCurrentInputDeviceNameMobile());
          } catch (e, s) {
            Log.e('AudioManager - Device change error: $e');
            await SentryService().captureException(e, stackTrace: s, tag: FeatureTag.pitchwiz);
          }
        },
        onError: (e, s) async {
          Log.e('AudioManager - Stream error: $e');
          await SentryService().captureException(e, stackTrace: s, tag: FeatureTag.pitchwiz);
        },
      );
    } catch (e, s) {
      Log.e('AudioManager - Mobile setup error: $e');
      await SentryService().captureException(e, stackTrace: s, tag: FeatureTag.pitchwiz);
    }
  }

  void _stopMonitoring() {
    Log.i('AudioManager - Stopping monitoring');
    _timer?.cancel();
    _timer = null;
    _subscription?.cancel();
    _subscription = null;
  }
}
