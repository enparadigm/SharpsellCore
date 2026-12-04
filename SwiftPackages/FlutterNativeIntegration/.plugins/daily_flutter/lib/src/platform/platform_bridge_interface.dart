// © 2026 Daily, Co. All Rights Reserved

// The signatures follow CallClient's calls, positional booleans included.
// ignore_for_file: avoid_positional_boolean_parameters

import '../model.dart';
import '../platform_event.dart';
import 'method_channel_bridge.dart';

/// A handle to a call client living in the native layer, identified by id alone.
class CallClientHandle {
  const CallClientHandle(this.id);

  final int id;

  @override
  String toString() => 'CallClientHandle($id)';
}

/// A handle to a texture the native layer is rendering a video track into.
///
/// `VideoView` only ever reads `textureId` and otherwise passes this straight back.
class TextureHandle {
  const TextureHandle(this.textureId);

  final int textureId;

  @override
  String toString() => 'TextureHandle($textureId)';
}

/// The contract between `CallClient` and whatever implements the calls it makes.
abstract class DailyPlatformBridge {
  /// The bridge everything above this line talks to.
  ///
  /// Settable so a test can substitute a fake without every caller having to take one as a
  /// parameter.
  static DailyPlatformBridge instance = MethodChannelPlatformBridge()..discardNativeState();

  /// State change events from the native layer, keyed by the client they belong to.
  Stream<MapEntry<int, Event>> get events;

  /// Updates from the platform layer that are not tied to a single client.
  Stream<PlatformEvent> get platformEvents;

  Future<CallClientHandle> createClient();

  Future<void> destroyCallClient(CallClientHandle client);

  Future<Devices> availableDevices(CallClientHandle client);

  Future<Participants> participants(CallClientHandle client);

  Future<InputSettings> inputs(CallClientHandle client);

  Future<PublishingSettings> publishing(CallClientHandle client);

  Future<Map<ParticipantId, SubscriptionSettings>> subscriptions(CallClientHandle client);

  Future<Map<SubscriptionProfile, MediaSubscriptionSettings>> subscriptionProfiles(CallClientHandle client);

  Future<CallJoinData> join(CallClientHandle client, Uri url, [ClientSettingsUpdate? clientSettings, String? token]);

  Future<void> leave(CallClientHandle client);

  Future<CallConfig> callConfigFor(CallClientHandle client, Uri url, String? token);

  Future<void> setUsername(CallClientHandle client, String username);

  Future<void> updateInputs(CallClientHandle client, InputSettingsUpdate inputSettings);

  Future<void> updatePublishing(CallClientHandle client, PublishingSettingsUpdate publishing);

  Future<void> updateSubscriptions(
    CallClientHandle client,
    Map<ParticipantId, SubscriptionSettingsUpdate>? forParticipants,
    Map<SubscriptionProfile, SubscriptionSettingsUpdate>? forParticipantsWithProfiles,
  );

  Future<void> updateSubscriptionProfiles(
    CallClientHandle client,
    Map<SubscriptionProfile, MediaSubscriptionSettingsUpdate> forProfiles,
  );

  Future<void> updateRemoteParticipants(CallClientHandle client, RemoteParticipantSettingsUpdatesById updates);

  Future<void> ejectRemoteParticipants(CallClientHandle client, List<ParticipantId> ids);

  Future<void> sendAppMessage(CallClientHandle client, String data, ParticipantId? recipient);

  Future<StreamId> startRecording(
    CallClientHandle client,
    StreamingSettings? streamingSettings,
    StreamId? streamId,
    bool? forceNew,
  );

  Future<void> stopRecording(CallClientHandle client, StreamId? streamId);

  Future<void> updateRecording(CallClientHandle client, StreamingSettingsUpdate streamingSettings, StreamId? streamId);

  Future<StreamId> startLiveStream(
    CallClientHandle client,
    LiveStreamEndpoints endpoints,
    StreamingSettings? streamingSettings,
    StreamId? streamId,
    bool? forceNew,
  );

  Future<void> stopLiveStream(CallClientHandle client, StreamId? streamId);

  Future<void> updateLiveStream(CallClientHandle client, StreamingSettings streamingSettings, StreamId? streamId);

  Future<void> addLiveStreamingEndpoints(
    CallClientHandle client,
    PreconfiguredLiveStreamEndpoints endpoints,
    StreamId? streamId,
  );

  Future<void> removeLiveStreamingEndpoints(
    CallClientHandle client,
    PreconfiguredLiveStreamEndpoints endpoints,
    StreamId? streamId,
  );

  Future<TextureHandle> renderTrackTexture(MediaStreamTrack track);

  Future<void> disposeTextureRenderer(TextureHandle renderer);
}
