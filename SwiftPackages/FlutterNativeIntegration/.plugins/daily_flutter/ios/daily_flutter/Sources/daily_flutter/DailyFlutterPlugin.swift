// © 2026 Daily, Co. All Rights Reserved
//
// The native half of daily-flutter on iOS, implemented over daily-ios's public API.
//
// Two surfaces, each with its own drift check against the Dart side: the method channel
// (`make check-shim-contract`) and the delegate callbacks Dart has an Event for
// (`make check-event-contract`).
//
// `Daily` and `Flutter` are the only dependencies. In particular there is no `import WebRTC`:
// daily-ios brings its own, and a second copy in the app crashes at runtime.
//
// The wire contract is defined by the Dart side, in
// `lib/src/platform/method_channel_bridge.dart`:
//
//   - every payload crosses as a JSON *string*
//   - a result is the JSON daily-core produces, which is the shape the Dart models read
//   - an event is daily-core's own event JSON, carrying `action`, plus a `clientId` beside it
//     so Dart can route it to the right client

import Daily
import Flutter

/// Main-actor confined, because `CallClient` is (`@MainActor`, CallClient.swift:44), so every
/// call into daily-ios has to happen here. In practice it costs nothing: Flutter already invokes
/// method-channel handlers on the platform thread.
@MainActor
public final class DailyFlutterPlugin: NSObject, FlutterPlugin {
    /// Entry point for Flutter's generated plugin registrant, so the shim can be declared as the
    /// plugin class in pubspec.yaml instead of being constructed by hand in an AppDelegate.
    nonisolated public static func register(with registrar: FlutterPluginRegistrar) {
        MainActor.assumeIsolated {
            let plugin = DailyFlutterPlugin(registrar: registrar)
            registrar.publish(plugin)
        }
    }

    private let registry: FlutterTextureRegistry
    private let methodChannel: FlutterMethodChannel
    private let eventChannel: FlutterEventChannel

    /// Set once Dart subscribes to the event channel. Events before that are dropped.
    private var eventSink: FlutterEventSink?

    /// Dart addresses a client by id, so that nothing resembling a pointer crosses the channel.
    private var clients: [Int: CallClient] = [:]
    private var clientIDs: [ObjectIdentifier: Int] = [:]
    private var nextClientID = 0

    private var textures: [Int64: DailyFlutterVideoTexture] = [:]

    /// Matches `JSONEncoder.daily()`, which is `@_spi(Testing)` and so not for a plugin to use.
    /// The date strategy is the part that matters: daily-core's timestamps are seconds from 1970.
    private let encoder: JSONEncoder = {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .secondsSince1970
        return encoder
    }()

    private let decoder: JSONDecoder = {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .secondsSince1970
        return decoder
    }()

    public init(registrar: FlutterPluginRegistrar) {
        self.registry = registrar.textures()
        self.methodChannel = FlutterMethodChannel(
            name: "co.daily.daily_flutter/methods",
            binaryMessenger: registrar.messenger()
        )
        self.eventChannel = FlutterEventChannel(
            name: "co.daily.daily_flutter/events",
            binaryMessenger: registrar.messenger()
        )

        super.init()

        self.methodChannel.setMethodCallHandler { [weak self] call, result in
            // Flutter dispatches method calls on the platform thread, which is the main thread.
            MainActor.assumeIsolated {
                self?.dispatch(call, result: result)
            }
        }
        self.eventChannel.setStreamHandler(self)
    }
}

// MARK: - Method channel

extension DailyFlutterPlugin {
    // Named `dispatch` rather than `handle`, which is FlutterPlugin's own requirement:
    // this plugin installs its own method call handler in init rather than being
    // dispatched through the protocol.
    private func dispatch(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        let arguments = call.arguments as? [String: Any] ?? [:]

        do {
            switch call.method {
            case "reset":
                self.reset()
                result(nil)
            case "createClient":
                result(self.createClient(arguments))
            case "destroyClient":
                try self.destroyClient(arguments, result: result)

            // Read-back state. Every one of these is the same shape: look the client up, encode
            // the property daily-ios already holds.
            case "participants":
                result(try self.encoded(self.client(arguments).participants))
            case "inputs":
                result(try self.encoded(self.client(arguments).inputs))
            case "publishing":
                result(try self.encoded(self.client(arguments).publishing))
            case "availableDevices":
                result(try self.encoded(self.client(arguments).availableDevices))
            case "subscriptions":
                result(try self.encoded(self.client(arguments).subscriptions))
            case "subscriptionProfiles":
                result(try self.encoded(self.client(arguments).subscriptionProfiles))

            case "join":
                try self.join(arguments, result: result)
            case "leave":
                try self.leave(arguments, result: result)
            case "setUsername":
                try self.setUsername(arguments, result: result)

            case "updateInputs":
                try self.updateInputs(arguments, result: result)
            case "updatePublishing":
                try self.updatePublishing(arguments, result: result)

            case "callConfigFor":
                try self.callConfigFor(arguments, result: result)

            case "updateSubscriptions":
                try self.updateSubscriptions(arguments, result: result)
            case "updateSubscriptionProfiles":
                try self.updateSubscriptionProfiles(arguments, result: result)

            case "updateRemoteParticipants":
                try self.updateRemoteParticipants(arguments, result: result)
            case "ejectRemoteParticipants":
                try self.ejectRemoteParticipants(arguments, result: result)
            case "sendAppMessage":
                try self.sendAppMessage(arguments, result: result)

            case "startRecording":
                try self.startRecording(arguments, result: result)
            case "stopRecording":
                try self.stopRecording(arguments, result: result)
            case "updateRecording":
                try self.updateRecording(arguments, result: result)

            case "startLiveStream":
                try self.startLiveStream(arguments, result: result)
            case "stopLiveStream":
                try self.stopLiveStream(arguments, result: result)
            case "updateLiveStream":
                try self.updateLiveStream(arguments, result: result)
            case "addLiveStreamingEndpoints":
                try self.addLiveStreamingEndpoints(arguments, result: result)
            case "removeLiveStreamingEndpoints":
                try self.removeLiveStreamingEndpoints(arguments, result: result)

            case "createVideoTexture":
                try self.createVideoTexture(arguments, result: result)
            case "disposeVideoTexture":
                try self.disposeVideoTexture(arguments, result: result)

            default:
                // Dart turns this into an OperationFailedException naming the method, which is
                // how the unimplemented half of the surface reports itself for now.
                result(FlutterMethodNotImplemented)
            }
        } catch {
            result(Self.flutterError(for: call.method, error))
        }
    }

    private static func flutterError(for method: String, _ error: Swift.Error) -> FlutterError {
        FlutterError(
            code: (error as? ShimError)?.code ?? "\(method)-failed",
            // daily-core's own text, as Android reports it: Dart wraps it into
            // "<method> failed: <message>", and String(describing:) would add Swift's
            // description of the wrappers around it.
            message: (error as? LocalizedError)?.errorDescription ?? String(describing: error),
            details: nil
        )
    }

    private func encoded<T: Encodable>(_ value: T) throws -> String {
        guard let string = String(data: try self.encoder.encode(value), encoding: .utf8) else {
            throw ShimError.notUTF8
        }
        return string
    }

    /// Dart reads a started stream's id out of a one-key object, so it is wrapped here rather
    /// than returned bare.
    private func encodedStreamID(_ streamID: StreamID) throws -> String {
        let data = try JSONSerialization.data(withJSONObject: ["streamId": streamID.uuidString])
        guard let string = String(data: data, encoding: .utf8) else {
            throw ShimError.notUTF8
        }
        return string
    }

    private func decoded<T: Decodable>(_ type: T.Type, from arguments: [String: Any], key: String) throws -> T {
        guard let json = arguments[key] as? String, let data = json.data(using: .utf8) else {
            throw ShimError.missingArgument(key)
        }
        return try self.decoder.decode(type, from: data)
    }

    /// Dart omits an optional argument by sending null rather than by leaving the key out.
    private func decodedIfPresent<T: Decodable>(
        _ type: T.Type,
        from arguments: [String: Any],
        key: String
    ) throws -> T? {
        guard let json = arguments[key] as? String, let data = json.data(using: .utf8) else {
            return nil
        }
        return try self.decoder.decode(type, from: data)
    }

    /// A stream id crosses as its UUID string, which is what StreamID.toJson produces.
    private func streamID(from arguments: [String: Any], key: String = "streamId") throws -> StreamID? {
        guard let string = arguments[key] as? String else { return nil }
        guard let streamID = StreamID(uuidString: string) else {
            throw ShimError.missingArgument(key)
        }
        return streamID
    }

    /// Runs an async daily-ios call and reports it the way the method channel expects.
    ///
    /// Every asynchronous method below is this shape, so the error translation lives here rather
    /// than being repeated fourteen times.
    private func run(
        _ method: String,
        result: @escaping FlutterResult,
        _ body: @escaping () async throws -> Any?
    ) {
        Task {
            do {
                result(try await body())
            } catch {
                result(Self.flutterError(for: method, error))
            }
        }
    }
}

// MARK: - Errors

private enum ShimError: Swift.Error {
    case missingArgument(String)
    case unknownClient(Int)
    case noTrack
    case notUTF8

    var code: String {
        switch self {
        case .missingArgument: return "invalid-argument"
        case .unknownClient: return "unknown-client"
        case .noTrack: return "no-track"
        case .notUTF8: return "encoding-failed"
        }
    }
}

// MARK: - Client lifecycle

extension DailyFlutterPlugin {
    private func client(_ arguments: [String: Any]) throws -> CallClient {
        guard let id = arguments["clientId"] as? Int else {
            throw ShimError.missingArgument("clientId")
        }
        guard let client = self.clients[id] else {
            throw ShimError.unknownClient(id)
        }
        return client
    }

    private func createClient(_ arguments: [String: Any]) -> Int {
        // Daily sees daily-flutter rather than daily-ios: some behaviour is decided by the SDK a
        // call comes from, adaptive bitrate among it. Read when the first client is created.
        CallClient.setWrappingSDK(name: "daily-flutter", version: arguments["sdkVersion"] as? String ?? "unknown")

        let id = self.nextClientID
        self.nextClientID += 1

        let client = CallClient()
        client.delegate = self

        self.clients[id] = client
        // Delegate callbacks arrive carrying the client, not its id, so the reverse mapping is
        // what lets an event name the client it belongs to.
        self.clientIDs[ObjectIdentifier(client)] = id

        return id
    }

    /// Releases every client and texture, for a Dart isolate that has just started.
    ///
    /// A hot restart replaces the isolate but not this plugin, so whatever the old isolate
    /// created is still here, in its call, with no Dart left that can reach it. Dropping a
    /// client destroys it, which leaves the call; daily-ios does that off the main thread.
    /// Client ids keep counting rather than restarting, so an event already queued for an old
    /// client finds no id and is dropped instead of reaching a new client that reused it.
    private func reset() {
        for texture in self.textures.values {
            texture.dispose()
        }
        self.textures.removeAll()

        self.clients.removeAll()
        self.clientIDs.removeAll()
    }

    private func destroyClient(_ arguments: [String: Any], result: @escaping FlutterResult) throws {
        guard let id = arguments["clientId"] as? Int else {
            throw ShimError.missingArgument("clientId")
        }

        if let client = self.clients.removeValue(forKey: id) {
            self.clientIDs.removeValue(forKey: ObjectIdentifier(client))
        }

        result(nil)
    }
}

// MARK: - Call

extension DailyFlutterPlugin {
    private func join(_ arguments: [String: Any], result: @escaping FlutterResult) throws {
        let client = try self.client(arguments)

        guard
            let urlString = arguments["url"] as? String,
            let url = URL(string: urlString)
        else {
            throw ShimError.missingArgument("url")
        }

        let token = (arguments["token"] as? String).map(MeetingToken.init(stringValue:))
        // `settings` is not optional on daily-ios: an absent clientSettings means the default,
        // which is exactly what `.init()` is.
        let settings = (try? self.decoded(
            ClientSettingsUpdate.self,
            from: arguments,
            key: "clientSettings"
        )) ?? ClientSettingsUpdate()

        // daily-ios calls completions on its own "daily-emitter" thread, not the main one, so
        // this hops rather than asserting. MainActor.assumeIsolated does not hop -- it checks,
        // and traps the process when the check fails.
        client.join(url: url, token: token, settings: settings) { [weak self] joinResult in
            DispatchQueue.main.async {
                MainActor.assumeIsolated {
                    switch joinResult {
                    case .success(let data):
                        result((try? self?.encoded(data)) ?? nil)
                    case .failure(let error):
                        result(Self.flutterError(for: "join", error))
                    }
                }
            }
        }
    }

    private func leave(_ arguments: [String: Any], result: @escaping FlutterResult) throws {
        try self.client(arguments).leave { leaveResult in
            DispatchQueue.main.async {
                MainActor.assumeIsolated {
                    switch leaveResult {
                    case .success:
                        result(nil)
                    case .failure(let error):
                        result(Self.flutterError(for: "leave", error))
                    }
                }
            }
        }
    }

    private func setUsername(_ arguments: [String: Any], result: @escaping FlutterResult) throws {
        let client = try self.client(arguments)

        guard let username = arguments["username"] as? String else {
            throw ShimError.missingArgument("username")
        }

        Task {
            do {
                try await client.setUsername(username)
                result(nil)
            } catch {
                result(Self.flutterError(for: "setUsername", error))
            }
        }
    }
}

// MARK: - Settings

extension DailyFlutterPlugin {
    private func updateInputs(_ arguments: [String: Any], result: @escaping FlutterResult) throws {
        let client = try self.client(arguments)
        let update = try self.decoded(InputSettingsUpdate.self, from: arguments, key: "inputSettings")

        Task {
            do {
                _ = try await client.updateInputs(.set(update))
                result(nil)
            } catch {
                result(Self.flutterError(for: "updateInputs", error))
            }
        }
    }

    private func updatePublishing(_ arguments: [String: Any], result: @escaping FlutterResult) throws {
        let client = try self.client(arguments)
        let update = try self.decoded(PublishingSettingsUpdate.self, from: arguments, key: "publishing")

        Task {
            do {
                _ = try await client.updatePublishing(.set(update))
                result(nil)
            } catch {
                result(Self.flutterError(for: "updatePublishing", error))
            }
        }
    }
}

// MARK: - Call configuration

extension DailyFlutterPlugin {
    private func callConfigFor(_ arguments: [String: Any], result: @escaping FlutterResult) throws {
        let client = try self.client(arguments)

        guard
            let urlString = arguments["url"] as? String,
            let url = URL(string: urlString)
        else {
            throw ShimError.missingArgument("url")
        }

        let token = (arguments["token"] as? String).map(MeetingToken.init(stringValue:))

        self.run("callConfigFor", result: result) { [weak self] in
            let configuration = try await client.callConfigFor(url: url, token: token)
            return try self?.encoded(configuration)
        }
    }
}

// MARK: - Subscriptions

extension DailyFlutterPlugin {
    private func updateSubscriptions(_ arguments: [String: Any], result: @escaping FlutterResult) throws {
        let client = try self.client(arguments)

        let byID = try self.decodedIfPresent(
            SubscriptionSettingsUpdatesByID.self,
            from: arguments,
            key: "forParticipants"
        )
        let byProfile = try self.decodedIfPresent(
            SubscriptionSettingsUpdatesByProfile.self,
            from: arguments,
            key: "forParticipantsWithProfiles"
        )

        self.run("updateSubscriptions", result: result) {
            // An omitted side means "change nothing there", which an empty collection expresses.
            _ = try await client.updateSubscriptions(
                forParticipants: .set(byID ?? .init()),
                participantsWithProfiles: .set(byProfile ?? .init())
            )
            return nil
        }
    }

    private func updateSubscriptionProfiles(_ arguments: [String: Any], result: @escaping FlutterResult) throws {
        let client = try self.client(arguments)
        let byProfile = try self.decoded(
            SubscriptionProfileSettingsUpdatesByProfile.self,
            from: arguments,
            key: "forProfiles"
        )

        self.run("updateSubscriptionProfiles", result: result) {
            _ = try await client.updateSubscriptionProfiles(.set(byProfile))
            return nil
        }
    }
}

// MARK: - Remote participants

extension DailyFlutterPlugin {
    private func updateRemoteParticipants(_ arguments: [String: Any], result: @escaping FlutterResult) throws {
        let client = try self.client(arguments)
        let updates = try self.decoded(RemoteParticipantUpdatesByID.self, from: arguments, key: "updates")

        self.run("updateRemoteParticipants", result: result) {
            try await client.updateRemoteParticipants(updates)
            return nil
        }
    }

    private func ejectRemoteParticipants(_ arguments: [String: Any], result: @escaping FlutterResult) throws {
        let client = try self.client(arguments)
        let ids = try self.decoded([ParticipantID].self, from: arguments, key: "ids")

        self.run("ejectRemoteParticipants", result: result) {
            try await client.ejectRemoteParticipants(ids)
            return nil
        }
    }

    private func sendAppMessage(_ arguments: [String: Any], result: @escaping FlutterResult) throws {
        let client = try self.client(arguments)

        // Dart hands over the message already serialized, so it is passed through as bytes
        // rather than decoded and re-encoded.
        guard let data = (arguments["data"] as? String)?.data(using: .utf8) else {
            throw ShimError.missingArgument("data")
        }

        let recipient: AppMessageRecipient
        if let recipientID = arguments["recipient"] as? String {
            guard let participantID = ParticipantID(uuidString: recipientID) else {
                throw ShimError.missingArgument("recipient")
            }
            recipient = .participant(participantID)
        } else {
            recipient = .all
        }

        self.run("sendAppMessage", result: result) {
            try await client.sendAppMessage(json: data, to: recipient)
            return nil
        }
    }
}

// MARK: - Recording

extension DailyFlutterPlugin {
    private func startRecording(_ arguments: [String: Any], result: @escaping FlutterResult) throws {
        let client = try self.client(arguments)
        let settings = try self.decodedIfPresent(StreamingSettings.self, from: arguments, key: "streamingSettings")
        let streamID = try self.streamID(from: arguments)
        let forceNew = arguments["forceNew"] as? Bool

        self.run("startRecording", result: result) { [weak self] in
            let started = try await client.startRecording(
                streamingSettings: settings,
                streamID: streamID,
                forceNew: forceNew
            )
            return try self?.encodedStreamID(started)
        }
    }

    private func stopRecording(_ arguments: [String: Any], result: @escaping FlutterResult) throws {
        let client = try self.client(arguments)
        let streamID = try self.streamID(from: arguments)

        self.run("stopRecording", result: result) {
            try await client.stopRecording(streamID: streamID)
            return nil
        }
    }

    private func updateRecording(_ arguments: [String: Any], result: @escaping FlutterResult) throws {
        let client = try self.client(arguments)
        let settings = try self.decoded(StreamingSettingsUpdate.self, from: arguments, key: "streamingSettings")
        let streamID = try self.streamID(from: arguments)

        self.run("updateRecording", result: result) {
            try await client.updateRecording(streamingSettings: settings, streamID: streamID)
            return nil
        }
    }
}

// MARK: - Live streaming

extension DailyFlutterPlugin {
    private func startLiveStream(_ arguments: [String: Any], result: @escaping FlutterResult) throws {
        let client = try self.client(arguments)
        let endpoints = try self.decoded(LiveStreamEndpoints.self, from: arguments, key: "endpoints")
        let settings = try self.decodedIfPresent(StreamingSettings.self, from: arguments, key: "streamingSettings")
        let streamID = try self.streamID(from: arguments)
        let forceNew = arguments["forceNew"] as? Bool

        self.run("startLiveStream", result: result) { [weak self] in
            let started = try await client.startLiveStream(
                endpoints: endpoints,
                streamingSettings: settings,
                streamID: streamID,
                forceNew: forceNew
            )
            return try self?.encodedStreamID(started)
        }
    }

    private func stopLiveStream(_ arguments: [String: Any], result: @escaping FlutterResult) throws {
        let client = try self.client(arguments)
        let streamID = try self.streamID(from: arguments)

        self.run("stopLiveStream", result: result) {
            try await client.stopLiveStream(streamID: streamID)
            return nil
        }
    }

    private func updateLiveStream(_ arguments: [String: Any], result: @escaping FlutterResult) throws {
        let client = try self.client(arguments)
        let settings = try self.decoded(StreamingSettingsUpdate.self, from: arguments, key: "streamingSettings")
        let streamID = try self.streamID(from: arguments)

        self.run("updateLiveStream", result: result) {
            try await client.updateLiveStream(streamingSettings: settings, streamID: streamID)
            return nil
        }
    }

    private func addLiveStreamingEndpoints(_ arguments: [String: Any], result: @escaping FlutterResult) throws {
        let client = try self.client(arguments)
        let endpoints = try self.decoded(PreconfiguredEndpoints.self, from: arguments, key: "endpoints")
        let streamID = try self.streamID(from: arguments)

        self.run("addLiveStreamingEndpoints", result: result) {
            try await client.addLiveStreamingEndpoints(endpoints: endpoints, streamID: streamID)
            return nil
        }
    }

    private func removeLiveStreamingEndpoints(_ arguments: [String: Any], result: @escaping FlutterResult) throws {
        let client = try self.client(arguments)
        let endpoints = try self.decoded(PreconfiguredEndpoints.self, from: arguments, key: "endpoints")
        let streamID = try self.streamID(from: arguments)

        self.run("removeLiveStreamingEndpoints", result: result) {
            try await client.removeLiveStreamingEndpoints(endpoints: endpoints, streamID: streamID)
            return nil
        }
    }
}

// MARK: - Video textures

extension DailyFlutterPlugin {
    /// Dart identifies a track by the id it already knows from the participant model, so the
    /// track itself never crosses the channel.
    private func videoTrack(withID trackID: String) -> VideoTrack? {
        for client in self.clients.values {
            for participant in client.participants.all.values {
                guard let media = participant.media else { continue }

                for info in [media.camera, media.screenVideo] {
                    // Only ask for a track that is actually playable. ParticipantVideoInfo.track
                    // is a computed property: every read allocates a VideoTrack and installs KVO
                    // observers on the underlying RTC track, and doing that for one that is not
                    // ready traps in Swift's KVO bridge. trackID would avoid the guesswork but
                    // is @_spi(Testing), so the track's own public id is what is matched on.
                    guard info.state == .playable else { continue }

                    if let track = info.track, track.id == trackID {
                        return track
                    }
                }
            }
        }
        return nil
    }

    private func createVideoTexture(_ arguments: [String: Any], result: @escaping FlutterResult) throws {
        guard let trackID = arguments["trackId"] as? String else {
            throw ShimError.missingArgument("trackId")
        }
        guard let track = self.videoTrack(withID: trackID) else {
            throw ShimError.noTrack
        }

        let texture = DailyFlutterVideoTexture(
            registry: self.registry,
            track: track
        ) { [weak self] width, height, rotationDegrees in
            // A platform event: not tied to a client, and distinguished by 'type' rather than
            // 'action', which is what PlatformEvent.fromJson dispatches on.
            self?.send([
                "type": "videoTrackUpdated",
                "trackId": trackID,
                "width": width,
                "height": height,
                "rotation": rotationDegrees,
            ])
        }

        self.textures[texture.textureId] = texture
        result(Int(texture.textureId))
    }

    private func disposeVideoTexture(_ arguments: [String: Any], result: @escaping FlutterResult) throws {
        guard let textureId = arguments["textureId"] as? Int else {
            throw ShimError.missingArgument("textureId")
        }

        self.textures.removeValue(forKey: Int64(textureId))?.dispose()
        result(nil)
    }
}

// MARK: - Event channel

extension DailyFlutterPlugin: FlutterStreamHandler {
    nonisolated public func onListen(
        withArguments arguments: Any?,
        eventSink events: @escaping FlutterEventSink
    ) -> FlutterError? {
        MainActor.assumeIsolated { self.eventSink = events }
        return nil
    }

    nonisolated public func onCancel(withArguments arguments: Any?) -> FlutterError? {
        MainActor.assumeIsolated { self.eventSink = nil }
        return nil
    }

    /// Sends one already-JSON-shaped payload.
    ///
    /// `CallClientDelegate` is not main-actor isolated, so callbacks can arrive anywhere, while
    /// both the sink and this object's state are main-actor. Always hop rather than branch on
    /// `Thread.isMainThread`: the branch would be reading main-actor state off the main actor to
    /// decide, which is the bug it looks like it is avoiding.
    nonisolated private func send(_ payload: [String: Any]) {
        DispatchQueue.main.async { [weak self] in
            MainActor.assumeIsolated {
                guard
                    let self,
                    let sink = self.eventSink,
                    let data = try? JSONSerialization.data(withJSONObject: payload),
                    let json = String(data: data, encoding: .utf8)
                else {
                    return
                }
                sink(json)
            }
        }
    }

    /// Sends a client event in daily-core's own shape: `action` plus the payload's own keys,
    /// with `clientId` beside them so Dart can route it.
    nonisolated private func send(
        action: String,
        from callClient: CallClient,
        body: @escaping @MainActor () -> [String: Any]
    ) {
        DispatchQueue.main.async { [weak self] in
            MainActor.assumeIsolated {
                guard
                    let self,
                    let clientID = self.clientIDs[ObjectIdentifier(callClient)]
                else {
                    return
                }

                var payload = body()
                payload["action"] = action
                payload["clientId"] = clientID

                self.send(payload)
            }
        }
    }

    /// Encodes a model to the JSON object daily-core would have nested under `key`.
    @MainActor
    private func object<T: Encodable>(_ value: T) -> Any? {
        guard let data = try? self.encoder.encode(value) else { return nil }
        return try? JSONSerialization.jsonObject(with: data)
    }
}

// MARK: - Delegate callbacks

// `CallClientDelegate` provides default implementations for everything, so only the callbacks
// Dart has an Event for are adopted here. Each is the same shape: name the action daily-core
// uses, and nest the encoded model under the key daily-core nests it under. A few -- call state,
// participant counts, network stats -- are read by Dart off the event object itself, so they are
// spread across the top level rather than nested.
//
// `make check-event-contract` compares this list against Dart's EventAction enum. daily-ios
// offers more callbacks than Dart models (transcription, audio levels, broadcast); those are
// deliberately absent rather than missing.
extension DailyFlutterPlugin: CallClientDelegate {
    nonisolated public func callClient(
        _ callClient: CallClient,
        callStateUpdated state: CallState
    ) {
        self.send(action: "call-state-updated", from: callClient) { [weak self] in
            // CallStateData is a union keyed on "state", and its `joined` case requires the
            // configuration, so both sit at the top level rather than under a key.
            var payload: [String: Any] = ["state": state.rawValue]
            if state == .joined, let configuration = callClient.callConfiguration {
                payload["callConfiguration"] = self?.object(configuration) as Any
            }
            return payload
        }
    }

    nonisolated public func callClient(
        _ callClient: CallClient,
        participantLeft participant: Participant,
        withReason reason: ParticipantLeftReason
    ) {
        self.send(action: "participant-left", from: callClient) { [weak self] in
            ["participant": self?.object(participant) as Any]
        }
    }

    nonisolated public func callClient(
        _ callClient: CallClient,
        publishingUpdated publishing: PublishingSettings
    ) {
        self.send(action: "publishing-updated", from: callClient) { [weak self] in
            ["publishing": self?.object(publishing) as Any]
        }
    }

    nonisolated public func callClient(
        _ callClient: CallClient,
        error: CallClientError
    ) {
        let message: String
        switch error {
        case .core(let underlying): message = String(describing: underlying)
        case .unknown(let text): message = text ?? "Unknown error"
        }
        self.send(action: "error", from: callClient) {
            ["message": message]
        }
    }

    nonisolated public func callClient(
        _ callClient: CallClient,
        appMessageAsJson jsonData: Data,
        from participantID: ParticipantID
    ) {
        self.send(action: "app-message", from: callClient) {
            // Dart re-encodes msgData, so it crosses as parsed JSON rather than as a string
            // containing JSON -- otherwise the application receives a quoted string. Fragments
            // are allowed because a message can be any JSON value, a bare string included.
            [
                "msgData": (try? JSONSerialization.jsonObject(with: jsonData, options: .fragmentsAllowed)) as Any,
                "from": participantID.uuidString,
            ]
        }
    }

    nonisolated public func callClient(
        _ callClient: CallClient,
        appMessageFromRestApiAsJson jsonData: Data
    ) {
        // daily-core sends these as an ordinary app-message from "api", which is how Dart has
        // always received them; daily-ios splits them into a callback of their own.
        self.send(action: "app-message", from: callClient) {
            [
                "msgData": (try? JSONSerialization.jsonObject(with: jsonData, options: .fragmentsAllowed)) as Any,
                "from": "api",
            ]
        }
    }

    nonisolated public func callClient(
        _ callClient: CallClient,
        participantCountsUpdated participantCounts: ParticipantCounts
    ) {
        self.send(action: "participant-counts-updated", from: callClient) { [weak self] in
            self?.object(participantCounts) as? [String: Any] ?? [:]
        }
    }

    nonisolated public func callClient(
        _ callClient: CallClient,
        networkStatsUpdated networkStats: NetworkStats
    ) {
        self.send(action: "network-stats-updated", from: callClient) { [weak self] in
            self?.object(networkStats) as? [String: Any] ?? [:]
        }
    }

    nonisolated public func callClient(
        _ callClient: CallClient,
        subscriptionsUpdated subscriptions: SubscriptionSettingsByID
    ) {
        self.send(action: "subscriptions-updated", from: callClient) { [weak self] in
            var byID: [String: Any] = [:]
            for (participantID, settings) in subscriptions {
                byID[participantID.uuidString] = self?.object(settings) as Any
            }
            return ["subscriptions": byID]
        }
    }

    nonisolated public func callClient(
        _ callClient: CallClient,
        subscriptionProfilesUpdated subscriptionProfiles: SubscriptionProfileSettingsByProfile
    ) {
        self.send(action: "subscription-profiles-updated", from: callClient) { [weak self] in
            var byProfile: [String: Any] = [:]
            for (profile, settings) in subscriptionProfiles {
                byProfile[profile.stringValue] = self?.object(settings) as Any
            }
            return ["profiles": byProfile]
        }
    }

    nonisolated public func callClient(
        _ callClient: CallClient,
        recordingStartedWithStatus status: RecordingStatus
    ) {
        self.send(action: "recording-started", from: callClient) { [weak self] in
            ["status": self?.object(status) as Any]
        }
    }

    nonisolated public func callClient(
        _ callClient: CallClient,
        recordingStoppedForStreamWithID streamID: StreamID
    ) {
        self.send(action: "recording-stopped", from: callClient) {
            ["streamId": streamID.uuidString]
        }
    }

    nonisolated public func callClient(
        _ callClient: CallClient,
        recordingError error: String,
        forStreamWithID streamID: StreamID
    ) {
        self.send(action: "recording-error", from: callClient) {
            ["streamId": streamID.uuidString, "message": error]
        }
    }

    nonisolated public func callClient(
        _ callClient: CallClient,
        liveStreamStartedWithStatus status: LiveStreamStatus
    ) {
        self.send(action: "live-stream-started", from: callClient) { [weak self] in
            ["status": self?.object(status) as Any]
        }
    }

    nonisolated public func callClient(
        _ callClient: CallClient,
        liveStreamStoppedForStreamWithID streamID: StreamID
    ) {
        self.send(action: "live-stream-stopped", from: callClient) {
            ["streamId": streamID.uuidString]
        }
    }

    nonisolated public func callClient(
        _ callClient: CallClient,
        liveStreamError error: String,
        forStreamWithID streamID: StreamID
    ) {
        self.send(action: "live-stream-error", from: callClient) {
            ["streamId": streamID.uuidString, "message": error]
        }
    }

    nonisolated public func callClient(
        _ callClient: CallClient,
        liveStreamWarning warning: String,
        forStreamWithID streamID: StreamID
    ) {
        self.send(action: "live-stream-warning", from: callClient) {
            ["streamId": streamID.uuidString, "message": warning]
        }
    }

    nonisolated public func callClient(
        _ callClient: CallClient,
        participantJoined participant: Participant
    ) {
        self.send(action: "participant-joined", from: callClient) { [weak self] in
            ["participant": self?.object(participant) as Any]
        }
    }

    nonisolated public func callClient(
        _ callClient: CallClient,
        participantUpdated participant: Participant
    ) {
        self.send(action: "participant-updated", from: callClient) { [weak self] in
            ["participant": self?.object(participant) as Any]
        }
    }

    nonisolated public func callClient(
        _ callClient: CallClient,
        activeSpeakerChanged activeSpeaker: Participant?
    ) {
        self.send(action: "active-speaker-changed", from: callClient) { [weak self] in
            ["participant": activeSpeaker.flatMap { self?.object($0) } as Any]
        }
    }

    nonisolated public func callClient(
        _ callClient: CallClient,
        inputsUpdated inputs: InputSettings
    ) {
        self.send(action: "inputs-updated", from: callClient) { [weak self] in
            ["inputs": self?.object(inputs) as Any]
        }
    }

    nonisolated public func callClient(
        _ callClient: CallClient,
        availableDevicesUpdated availableDevices: Devices
    ) {
        // A client event like any other. The audio route is process-wide, but daily-ios already
        // fans a route change out to every CallClient (dailyContextAvailableDevicesDidChange),
        // each of which reports it here. As a platform event, every client's report would reach
        // every Dart CallClient: N copies per change.
        //
        // Event.fromJson hands the whole object to Devices.fromJson, so the device lists sit
        // beside 'action' rather than nested under a key.
        self.send(action: "available-devices-updated", from: callClient) { [weak self] in
            self?.object(availableDevices) as? [String: Any] ?? [:]
        }
    }
}
