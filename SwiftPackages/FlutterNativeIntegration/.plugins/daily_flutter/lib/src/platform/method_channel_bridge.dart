// © 2026 Daily, Co. All Rights Reserved

import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';

import '../daily_exception.dart';
import '../model.dart';
import '../platform_event.dart';
import '../util.dart';
import '../version.gen.dart';
import 'platform_bridge_interface.dart';

/// A [DailyPlatformBridge] over Flutter method and event channels, talking to daily-ios and
/// daily-android.
///
/// Everything crosses the channel as a JSON string in daily-core's shape: arguments are encoded
/// with `jsonEncode(toJson())` and results decoded with `fromJson`. Each native side converts
/// its SDK's types to and from that shape.
///
/// A JSON string rather than a Map is deliberate. The standard message codec would carry a map
/// of primitives, but every nested enum, id and settings value would then have to be understood
/// by the codec on both sides. A string is one type on the wire and lets each side use the
/// serialization it already has.
///
/// `CallClient` reaches it through [DailyPlatformBridge.instance].
class MethodChannelPlatformBridge implements DailyPlatformBridge {
  MethodChannelPlatformBridge({MethodChannel? methodChannel, EventChannel? eventChannel})
    : _methods = methodChannel ?? const MethodChannel(methodChannelName),
      _events = eventChannel ?? const EventChannel(eventChannelName);

  /// Matches `DailyFlutterPlugin` on the native side.
  static const methodChannelName = 'co.daily.daily_flutter/methods';
  static const eventChannelName = 'co.daily.daily_flutter/events';

  final MethodChannel _methods;
  final EventChannel _events;

  Stream<Map<String, dynamic>>? _decodedEvents;

  /// The native event stream, decoded once and shared.
  ///
  /// `receiveBroadcastStream` sets up a new native subscription per call, so calling it from
  /// both [events] and [platformEvents] would open two.
  Stream<Map<String, dynamic>> get _sharedEvents => _decodedEvents ??= _events
      .receiveBroadcastStream()
      .map((event) => jsonDecode(event as String) as Map<String, dynamic>)
      .asBroadcastStream();

  @override
  Stream<MapEntry<int, Event>> get events => _sharedEvents.expand((json) {
    // The client this belongs to travels beside the payload rather than inside it, so the
    // payload is exactly daily-core's event JSON, which is what `Event.fromJson` reads.
    final clientId = json['clientId'];
    if (clientId is! int) return const [];

    final Event? event;
    try {
      event = Event.fromJson(json);
    } on UnsupportedEventActionException catch (error) {
      log.warning(() => 'Received unsupported platform event: ${error.action}');
      return const [];
    } catch (error, trace) {
      log.severe(() => 'Received malformed platform event: $json', error, trace);
      return const [];
    }

    if (event == null) {
      log.severe(() => 'Received unrecognized platform event: $json');
      return const [];
    }

    return [MapEntry(clientId, event)];
  });

  @override
  Stream<PlatformEvent> get platformEvents => _sharedEvents.expand((json) {
    // Platform events are the ones not tied to a client, and are distinguished by carrying
    // 'type' where a client event carries 'action'.
    if (json['type'] == null) return const [];
    try {
      return [PlatformEvent.fromJson(json)];
    } catch (error, trace) {
      log.severe(() => 'Received malformed platform event: $json', error, trace);
      return const [];
    }
  });

  /// Invokes a method, translating a native failure into an [OperationFailedException].
  Future<T?> _invoke<T>(String method, [Map<String, dynamic>? arguments]) async {
    try {
      return await _methods.invokeMethod<T>(method, arguments);
    } on PlatformException catch (error) {
      throw OperationFailedException('$method failed: ${error.message ?? error.code}');
    } on MissingPluginException {
      throw OperationFailedException('$method is not implemented by the native shim');
    }
  }

  /// Invokes a method whose result is a JSON object, and decodes it.
  Future<Map<String, dynamic>> _invokeJson(String method, [Map<String, dynamic>? arguments]) async {
    final result = await _invoke<String>(method, arguments);
    if (result == null) {
      throw OperationFailedException('$method returned no result');
    }
    return jsonDecode(result) as Map<String, dynamic>;
  }

  Map<String, dynamic> _args(CallClientHandle client, [Map<String, dynamic> rest = const {}]) => {
    'clientId': client.id,
    ...rest,
  };

  /// Encodes an already-converted model as the JSON string sent over the channel. Callers pass
  /// `model?.toJson()` so this stays free of dynamic dispatch.
  static String? _encode(Map<String, dynamic>? json) => json == null ? null : jsonEncode(json);

  //////////////////////////////////////////////////////////////////////////////////////////////
  // Lifecycle
  //////////////////////////////////////////////////////////////////////////////////////////////

  /// Releases every client and texture the native side still holds from an earlier isolate.
  ///
  /// A hot restart replaces the Dart isolate but not the native plugin, so the clients the old
  /// isolate created stay alive -- still in their call, capturing, with nothing left in Dart that
  /// can reach them. Called when the bridge the app uses is created, which happens once per
  /// isolate. Not awaited: the method channel runs calls in order, so this is done before any
  /// call made after it.
  void discardNativeState() {
    unawaited(
      _invoke<void>('reset').catchError((Object error) => log.warning(() => 'Failed to reset native state: $error')),
    );
  }

  @override
  Future<CallClientHandle> createClient() async {
    // The plugin's version, which the native side reports to Daily as daily-flutter's rather than
    // the native SDK's own.
    final id = await _invoke<int>('createClient', {'sdkVersion': packageVersion});
    if (id == null) throw OperationFailedException('createClient returned no client id');
    return CallClientHandle(id);
  }

  @override
  Future<void> destroyCallClient(CallClientHandle client) => _invoke<void>('destroyClient', _args(client));

  //////////////////////////////////////////////////////////////////////////////////////////////
  // State
  //////////////////////////////////////////////////////////////////////////////////////////////

  @override
  Future<Devices> availableDevices(CallClientHandle client) async =>
      Devices.fromJson(await _invokeJson('availableDevices', _args(client)));

  @override
  Future<Participants> participants(CallClientHandle client) async =>
      Participants.fromJson(await _invokeJson('participants', _args(client)));

  @override
  Future<InputSettings> inputs(CallClientHandle client) async =>
      InputSettings.fromJson(await _invokeJson('inputs', _args(client)));

  @override
  Future<PublishingSettings> publishing(CallClientHandle client) async =>
      PublishingSettings.fromJson(await _invokeJson('publishing', _args(client)));

  @override
  Future<Map<ParticipantId, SubscriptionSettings>> subscriptions(CallClientHandle client) async =>
      (await _invokeJson('subscriptions', _args(client))).map(
        (participantId, settings) =>
            MapEntry(ParticipantId.fromJson(participantId), SubscriptionSettings.fromJson(settings)),
      );

  @override
  Future<Map<SubscriptionProfile, MediaSubscriptionSettings>> subscriptionProfiles(CallClientHandle client) async =>
      (await _invokeJson('subscriptionProfiles', _args(client))).map(
        (profile, settings) =>
            MapEntry(SubscriptionProfile.fromJson(profile), MediaSubscriptionSettings.fromJson(settings)),
      );

  //////////////////////////////////////////////////////////////////////////////////////////////
  // Call
  //////////////////////////////////////////////////////////////////////////////////////////////

  @override
  Future<CallJoinData> join(
    CallClientHandle client,
    Uri url, [
    ClientSettingsUpdate? clientSettings,
    String? token,
  ]) async => CallJoinData.fromJson(
    await _invokeJson(
      'join',
      _args(client, {'url': url.toString(), 'token': token, 'clientSettings': _encode(clientSettings?.toJson())}),
    ),
  );

  @override
  Future<void> leave(CallClientHandle client) => _invoke<void>('leave', _args(client));

  @override
  Future<CallConfig> callConfigFor(CallClientHandle client, Uri url, String? token) async =>
      CallConfig.fromJson(await _invokeJson('callConfigFor', _args(client, {'url': url.toString(), 'token': token})));

  @override
  Future<void> setUsername(CallClientHandle client, String username) =>
      _invoke<void>('setUsername', _args(client, {'username': username}));

  //////////////////////////////////////////////////////////////////////////////////////////////
  // Settings
  //////////////////////////////////////////////////////////////////////////////////////////////

  @override
  Future<void> updateInputs(CallClientHandle client, InputSettingsUpdate inputSettings) =>
      _invoke<void>('updateInputs', _args(client, {'inputSettings': _encode(inputSettings.toJson())}));

  @override
  Future<void> updatePublishing(CallClientHandle client, PublishingSettingsUpdate publishing) =>
      _invoke<void>('updatePublishing', _args(client, {'publishing': _encode(publishing.toJson())}));

  @override
  Future<void> updateSubscriptions(
    CallClientHandle client,
    Map<ParticipantId, SubscriptionSettingsUpdate>? forParticipants,
    Map<SubscriptionProfile, SubscriptionSettingsUpdate>? forParticipantsWithProfiles,
  ) => _invoke<void>(
    'updateSubscriptions',
    _args(client, {
      'forParticipants': forParticipants?.let(
        (updates) => jsonEncode(updates.map((id, update) => MapEntry(id.toJson(), update.toJson()))),
      ),
      'forParticipantsWithProfiles': forParticipantsWithProfiles?.let(
        (updates) => jsonEncode(updates.map((profile, update) => MapEntry(profile.toJson(), update.toJson()))),
      ),
    }),
  );

  @override
  Future<void> updateSubscriptionProfiles(
    CallClientHandle client,
    Map<SubscriptionProfile, MediaSubscriptionSettingsUpdate> forProfiles,
  ) => _invoke<void>(
    'updateSubscriptionProfiles',
    _args(client, {
      'forProfiles': jsonEncode(forProfiles.map((profile, update) => MapEntry(profile.toJson(), update.toJson()))),
    }),
  );

  @override
  Future<void> updateRemoteParticipants(CallClientHandle client, RemoteParticipantSettingsUpdatesById updates) =>
      _invoke<void>('updateRemoteParticipants', _args(client, {'updates': _encode(updates.toJson())}));

  @override
  Future<void> ejectRemoteParticipants(CallClientHandle client, List<ParticipantId> ids) => _invoke<void>(
    'ejectRemoteParticipants',
    _args(client, {'ids': jsonEncode(ids.map((id) => id.toJson()).toList())}),
  );

  @override
  Future<void> sendAppMessage(CallClientHandle client, String data, ParticipantId? recipient) =>
      _invoke<void>('sendAppMessage', _args(client, {'data': data, 'recipient': recipient?.toJson()}));

  //////////////////////////////////////////////////////////////////////////////////////////////
  // Recording
  //////////////////////////////////////////////////////////////////////////////////////////////

  @override
  Future<StreamId> startRecording(
    CallClientHandle client,
    StreamingSettings? streamingSettings,
    StreamId? streamId,
    bool? forceNew,
  ) async => StreamId.fromJson(
    (await _invokeJson(
      'startRecording',
      _args(client, {
        'streamingSettings': _encode(streamingSettings?.toJson()),
        'streamId': streamId?.toJson(),
        'forceNew': forceNew,
      }),
    ))['streamId'],
  );

  @override
  Future<void> stopRecording(CallClientHandle client, StreamId? streamId) =>
      _invoke<void>('stopRecording', _args(client, {'streamId': streamId?.toJson()}));

  @override
  Future<void> updateRecording(
    CallClientHandle client,
    StreamingSettingsUpdate streamingSettings,
    StreamId? streamId,
  ) => _invoke<void>(
    'updateRecording',
    _args(client, {'streamingSettings': _encode(streamingSettings.toJson()), 'streamId': streamId?.toJson()}),
  );

  //////////////////////////////////////////////////////////////////////////////////////////////
  // Live streaming
  //////////////////////////////////////////////////////////////////////////////////////////////

  @override
  Future<StreamId> startLiveStream(
    CallClientHandle client,
    LiveStreamEndpoints endpoints,
    StreamingSettings? streamingSettings,
    StreamId? streamId,
    bool? forceNew,
  ) async => StreamId.fromJson(
    (await _invokeJson(
      'startLiveStream',
      _args(client, {
        'endpoints': _encode(endpoints.toJson()),
        'streamingSettings': _encode(streamingSettings?.toJson()),
        'streamId': streamId?.toJson(),
        'forceNew': forceNew,
      }),
    ))['streamId'],
  );

  @override
  Future<void> stopLiveStream(CallClientHandle client, StreamId? streamId) =>
      _invoke<void>('stopLiveStream', _args(client, {'streamId': streamId?.toJson()}));

  @override
  Future<void> updateLiveStream(CallClientHandle client, StreamingSettings streamingSettings, StreamId? streamId) =>
      _invoke<void>(
        'updateLiveStream',
        _args(client, {'streamingSettings': _encode(streamingSettings.toJson()), 'streamId': streamId?.toJson()}),
      );

  @override
  Future<void> addLiveStreamingEndpoints(
    CallClientHandle client,
    PreconfiguredLiveStreamEndpoints endpoints,
    StreamId? streamId,
  ) => _invoke<void>(
    'addLiveStreamingEndpoints',
    _args(client, {'endpoints': _encode(endpoints.toJson()), 'streamId': streamId?.toJson()}),
  );

  @override
  Future<void> removeLiveStreamingEndpoints(
    CallClientHandle client,
    PreconfiguredLiveStreamEndpoints endpoints,
    StreamId? streamId,
  ) => _invoke<void>(
    'removeLiveStreamingEndpoints',
    _args(client, {'endpoints': _encode(endpoints.toJson()), 'streamId': streamId?.toJson()}),
  );

  //////////////////////////////////////////////////////////////////////////////////////////////
  // Video textures
  //////////////////////////////////////////////////////////////////////////////////////////////

  @override
  Future<TextureHandle> renderTrackTexture(MediaStreamTrack track) async {
    final textureId = await _invoke<int>('createVideoTexture', {'trackId': track.id});
    if (textureId == null) throw OperationFailedException('createVideoTexture returned no texture id');
    return TextureHandle(textureId);
  }

  @override
  Future<void> disposeTextureRenderer(TextureHandle renderer) =>
      _invoke<void>('disposeVideoTexture', {'textureId': renderer.textureId});
}
