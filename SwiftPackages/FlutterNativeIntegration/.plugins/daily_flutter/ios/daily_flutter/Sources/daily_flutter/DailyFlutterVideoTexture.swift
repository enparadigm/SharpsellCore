// © 2026 Daily, Co. All Rights Reserved
//
// Renders a Daily `VideoTrack` into a Flutter texture, using only daily-ios's public API:
// daily-ios hands over each decoded frame as a `CVPixelBuffer`, and Flutter reads the latest
// one back on its raster thread.

import CoreVideo
import Daily
import Flutter

/// Bridges a Daily video track to a Flutter texture.
///
/// Frames arrive from daily-ios on a WebRTC decoder thread and are read back by Flutter on
/// its raster thread, so the handoff is guarded. Only the most recent frame is kept: if the
/// rasteriser is behind, dropping intermediate frames is what we want rather than queueing
/// them and adding latency.
public final class DailyFlutterVideoTexture: NSObject {
    /// Reports the track's dimensions and rotation to Dart so the widget can size and orient
    /// itself. Called only when one of them actually changes.
    public typealias OnFormatChanged = (_ width: Int, _ height: Int, _ rotationDegrees: Int) -> Void

    /// -1 until registered. Zero is a perfectly good Flutter texture id -- it is the first
    /// one handed out -- so it cannot double as "not registered yet".
    public private(set) var textureId: Int64 = -1

    private let registry: FlutterTextureRegistry
    private let onFormatChanged: OnFormatChanged
    /// The track this texture consumes frames from, kept to remove the consumer in `dispose()`.
    private var track: VideoTrack?

    private let lock = NSLock()
    private var latestPixelBuffer: CVPixelBuffer?
    private var lastFormat: (width: Int, height: Int, rotation: Int)?

    public init(
        registry: FlutterTextureRegistry,
        track: VideoTrack,
        onFormatChanged: @escaping OnFormatChanged
    ) {
        self.registry = registry
        self.track = track
        self.onFormatChanged = onFormatChanged

        super.init()

        self.textureId = registry.register(self)
        track.add(frameConsumer: self)
    }

    /// Detaches from the track and releases the texture.
    ///
    /// Safe to call more than once; `dispose` is how Flutter plugins are usually torn down and
    /// a double call should not unregister a texture id that has since been reused.
    public func dispose() {
        self.track?.remove(frameConsumer: self)
        self.track = nil

        self.lock.lock()
        let hadTexture = self.textureId != 0
        let textureId = self.textureId
        self.textureId = 0
        self.latestPixelBuffer = nil
        self.lock.unlock()

        if hadTexture {
            self.registry.unregisterTexture(textureId)
        }
    }

    deinit {
        // Only a safety net. Callers are expected to call dispose(), because unregistering the
        // texture has to happen before the registry itself goes away.
        self.track?.remove(frameConsumer: self)
    }
}

// MARK: - Receiving frames from daily-ios

extension DailyFlutterVideoTexture: VideoFrameConsumer {
    public func consume(_ frame: VideoFrame) {
        // The buffer is only guaranteed valid for the duration of this call, and on the
        // hardware-decode path it belongs to the decoder and will be recycled. Holding the
        // CVPixelBuffer here retains it, which is what makes it safe to hand to Flutter later.
        self.lock.lock()
        self.latestPixelBuffer = frame.pixelBuffer
        let textureId = self.textureId
        let format = (width: frame.width, height: frame.height, rotation: frame.rotation.degrees)
        let changed = self.lastFormat.map { $0 != format } ?? true
        if changed {
            self.lastFormat = format
        }
        self.lock.unlock()

        guard textureId >= 0 else { return }

        self.registry.textureFrameAvailable(textureId)

        if changed {
            self.onFormatChanged(format.width, format.height, format.rotation)
        }
    }
}

// MARK: - Handing frames to Flutter

extension DailyFlutterVideoTexture: FlutterTexture {
    public func copyPixelBuffer() -> Unmanaged<CVPixelBuffer>? {
        self.lock.lock()
        defer { self.lock.unlock() }

        guard let pixelBuffer = self.latestPixelBuffer else { return nil }

        // Flutter takes ownership of a +1 reference and releases it once composited.
        return Unmanaged.passRetained(pixelBuffer)
    }
}

extension VideoFrameRotation {
    /// Clockwise rotation in degrees, for handing across the method channel to Dart.
    internal var degrees: Int {
        switch self {
        case ._0:
            return 0
        case ._90:
            return 90
        case ._180:
            return 180
        case ._270:
            return 270
        @unknown default:
            // VideoFrameRotation is libwebrtc's enum re-exported, so it can gain cases without
            // this file changing. Without this the switch is a warning today and an error under
            // the Swift 6 language mode. Unrotated is the safe answer: the frame is displayed as
            // captured rather than turned the wrong way.
            return 0
        }
    }
}
