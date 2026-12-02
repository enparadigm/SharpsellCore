import 'dart:async';

import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sharpsell/smartsell/app/common_tasks/device_type.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_widgets/video_player/s3_video_player/s3_chewie_player_controls.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/standard_components/standard_mobile_app_bar.dart';
import 'package:universal_html/html.dart' as html;
import 'package:universal_platform/universal_platform.dart';
import 'package:video_player/video_player.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

class S3VideoPlayer extends StatefulWidget {
  final String url;
  final String heading;
  final bool verticalOrientation;
  final Function? onVideoEnd;
  final bool isAutoplayEnabled;
  final bool isFromRolePlay;
  final bool shouldShowAppBar;
  final bool disableVideoSeeking;
  final bool shouldChangeOrientation;
  final bool isFromFullscreenPopup;
  final bool showCloseButton;
  final bool shouldAllowVideoRotation;

  /// Extra bottom inset on mobile when share UI is shown (e.g. [FullScreenPopup.isShareable]).
  final bool extraBottomSpacingForMobileShare;
  final bool showMuteButton;
  final bool showFullscreenButton;

  const S3VideoPlayer({
    required this.url,
    this.onVideoEnd,
    this.heading = "",
    this.verticalOrientation = false,
    this.disableVideoSeeking = false,
    this.isAutoplayEnabled = true,
    this.isFromRolePlay = false,
    this.shouldShowAppBar = false,
    this.shouldChangeOrientation = true,
    this.isFromFullscreenPopup = false,
    this.showCloseButton = false,
    this.shouldAllowVideoRotation = false,
    this.extraBottomSpacingForMobileShare = false,
    this.showMuteButton = true,
    this.showFullscreenButton = true,
    Key? key,
  }) : super(key: key);

  @override
  S3VideoPlayerState createState() => S3VideoPlayerState();
}

class S3VideoPlayerState extends State<S3VideoPlayer> {
  late VideoPlayerController _videoPlayerController;
  ChewieController? _chewieController;
  OverlayEntry? _fullscreenOverlay;
  bool _isFullscreen = false;
  bool _didFireOnEnd = false;
  final ValueNotifier<int> _showControlsTick = ValueNotifier<int>(0);
  StreamSubscription<html.KeyboardEvent>? _webKeySubscription;

  @override
  void initState() {
    super.initState();
    Log.i(
      'Sharpsell - S3VideoPlayer disableVideoSeeking: ${widget.disableVideoSeeking}, url: ${widget.url}',
    );
    if (DeviceType().isPhone && widget.shouldAllowVideoRotation) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.leanBack);
    } else if (DeviceType().isPhone && widget.shouldChangeOrientation) {
      SystemChrome.setPreferredOrientations([
        if (widget.verticalOrientation)
          DeviceOrientation.portraitUp
        else
          DeviceOrientation.landscapeLeft,
      ]);
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.leanBack);
    }

    _videoPlayerController = VideoPlayerController.networkUrl(Uri.parse(widget.url));
    _videoPlayerController.addListener(_onPlayerValue);
    _chewieController = ChewieController(
      videoPlayerController: _videoPlayerController,
      autoInitialize: true,
      autoPlay: false,
      looping: false,
      allowFullScreen: false,
      allowMuting: true,
      showOptions: false,
      allowPlaybackSpeedChanging: false,
      showControls: true,
      draggableProgressBar: !widget.disableVideoSeeking,
      customControls: S3ChewiePlayerControls(
        disableVideoSeeking: widget.disableVideoSeeking,
        showCloseButton:
            (DeviceType().isPhone && !widget.isFromFullscreenPopup) || widget.showCloseButton,
        extraBottomSpacingForMobileShare: widget.extraBottomSpacingForMobileShare,
        showMuteButton: widget.showMuteButton,
        showFullscreenButton: widget.showFullscreenButton,
        showControlsTick: _showControlsTick,
        isOverlayFullscreen: () => _isFullscreen,
        onToggleOverlayFullscreen: _toggleOverlayFullscreen,
      ),
    );

    if (UniversalPlatform.isWeb) {
      _webKeySubscription = html.window.onKeyDown.listen(_handleWebKey);
    }
    // Keep the screen awake while the player is mounted (Flick did this by default).
    WakelockPlus.enable();
  }

  void _onPlayerValue() {
    final value = _videoPlayerController.value;
    if (!value.isInitialized || value.duration <= Duration.zero) return;
    final ended = value.position >= value.duration;
    if (ended && !_didFireOnEnd) {
      _didFireOnEnd = true;
      widget.onVideoEnd?.call();
    } else if (!ended) {
      _didFireOnEnd = false;
    }
  }

  void _bumpControls() {
    _showControlsTick.value++;
  }

  Future<void> _handleWebKey(html.KeyboardEvent event) async {
    if (!_videoPlayerController.value.isInitialized) return;
    final chewie = _chewieController;
    if (chewie == null) return;

    if (event.keyCode == 70) {
      // disable full screen toggle
      event.preventDefault();
    } else if (event.keyCode == 77) {
      event.preventDefault();
      final volume = _videoPlayerController.value.volume;
      await chewie.setVolume(volume == 0 ? 1 : 0);
      _bumpControls();
    } else if (!widget.disableVideoSeeking && event.keyCode == 39) {
      event.preventDefault();
      await _seekBy(const Duration(seconds: 10));
      _bumpControls();
    } else if (!widget.disableVideoSeeking && event.keyCode == 37) {
      event.preventDefault();
      await _seekBy(const Duration(seconds: -10));
      _bumpControls();
    } else if (event.keyCode == 32) {
      event.preventDefault();
      await _togglePlay(chewie);
      _bumpControls();
    } else if (event.keyCode == 38) {
      event.preventDefault();
      final next = (_videoPlayerController.value.volume + 0.05).clamp(0.0, 1.0);
      await chewie.setVolume(next);
      _bumpControls();
    } else if (event.keyCode == 40) {
      event.preventDefault();
      final next = (_videoPlayerController.value.volume - 0.05).clamp(0.0, 1.0);
      await chewie.setVolume(next);
      _bumpControls();
    }
  }

  Future<void> _seekBy(Duration offset) async {
    final current = _videoPlayerController.value.position;
    var next = current + offset;
    if (next < Duration.zero) next = Duration.zero;
    final duration = _videoPlayerController.value.duration;
    if (duration > Duration.zero && next > duration) next = duration;
    await _chewieController?.seekTo(next);
  }

  Future<void> _togglePlay(ChewieController chewie) async {
    final value = _videoPlayerController.value;
    final ended = value.isInitialized &&
        value.duration > Duration.zero &&
        value.position >= value.duration - const Duration(milliseconds: 400);
    if (ended) {
      await _videoPlayerController.seekTo(Duration.zero);
      await chewie.play();
    } else {
      chewie.togglePause();
    }
  }

  void _toggleOverlayFullscreen() {
    if (_isFullscreen) {
      _removeFullscreenOverlay();
    } else {
      _insertFullscreenOverlay();
    }
  }

  void _insertFullscreenOverlay() {
    setState(() {
      _isFullscreen = true;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _fullscreenOverlay != null) return;
      final chewie = _chewieController;
      if (chewie == null) return;
      _fullscreenOverlay = OverlayEntry(
        builder: (overlayContext) {
          return Material(
            color: Colors.black,
            child: Chewie(controller: chewie),
          );
        },
      );
      Overlay.of(context, rootOverlay: true).insert(_fullscreenOverlay!);
    });
  }

  void _removeFullscreenOverlay() {
    _fullscreenOverlay?.remove();
    _fullscreenOverlay = null;
    if (mounted) {
      setState(() {
        _isFullscreen = false;
      });
    } else {
      _isFullscreen = false;
    }
  }

  @override
  void dispose() {
    WakelockPlus.disable();
    _webKeySubscription?.cancel();
    _fullscreenOverlay?.remove();
    _fullscreenOverlay = null;
    _videoPlayerController.removeListener(_onPlayerValue);
    _chewieController?.dispose();
    _videoPlayerController.dispose();
    _showControlsTick.dispose();
    // shouldAllowVideoRotation locks the phone without shouldChangeOrientation.
    // Restore portrait in that case too, or the next screen stays rotatable.
    if (widget.shouldChangeOrientation ||
        (DeviceType().isPhone && widget.shouldAllowVideoRotation)) {
      SystemChrome.setPreferredOrientations([
        if (DeviceType().isPhone) DeviceOrientation.portraitUp,
      ]);
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: SystemUiOverlay.values);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final chewie = _chewieController;
    return PopScope(
      canPop: !_isFullscreen,
      onPopInvokedWithResult: (didPop, _) async {
        if (_isFullscreen) {
          _removeFullscreenOverlay();
        }
      },
      child: Scaffold(
        appBar: (widget.shouldShowAppBar)
            ? StandardMobileAppBar(title: widget.heading.isNotEmpty ? widget.heading : '')
            : null,
        backgroundColor: context.isBrowser ? null : context.theme.fullBlack,
        body: Column(
          children: [
            Flexible(
              child: chewie == null || _isFullscreen
                  ? const SizedBox.expand()
                  : Chewie(controller: chewie),
            ),
          ],
        ),
      ),
    );
  }
}
