// © 2026 Daily, Co. All Rights Reserved
//
// The native half of daily-flutter on Android, implemented over daily-android's public API.
//
// Two surfaces, each with its own drift check against the Dart side: the method channel
// (`make check-shim-contract`) and the listener callbacks Dart has an Event for
// (`make check-event-contract`).
//
// The wire contract is defined by the Dart side, in
// `lib/src/platform/method_channel_bridge.dart`, and is the same one the iOS plugin implements:
//
//   - every payload crosses as a JSON *string*
//   - a result is the JSON daily-core produces, which is the shape the Dart models read
//   - an event is daily-core's own event JSON, carrying `action`, plus a `clientId` beside it
//     so Dart can route it to the right client
//
// `make compile-android` compiles this file on its own, without building an app.

package co.daily.daily_flutter

import android.content.Context
import android.os.Handler
import android.os.Looper
import android.view.Surface
import co.daily.CallClient
import co.daily.CallClientListener
import co.daily.WrappingSdk
import co.daily.capture.VideoTrackCapturerToSurface
import co.daily.model.AvailableDevices
import co.daily.model.CallState
import co.daily.model.NetworkStats
import co.daily.model.ParticipantCounts
import co.daily.model.MediaStreamTrack
import co.daily.model.MeetingToken
import co.daily.model.Participant
import co.daily.model.ParticipantId
import co.daily.model.ParticipantLeftReason
import co.daily.model.Recipient
import co.daily.model.RequestListener
import co.daily.model.RequestListenerWithData
import co.daily.model.RequestResult
import co.daily.model.RequestResultWithData
import co.daily.model.RemoteParticipantUpdate
import co.daily.model.livestream.LiveStreamEndpoints
import co.daily.model.livestream.LiveStreamStatus
import co.daily.model.recording.RecordingStatus
import co.daily.model.streaming.StreamId
import co.daily.model.streaming.StreamingSettings
import co.daily.model.streaming.StreamingStartMode
import co.daily.model.streaming.StreamingUpdateSettings
import co.daily.settings.ClientSettingsUpdate
import co.daily.settings.InputSettings
import co.daily.settings.InputSettingsUpdate
import co.daily.settings.PublishingSettings
import co.daily.settings.PublishingSettingsUpdate
import co.daily.settings.subscription.SubscriptionProfile
import co.daily.settings.subscription.SubscriptionProfileSettings
import co.daily.settings.subscription.SubscriptionSettings
import co.daily.settings.subscription.SubscriptionProfileSettingsUpdate
import co.daily.settings.subscription.SubscriptionSettingsUpdate
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.view.TextureRegistry
import kotlinx.serialization.encodeToString
import kotlinx.serialization.json.Json
import kotlinx.serialization.encodeToString
import kotlinx.serialization.json.JsonObject
import kotlinx.serialization.encodeToString
import kotlinx.serialization.json.JsonPrimitive
import kotlinx.serialization.json.buildJsonObject
import kotlinx.serialization.json.encodeToJsonElement
import kotlinx.serialization.json.put
import java.util.UUID

class DailyFlutterPlugin :
    FlutterPlugin,
    MethodChannel.MethodCallHandler,
    EventChannel.StreamHandler {

    private companion object {
        const val METHOD_CHANNEL = "co.daily.daily_flutter/methods"
        const val EVENT_CHANNEL = "co.daily.daily_flutter/events"
    }

    private lateinit var context: Context
    private lateinit var methodChannel: MethodChannel
    private lateinit var eventChannel: EventChannel
    private lateinit var textureRegistry: TextureRegistry

    private var eventSink: EventChannel.EventSink? = null

    /**
     * EventChannel.EventSink is @UiThread, and daily-android's callbacks do not all arrive there:
     * a capturer's resolution change comes in on VideoCapturerThread, and delivering an event
     * from it throws inside Flutter, which libwebrtc's JNI layer then turns into an abort
     * ("Check failed: !env->ExceptionCheck()"). Everything sent to Dart hops here first.
     */
    private val mainHandler = Handler(Looper.getMainLooper())

    /** Dart addresses a client by id, so nothing resembling a pointer crosses the channel. */
    private val clients = mutableMapOf<Int, CallClient>()
    private val clientIds = mutableMapOf<CallClient, Int>()
    private var nextClientId = 0

    private val textures = mutableMapOf<Long, TextureBinding>()

    /**
     * Matches the private encoder inside daily-android's CallClient. `explicitNulls` in
     * particular has to agree: daily-core's JSON states nulls rather than omitting the key.
     */
    private val json = Json { ignoreUnknownKeys = true; explicitNulls = true }

    private class TextureBinding(
        val entry: TextureRegistry.SurfaceTextureEntry,
        val surface: Surface,
        val capturer: VideoTrackCapturerToSurface
    ) {
        fun release() {
            capturer.track = null
            capturer.release()
            surface.release()
            entry.release()
        }
    }

    // ---------------------------------------------------------------------------------------
    // Plugin lifecycle
    // ---------------------------------------------------------------------------------------

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        context = binding.applicationContext
        textureRegistry = binding.textureRegistry

        methodChannel = MethodChannel(binding.binaryMessenger, METHOD_CHANNEL)
        methodChannel.setMethodCallHandler(this)

        eventChannel = EventChannel(binding.binaryMessenger, EVENT_CHANNEL)
        eventChannel.setStreamHandler(this)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        methodChannel.setMethodCallHandler(null)
        eventChannel.setStreamHandler(null)

        releaseAll()
    }

    /**
     * Releases every client and texture: when the engine goes away, and when a new Dart isolate
     * starts. A hot restart replaces the isolate but not this plugin, so whatever the old isolate
     * created is still here, in its call, with no Dart left that can reach it.
     *
     * Client ids keep counting rather than restarting, so an event already posted for an old
     * client cannot reach a new client that reused its id.
     */
    private fun releaseAll() {
        textures.values.forEach { it.release() }
        textures.clear()

        clients.values.forEach { it.release() }
        clients.clear()
        clientIds.clear()
    }

    override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
        eventSink = events
    }

    override fun onCancel(arguments: Any?) {
        eventSink = null
    }

    // ---------------------------------------------------------------------------------------
    // Method channel
    // ---------------------------------------------------------------------------------------

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        try {
            when (call.method) {
                "reset" -> {
                    releaseAll()
                    result.success(null)
                }
                "createClient" -> result.success(createClient(call))
                "destroyClient" -> destroyClient(call, result)

                // Read-back state: look the client up, encode what daily-android already holds.
                "participants" -> result.success(encodedParticipants(client(call)))
                "inputs" -> result.success(json.encodeToString(client(call).inputs()))
                "publishing" -> result.success(json.encodeToString(client(call).publishing()))
                "availableDevices" -> result.success(json.encodeToString(client(call).availableDevices()))
                "subscriptions" -> result.success(json.encodeToString(client(call).subscriptions()))
                "subscriptionProfiles" ->
                    result.success(json.encodeToString(client(call).subscriptionProfiles()))

                "join" -> join(call, result)
                "leave" -> client(call).leave(requestListener(call.method, result))
                "setUsername" -> setUsername(call, result)
                "callConfigFor" -> callConfigFor(call, result)

                "updateInputs" -> updateInputs(call, result)
                "updatePublishing" -> updatePublishing(call, result)
                "updateSubscriptions" -> updateSubscriptions(call, result)
                "updateSubscriptionProfiles" -> updateSubscriptionProfiles(call, result)

                "updateRemoteParticipants" -> updateRemoteParticipants(call, result)
                "ejectRemoteParticipants" -> ejectRemoteParticipants(call, result)
                "sendAppMessage" -> sendAppMessage(call, result)

                "startRecording" -> startRecording(call, result)
                "stopRecording" -> client(call).stopRecording(
                    streamId(call),
                    requestListener(call.method, result)
                )
                "updateRecording" -> updateRecording(call, result)

                "startLiveStream" -> startLiveStream(call, result)
                "stopLiveStream" -> client(call).stopLiveStream(
                    streamId(call),
                    requestListener(call.method, result)
                )
                "updateLiveStream" -> updateLiveStream(call, result)
                "addLiveStreamingEndpoints" -> addLiveStreamingEndpoints(call, result)
                "removeLiveStreamingEndpoints" -> removeLiveStreamingEndpoints(call, result)

                "createVideoTexture" -> createVideoTexture(call, result)
                "disposeVideoTexture" -> disposeVideoTexture(call, result)

                // Dart turns this into an OperationFailedException naming the method.
                else -> result.notImplemented()
            }
        } catch (error: Throwable) {
            result.error(errorCode(call.method), error.message ?: error.toString(), null)
        }
    }

    private fun errorCode(method: String) = "$method-failed"

    // ---------------------------------------------------------------------------------------
    // Argument helpers
    // ---------------------------------------------------------------------------------------

    private fun client(call: MethodCall): CallClient {
        val id = call.argument<Int>("clientId") ?: throw IllegalArgumentException("Missing clientId")
        return clients[id] ?: throw IllegalArgumentException("No such client: $id")
    }

    /** Dart omits an optional argument by sending null rather than by leaving the key out. */
    private inline fun <reified T> decodeOrNull(call: MethodCall, key: String): T? =
        call.argument<String>(key)?.let { json.decodeFromString<T>(it) }

    private inline fun <reified T> decode(call: MethodCall, key: String): T =
        decodeOrNull<T>(call, key) ?: throw IllegalArgumentException("Missing $key")

    /** A stream id crosses as its UUID string, which is what StreamId.toJson produces. */
    private fun streamId(call: MethodCall): StreamId? =
        call.argument<String>("streamId")?.let { StreamId(UUID.fromString(it)) }

    /**
     * daily-android reports a request through a listener rather than by throwing, so every
     * asynchronous method funnels through one of these two.
     */
    private fun requestListener(method: String, result: MethodChannel.Result) =
        RequestListener { requestResult: RequestResult ->
            val error = requestResult.error
            if (error != null) {
                result.error(errorCode(method), error.msg, null)
            } else {
                result.success(null)
            }
        }

    private fun <T> dataListener(
        method: String,
        result: MethodChannel.Result,
        encode: (T) -> String
    ) = RequestListenerWithData<T> { requestResult: RequestResultWithData<T> ->
        val error = requestResult.error
        val success = requestResult.success
        if (error != null || success == null) {
            result.error(errorCode(method), error?.msg ?: "no result", null)
        } else {
            result.success(encode(success))
        }
    }

    /** Dart reads a started stream's id out of a one-key object. */
    private fun encodedStreamId(id: StreamId): String =
        buildJsonObject { put("streamId", id.id.toString()) }.toString()

    /**
     * daily-android's Participants serializes as `{"local": ..., "all": {id: ...}}`, but Dart
     * expects daily-core's shape: the local participant under "local" and every remote one
     * beside it, keyed by id, with no "all" wrapper. Encoding the Kotlin model directly makes
     * Participants.fromJson read the "all" object as though it were a participant, which fails
     * on the missing id.
     */
    private fun encodedParticipants(client: CallClient): String {
        val participants = client.participants()

        return buildJsonObject {
            put("local", json.encodeToJsonElement(participants.local))
            participants.all.forEach { (id, participant) ->
                if (id != participants.local.id) {
                    put(id.toString(), json.encodeToJsonElement(participant))
                }
            }
        }.toString()
    }

    // ---------------------------------------------------------------------------------------
    // Client lifecycle
    // ---------------------------------------------------------------------------------------

    private fun createClient(call: MethodCall): Int {
        // Daily sees daily-flutter rather than daily-android: some behaviour is decided by the SDK
        // a call comes from, adaptive bitrate among it. Read when the first client is created.
        WrappingSdk.set("daily-flutter", call.argument<String>("sdkVersion") ?: "unknown")

        val id = nextClientId++
        val client = CallClient(context)
        client.addListener(listenerFor(id))

        clients[id] = client
        // Listener callbacks carry the client, not its id, so the reverse mapping is what lets
        // an event name the client it belongs to.
        clientIds[client] = id

        return id
    }

    private fun destroyClient(call: MethodCall, result: MethodChannel.Result) {
        val id = call.argument<Int>("clientId") ?: throw IllegalArgumentException("Missing clientId")
        clients.remove(id)?.also { clientIds.remove(it); it.release() }
        result.success(null)
    }

    // ---------------------------------------------------------------------------------------
    // Call
    // ---------------------------------------------------------------------------------------

    private fun join(call: MethodCall, result: MethodChannel.Result) {
        val url = call.argument<String>("url") ?: throw IllegalArgumentException("Missing url")
        val token = call.argument<String>("token")?.let { MeetingToken(it) }
        val settings = decodeOrNull<ClientSettingsUpdate>(call, "clientSettings")

        client(call).join(url, token, settings, dataListener(call.method, result) {
            json.encodeToString(it)
        })
    }

    private fun setUsername(call: MethodCall, result: MethodChannel.Result) {
        val username = call.argument<String>("username")
            ?: throw IllegalArgumentException("Missing username")
        client(call).setUserName(username, requestListener(call.method, result))
    }

    private fun callConfigFor(call: MethodCall, result: MethodChannel.Result) {
        val url = call.argument<String>("url") ?: throw IllegalArgumentException("Missing url")
        val token = call.argument<String>("token")?.let { MeetingToken(it) }

        client(call).callConfigFor(url, token, dataListener(call.method, result) {
            json.encodeToString(it)
        })
    }

    // ---------------------------------------------------------------------------------------
    // Settings
    // ---------------------------------------------------------------------------------------

    private fun updateInputs(call: MethodCall, result: MethodChannel.Result) {
        val update = decode<InputSettingsUpdate>(call, "inputSettings")
        client(call).updateInputs(update, requestListener(call.method, result))
    }

    private fun updatePublishing(call: MethodCall, result: MethodChannel.Result) {
        val update = decode<PublishingSettingsUpdate>(call, "publishing")
        client(call).updatePublishing(update, requestListener(call.method, result))
    }

    private fun updateSubscriptions(call: MethodCall, result: MethodChannel.Result) {
        // An omitted side means "change nothing there", which an empty map expresses.
        val byId = decodeOrNull<Map<ParticipantId, SubscriptionSettingsUpdate>>(
            call,
            "forParticipants"
        ) ?: emptyMap()
        val byProfile = decodeOrNull<Map<SubscriptionProfile, SubscriptionSettingsUpdate>>(
            call,
            "forParticipantsWithProfiles"
        ) ?: emptyMap()

        client(call).updateSubscriptions(byId, byProfile, requestListener(call.method, result))
    }

    private fun updateSubscriptionProfiles(call: MethodCall, result: MethodChannel.Result) {
        val byProfile =
            decode<Map<SubscriptionProfile, SubscriptionProfileSettingsUpdate>>(call, "forProfiles")
        client(call).updateSubscriptionProfiles(byProfile, requestListener(call.method, result))
    }

    // ---------------------------------------------------------------------------------------
    // Remote participants
    // ---------------------------------------------------------------------------------------

    private fun updateRemoteParticipants(call: MethodCall, result: MethodChannel.Result) {
        val updates = decode<Map<ParticipantId, RemoteParticipantUpdate>>(
            call,
            "updates"
        )
        client(call).updateRemoteParticipants(updates, requestListener(call.method, result))
    }

    private fun ejectRemoteParticipants(call: MethodCall, result: MethodChannel.Result) {
        val ids = decode<List<ParticipantId>>(call, "ids")
        client(call).ejectRemoteParticipants(ids, requestListener(call.method, result))
    }

    private fun sendAppMessage(call: MethodCall, result: MethodChannel.Result) {
        // Dart hands the message over already serialized, so it is passed through as text.
        val message = call.argument<String>("data")
            ?: throw IllegalArgumentException("Missing data")
        val recipient = call.argument<String>("recipient")
            ?.let { Recipient.Participant(ParticipantId(UUID.fromString(it))) }
            ?: Recipient.All

        client(call).sendAppMessage(message, recipient, requestListener(call.method, result))
    }

    // ---------------------------------------------------------------------------------------
    // Recording
    // ---------------------------------------------------------------------------------------

    /** Dart sends forceNew as a nullable bool; daily-android takes a two-valued enum. */
    private fun startMode(call: MethodCall): StreamingStartMode =
        if (call.argument<Boolean>("forceNew") == true) {
            StreamingStartMode.forceNew
        } else {
            StreamingStartMode.onlyIfNotAlreadyStreaming
        }

    private fun startRecording(call: MethodCall, result: MethodChannel.Result) {
        client(call).startRecording(
            decodeOrNull<StreamingSettings>(call, "streamingSettings"),
            streamId(call),
            startMode(call),
            dataListener(call.method, result) { encodedStreamId(it) }
        )
    }

    private fun updateRecording(call: MethodCall, result: MethodChannel.Result) {
        client(call).updateRecording(
            decode<StreamingUpdateSettings>(call, "streamingSettings"),
            streamId(call),
            requestListener(call.method, result)
        )
    }

    // ---------------------------------------------------------------------------------------
    // Live streaming
    // ---------------------------------------------------------------------------------------

    private fun startLiveStream(call: MethodCall, result: MethodChannel.Result) {
        client(call).startLiveStream(
            decode<LiveStreamEndpoints>(call, "endpoints"),
            decodeOrNull<StreamingSettings>(call, "streamingSettings"),
            streamId(call),
            startMode(call),
            dataListener(call.method, result) { encodedStreamId(it) }
        )
    }

    private fun updateLiveStream(call: MethodCall, result: MethodChannel.Result) {
        client(call).updateLiveStream(
            decode<StreamingUpdateSettings>(call, "streamingSettings"),
            streamId(call),
            requestListener(call.method, result)
        )
    }

    private fun addLiveStreamingEndpoints(call: MethodCall, result: MethodChannel.Result) {
        client(call).addLiveStreamingEndpoints(
            decode<LiveStreamEndpoints.Preconfigured>(call, "endpoints"),
            streamId(call),
            requestListener(call.method, result)
        )
    }

    private fun removeLiveStreamingEndpoints(call: MethodCall, result: MethodChannel.Result) {
        client(call).removeLiveStreamingEndpoints(
            decode<LiveStreamEndpoints.Preconfigured>(call, "endpoints"),
            streamId(call),
            requestListener(call.method, result)
        )
    }

    // ---------------------------------------------------------------------------------------
    // Video textures
    // ---------------------------------------------------------------------------------------

    /**
     * Dart identifies a track by the id it already knows from the participant model, so the track
     * itself never crosses the channel.
     *
     * MediaStreamTrack is itself an id, and VideoTrackCapturerToSurface resolves it to a
     * renderable track internally.
     */
    private fun trackWithId(trackId: String): MediaStreamTrack? =
        clients.values.asSequence()
            .flatMap { it.participants().all.values.asSequence() }
            .flatMap { participant ->
                sequenceOf(participant.media?.camera?.track, participant.media?.screenVideo?.track)
            }
            .filterNotNull()
            .firstOrNull { it.id == trackId }

    private fun createVideoTexture(call: MethodCall, result: MethodChannel.Result) {
        val trackId = call.argument<String>("trackId")
            ?: throw IllegalArgumentException("Missing trackId")
        val track = trackWithId(trackId) ?: throw IllegalArgumentException("No such track")

        val entry = textureRegistry.createSurfaceTexture()
        val surfaceTexture = entry.surfaceTexture()
        val surface = Surface(surfaceTexture)

        val capturer = VideoTrackCapturerToSurface(
            context,
            surface,
            object : VideoTrackCapturerToSurface.Listener {
                override fun onResolutionChanged(width: Int, height: Int) {
                    surfaceTexture.setDefaultBufferSize(width, height)
                    // A platform event: not tied to a client, and distinguished by 'type' rather
                    // than 'action', which is what PlatformEvent.fromJson dispatches on.
                    send(
                        buildJsonObject {
                            put("type", "videoTrackUpdated")
                            put("trackId", trackId)
                            put("width", width)
                            put("height", height)
                            // The capturer reports post-rotation dimensions, so Dart is told the
                            // frame needs no further turning.
                            put("rotation", 0)
                        }
                    )
                }
            }
        )
        capturer.track = track

        textures[entry.id()] = TextureBinding(entry, surface, capturer)
        result.success(entry.id())
    }

    private fun disposeVideoTexture(call: MethodCall, result: MethodChannel.Result) {
        val textureId = when (val raw = call.argument<Any>("textureId")) {
            is Int -> raw.toLong()
            is Long -> raw
            else -> throw IllegalArgumentException("Missing textureId")
        }

        textures.remove(textureId)?.release()
        result.success(null)
    }

    // ---------------------------------------------------------------------------------------
    // Events
    // ---------------------------------------------------------------------------------------

    private fun send(payload: JsonObject) {
        val serialized = payload.toString()
        mainHandler.post { eventSink?.success(serialized) }
    }

    /**
     * Sends a client event in daily-core's own shape: `action` plus the payload's own keys, with
     * `clientId` beside them so Dart can route it.
     */
    private fun send(action: String, clientId: Int, body: JsonObject) {
        send(
            buildJsonObject {
                body.forEach { (key, value) -> put(key, value) }
                put("action", action)
                put("clientId", clientId)
            }
        )
    }

    private inline fun <reified T> encodedObject(value: T): JsonObject =
        json.encodeToJsonElement(value) as JsonObject

    /** The payload shared by the stream events: an id, and for the failures a message. */
    private fun streamIdObject(streamId: StreamId, message: String? = null): JsonObject =
        buildJsonObject {
            put("streamId", JsonPrimitive(streamId.id.toString()))
            message?.let { put("message", JsonPrimitive(it)) }
        }

    // CallClientListener has a default implementation for every callback, so a slice can adopt
    // only the ones it needs. Each is the same shape: name the action daily-core uses, and nest
    // the encoded model under the key daily-core nests it under.
    //
    // The listener is built per client and closes over that client's id. A callback does not say
    // which client it came from, so a single shared listener could not route its events.
    private fun listenerFor(clientId: Int) = object : CallClientListener {
        override fun onParticipantJoined(participant: Participant) {
            send("participant-joined", clientId, buildJsonObject {
                put("participant", json.encodeToJsonElement(participant))
            })
        }

        override fun onParticipantUpdated(participant: Participant) {
            send("participant-updated", clientId, buildJsonObject {
                put("participant", json.encodeToJsonElement(participant))
            })
        }

        override fun onParticipantLeft(participant: Participant, reason: ParticipantLeftReason) {
            send("participant-left", clientId, buildJsonObject {
                put("participant", json.encodeToJsonElement(participant))
            })
        }

        override fun onActiveSpeakerChanged(activeSpeaker: Participant?) {
            send("active-speaker-changed", clientId, buildJsonObject {
                put("participant", json.encodeToJsonElement(activeSpeaker))
            })
        }

        override fun onInputsUpdated(inputSettings: InputSettings) {
            send("inputs-updated", clientId, buildJsonObject {
                put("inputs", json.encodeToJsonElement(inputSettings))
            })
        }

        override fun onPublishingUpdated(publishingSettings: PublishingSettings) {
            send("publishing-updated", clientId, buildJsonObject {
                put("publishing", json.encodeToJsonElement(publishingSettings))
            })
        }

        override fun onCallStateUpdated(state: CallState) {
            // CallStateData is a union keyed on "state", so the state and the configuration sit
            // at the top level of the event rather than nested under a key.
            //
            // The configuration is required for `joined` and absent otherwise. daily-android's
            // public listener does not pass it -- only the internal one does -- so it is read
            // back off the client, which is set before this callback runs.
            send("call-state-updated", clientId, buildJsonObject {
                put("state", JsonPrimitive(state.name))
                if (state == CallState.joined) {
                    clients[clientId]?.callConfiguration()?.let {
                        put("callConfiguration", json.encodeToJsonElement(it))
                    }
                }
            })
        }

        override fun onError(message: String) {
            send("error", clientId, buildJsonObject { put("message", JsonPrimitive(message)) })
        }

        override fun onSubscriptionsUpdated(subscriptions: Map<ParticipantId, SubscriptionSettings>) {
            send("subscriptions-updated", clientId, buildJsonObject {
                put("subscriptions", buildJsonObject {
                    subscriptions.forEach { (id, settings) ->
                        put(id.uuid.toString(), json.encodeToJsonElement(settings))
                    }
                })
            })
        }

        override fun onSubscriptionProfilesUpdated(
            subscriptionProfiles: Map<SubscriptionProfile, SubscriptionProfileSettings>
        ) {
            send("subscription-profiles-updated", clientId, buildJsonObject {
                put("profiles", buildJsonObject {
                    subscriptionProfiles.forEach { (profile, settings) ->
                        put(profile.id.orEmpty(), json.encodeToJsonElement(settings))
                    }
                })
            })
        }

        override fun onAppMessage(message: String, from: ParticipantId) {
            // Dart re-encodes msgData, so it crosses as the parsed JSON rather than as a string
            // containing JSON -- otherwise the application receives a quoted string.
            send("app-message", clientId, buildJsonObject {
                put("msgData", json.parseToJsonElement(message))
                put("from", JsonPrimitive(from.uuid.toString()))
            })
        }

        override fun onAppMessageFromRestApi(message: String) {
            // daily-core sends these as an ordinary app-message from "api", which is how Dart has
            // always received them; daily-android splits them into a callback of their own.
            send("app-message", clientId, buildJsonObject {
                put("msgData", json.parseToJsonElement(message))
                put("from", JsonPrimitive("api"))
            })
        }

        override fun onParticipantCountsUpdated(newParticipantCounts: ParticipantCounts) {
            // ParticipantCounts.fromJson reads the event object itself, so these are not nested.
            send("participant-counts-updated", clientId, encodedObject(newParticipantCounts))
        }

        override fun onNetworkStatsUpdated(newNetworkStatistics: NetworkStats) {
            // As above: NetworkStats.fromJson reads the event object itself.
            send("network-stats-updated", clientId, encodedObject(newNetworkStatistics))
        }

        override fun onRecordingStarted(status: RecordingStatus) {
            send("recording-started", clientId, buildJsonObject {
                put("status", json.encodeToJsonElement(status))
            })
        }

        override fun onRecordingStopped(streamId: StreamId) {
            send("recording-stopped", clientId, streamIdObject(streamId))
        }

        override fun onRecordingError(streamId: StreamId, message: String) {
            send("recording-error", clientId, streamIdObject(streamId, message))
        }

        override fun onLiveStreamStarted(status: LiveStreamStatus) {
            send("live-stream-started", clientId, buildJsonObject {
                put("status", json.encodeToJsonElement(status))
            })
        }

        override fun onLiveStreamStopped(streamId: StreamId) {
            send("live-stream-stopped", clientId, streamIdObject(streamId))
        }

        override fun onLiveStreamError(streamId: StreamId, message: String) {
            send("live-stream-error", clientId, streamIdObject(streamId, message))
        }

        override fun onLiveStreamWarning(streamId: StreamId, message: String) {
            send("live-stream-warning", clientId, streamIdObject(streamId, message))
        }

        override fun onAvailableDevicesUpdated(availableDevices: AvailableDevices) {
            // A client event like any other. The audio route is process-wide, but daily-android
            // already fans a device change out to every CallClient, each of which reports it
            // here. As a platform event, every client's report would reach every Dart
            // CallClient: N copies per change.
            //
            // Event.fromJson hands the whole object to Devices.fromJson, so the device lists sit
            // beside 'action' rather than nested under a key.
            send("available-devices-updated", clientId, encodedObject(availableDevices))
        }
    }
}
