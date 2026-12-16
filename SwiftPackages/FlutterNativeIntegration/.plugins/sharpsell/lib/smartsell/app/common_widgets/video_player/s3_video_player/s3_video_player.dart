import 'dart:async';

import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/device_type.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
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
  final bool extraBottomSpacingForMobileShare;
  final bool showMuteButton;
  final bool showFullscreenButton;

  const S3VideoPlayer({
    required this.url,
    this.onVideoEnd,
    this.heading = '',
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
  late final VideoPlayerController _player;
  ChewieController? _chewie;
  OverlayEntry? _fullscreenOverlay;
  bool _isFullscreen = false;
  bool _didFireOnEnd = false;
  StreamSubscription<html.KeyboardEvent>? _webKeys;

  bool get _showClose =>
      widget.showCloseButton ||
      (DeviceType().isPhone && !widget.isFromFullscreenPopup) ||
      _isFullscreen;
  bool get _showFs => widget.showFullscreenButton && !UniversalPlatform.isWeb;

  @override
  void initState() {
    super.initState();
    Log.i(
      'Sharpsell - S3VideoPlayer disableVideoSeeking: ${widget.disableVideoSeeking}, url: ${widget.url}',
    );
    _applyPhoneOrientation(entering: true);
    _player = VideoPlayerController.networkUrl(Uri.parse(widget.url))..addListener(_onPlayerValue);
    unawaited(_open());
    if (UniversalPlatform.isWeb) {
      _webKeys = html.window.onKeyDown.listen(_onWebKey);
    }
    WakelockPlus.enable();
  }

  Future<void> _open() async {
    try {
      await _player.initialize();
    } catch (error, stackTrace) {
      Log.e('Sharpsell - S3VideoPlayer failed to initialize ${widget.url}', error, stackTrace);
    }
    if (!mounted || !_player.value.isInitialized) return;
    final ratio = _player.value.aspectRatio;
    setState(() {
      _chewie = ChewieController(
        videoPlayerController: _player,
        autoInitialize: false,
        autoPlay: widget.isAutoplayEnabled,
        looping: false,
        allowFullScreen: false,
        allowMuting: widget.showMuteButton,
        showOptions: false,
        allowPlaybackSpeedChanging: false,
        allowDoubleTapSeek: !widget.disableVideoSeeking,
        aspectRatio: ratio > 0 ? ratio : 16 / 9,
        draggableProgressBar: !widget.disableVideoSeeking,
        additionalControls: (_showClose || _showFs) ? _chrome : null,
        // Adaptive iOS/web controls do not double-tap seek (Cupertino / desktop).
        customControls: const MaterialControls(),
      );
    });
  }

  List<Widget> _chrome(BuildContext context) => [
    if (_showClose)
      IconButton(
        onPressed: () => RouterCommands.pop(context),
        icon: const Icon(Icons.close_rounded, color: Colors.white),
      ),
    if (_showFs)
      IconButton(
        onPressed: _toggleFullscreen,
        icon: Icon(_isFullscreen ? Icons.fullscreen_exit : Icons.fullscreen, color: Colors.white),
      ),
  ];

  void _onPlayerValue() {
    final value = _player.value;
    if (!value.isInitialized || value.duration <= Duration.zero) return;
    final ended = value.position >= value.duration;
    if (ended && !_didFireOnEnd) {
      _didFireOnEnd = true;
      widget.onVideoEnd?.call();
    } else if (!ended) {
      _didFireOnEnd = false;
    }
  }

  bool _isEnded(VideoPlayerValue value) =>
      value.isInitialized &&
      value.duration > Duration.zero &&
      value.position >= value.duration - const Duration(milliseconds: 400);

  Future<void> _onWebKey(html.KeyboardEvent event) async {
    if (!_player.value.isInitialized) return;
    final chewie = _chewie;
    if (chewie == null) return;
    switch (event.keyCode) {
      case 70:
        event.preventDefault();
      case 77:
        event.preventDefault();
        await chewie.setVolume(_player.value.volume == 0 ? 1 : 0);
      case 39:
        if (widget.disableVideoSeeking) return;
        event.preventDefault();
        await _seekBy(const Duration(seconds: 10));
      case 37:
        if (widget.disableVideoSeeking) return;
        event.preventDefault();
        await _seekBy(const Duration(seconds: -10));
      case 32:
        event.preventDefault();
        await _togglePlay(chewie);
      case 38:
        event.preventDefault();
        await chewie.setVolume((_player.value.volume + 0.05).clamp(0.0, 1.0));
      case 40:
        event.preventDefault();
        await chewie.setVolume((_player.value.volume - 0.05).clamp(0.0, 1.0));
    }
  }

  Future<void> _seekBy(Duration offset) async {
    var next = _player.value.position + offset;
    if (next < Duration.zero) next = Duration.zero;
    final duration = _player.value.duration;
    if (duration > Duration.zero && next > duration) next = duration;
    await _chewie?.seekTo(next);
  }

  Future<void> _togglePlay(ChewieController chewie) async {
    if (_isEnded(_player.value)) {
      await _player.seekTo(Duration.zero);
      await chewie.play();
    } else {
      chewie.togglePause();
    }
  }

  void _toggleFullscreen() {
    if (_isFullscreen) {
      _fullscreenOverlay?.remove();
      _fullscreenOverlay = null;
      if (mounted) {
        setState(() => _isFullscreen = false);
      } else {
        _isFullscreen = false;
      }
      return;
    }
    setState(() => _isFullscreen = true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _fullscreenOverlay != null || _chewie == null) return;
      _fullscreenOverlay = OverlayEntry(
        builder: (_) => Material(color: Colors.black, child: Chewie(controller: _chewie!)),
      );
      Overlay.of(context, rootOverlay: true).insert(_fullscreenOverlay!);
    });
  }

  void _applyPhoneOrientation({required bool entering}) {
    if (!DeviceType().isPhone) return;
    if (entering) {
      if (widget.shouldAllowVideoRotation) {
        SystemChrome.setPreferredOrientations([
          DeviceOrientation.portraitUp,
          DeviceOrientation.landscapeLeft,
          DeviceOrientation.landscapeRight,
        ]);
        SystemChrome.setEnabledSystemUIMode(SystemUiMode.leanBack);
      } else if (widget.shouldChangeOrientation) {
        SystemChrome.setPreferredOrientations([
          if (widget.verticalOrientation)
            DeviceOrientation.portraitUp
          else
            DeviceOrientation.landscapeLeft,
        ]);
        SystemChrome.setEnabledSystemUIMode(SystemUiMode.leanBack);
      }
      return;
    }
    if (widget.shouldChangeOrientation || widget.shouldAllowVideoRotation) {
      SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: SystemUiOverlay.values);
    }
  }

  @override
  void dispose() {
    WakelockPlus.disable();
    _webKeys?.cancel();
    _fullscreenOverlay?.remove();
    _player.removeListener(_onPlayerValue);
    _chewie?.dispose();
    _player.dispose();
    _applyPhoneOrientation(entering: false);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final chewie = _chewie;
    final sharePad =
        widget.extraBottomSpacingForMobileShare && context.getBreakPoint == BreakPoint.mobile
        ? 40.0
        : 0.0;
    return PopScope(
      canPop: !_isFullscreen,
      onPopInvokedWithResult: (didPop, _) {
        if (_isFullscreen) _toggleFullscreen();
      },
      child: Scaffold(
        appBar: widget.shouldShowAppBar ? StandardMobileAppBar(title: widget.heading) : null,
        backgroundColor: context.theme.fullBlack,
        body: chewie == null || _isFullscreen
            ? const SizedBox.expand()
            : Padding(
                padding: EdgeInsets.only(bottom: sharePad),
                child: Chewie(controller: chewie),
              ),
      ),
    );
  }
}
