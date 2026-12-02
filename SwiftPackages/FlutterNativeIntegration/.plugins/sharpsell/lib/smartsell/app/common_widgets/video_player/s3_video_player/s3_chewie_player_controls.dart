import 'dart:async';

import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:universal_platform/universal_platform.dart';
import 'package:video_player/video_player.dart';

/// Chewie custom controls for the S3 player and Insights Details.
///
/// Replaces the former Flick-based `S3PlayerControls`: auto-hide, centre
/// play/replay toggle, double-tap ±10s, progress bar, time labels, optional
/// mute / fullscreen / close buttons and the seek-lock overlay.
class S3ChewiePlayerControls extends StatefulWidget {
  final bool showCloseButton;
  final bool disableVideoSeeking;
  final bool extraBottomSpacingForMobileShare;
  final bool showMuteButton;
  final bool showFullscreenButton;
  final ValueNotifier<int> showControlsTick;
  final bool Function() isOverlayFullscreen;
  final VoidCallback onToggleOverlayFullscreen;

  const S3ChewiePlayerControls({
    required this.showControlsTick,
    required this.isOverlayFullscreen,
    required this.onToggleOverlayFullscreen,
    this.showCloseButton = true,
    this.disableVideoSeeking = false,
    this.extraBottomSpacingForMobileShare = false,
    this.showMuteButton = true,
    this.showFullscreenButton = true,
    Key? key,
  }) : super(key: key);

  static const double fontSize = 12;
  static const int seekDuration = 10;

  @override
  State<S3ChewiePlayerControls> createState() => _S3ChewiePlayerControlsState();
}

class _S3ChewiePlayerControlsState extends State<S3ChewiePlayerControls> {
  Timer? _hideTimer;
  bool _hideStuff = false;
  VideoPlayerController? _player;
  bool _wasPlaying = false;

  @override
  void initState() {
    super.initState();
    widget.showControlsTick.addListener(_onForceShowControls);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final player = ChewieController.of(context).videoPlayerController;
    if (!identical(player, _player)) {
      _player?.removeListener(_onPlayerValue);
      _player = player..addListener(_onPlayerValue);
      _wasPlaying = player.value.isPlaying;
    }
  }

  @override
  void dispose() {
    widget.showControlsTick.removeListener(_onForceShowControls);
    _player?.removeListener(_onPlayerValue);
    _hideTimer?.cancel();
    super.dispose();
  }

  void _onForceShowControls() {
    _cancelAndRestartTimer();
  }

  /// Mirrors Flick's auto-hide: playback starting (autoplay, keyboard,
  /// external play) arms the hide timer; pausing / ending shows the controls.
  void _onPlayerValue() {
    final player = _player;
    if (player == null || !mounted) return;
    final isPlaying = player.value.isPlaying;
    if (isPlaying == _wasPlaying) return;
    _wasPlaying = isPlaying;
    if (isPlaying) {
      if (_hideTimer == null) _startHideTimer();
    } else {
      _hideTimer?.cancel();
      _hideTimer = null;
      if (_hideStuff) {
        setState(() {
          _hideStuff = false;
        });
      }
    }
  }

  void _cancelAndRestartTimer() {
    _hideTimer?.cancel();
    _hideTimer = null;
    if (!mounted) return;
    setState(() {
      _hideStuff = false;
    });
    _startHideTimer();
  }

  void _startHideTimer() {
    final chewie = ChewieController.of(context);
    if (!chewie.isPlaying) return;
    _hideTimer = Timer(const Duration(seconds: 3), () {
      _hideTimer = null;
      if (mounted) {
        setState(() {
          _hideStuff = true;
        });
      }
    });
  }

  double _bottomBarHeight(BuildContext context) {
    if (context.getBreakPoint == BreakPoint.mobile && widget.extraBottomSpacingForMobileShare) {
      return 88;
    }
    return 48;
  }

  bool _isEnded(VideoPlayerValue value) {
    if (!value.isInitialized || value.duration <= Duration.zero) return false;
    return value.position >= value.duration - const Duration(milliseconds: 400);
  }

  Future<void> _togglePlay(ChewieController chewie) async {
    final player = chewie.videoPlayerController;
    if (_isEnded(player.value)) {
      await player.seekTo(Duration.zero);
      await chewie.play();
    } else {
      chewie.togglePause();
    }
    _cancelAndRestartTimer();
  }

  Future<void> _seekBy(ChewieController chewie, int seconds) async {
    if (widget.disableVideoSeeking) return;
    final player = chewie.videoPlayerController;
    final current = player.value.position;
    var next = current + Duration(seconds: seconds);
    if (next < Duration.zero) next = Duration.zero;
    final duration = player.value.duration;
    if (duration > Duration.zero && next > duration) next = duration;
    await chewie.seekTo(next);
    _cancelAndRestartTimer();
  }

  Future<void> _toggleMute(ChewieController chewie) async {
    final volume = chewie.videoPlayerController.value.volume;
    await chewie.setVolume(volume == 0 ? 1 : 0);
    _cancelAndRestartTimer();
  }

  @override
  Widget build(BuildContext context) {
    final chewie = ChewieController.of(context);
    final player = chewie.videoPlayerController;

    return ValueListenableBuilder<VideoPlayerValue>(
      valueListenable: player,
      builder: (context, value, _) {
        if (!value.isInitialized) {
          return const Center(child: CircularProgressIndicator());
        }

        final bottomBarHeight = _bottomBarHeight(context);
        final ended = _isEnded(value);
        final buffering = value.isBuffering && !value.isPlaying;

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _cancelAndRestartTimer,
          child: Stack(
            children: <Widget>[
              if (buffering) const Center(child: CircularProgressIndicator()),
              if (!widget.disableVideoSeeking) ...[
                Positioned(
                  left: 0,
                  top: 0,
                  bottom: 100,
                  child: GestureDetector(
                    behavior: HitTestBehavior.deferToChild,
                    onDoubleTap: () => _seekBy(chewie, -S3ChewiePlayerControls.seekDuration),
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.4,
                    ),
                  ),
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  bottom: 100,
                  child: GestureDetector(
                    behavior: HitTestBehavior.deferToChild,
                    onDoubleTap: () => _seekBy(chewie, S3ChewiePlayerControls.seekDuration),
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.4,
                    ),
                  ),
                ),
              ],
              if (!widget.disableVideoSeeking)
                IgnorePointer(
                  ignoring: _hideStuff,
                  child: AnimatedOpacity(
                    opacity: _hideStuff ? 0 : 1,
                    duration: const Duration(milliseconds: 250),
                    child: Center(
                      child: _CenterPlayToggle(
                        isPlaying: value.isPlaying,
                        isEnded: ended,
                        onTap: () => _togglePlay(chewie),
                      ),
                    ),
                  ),
                ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: IgnorePointer(
                  ignoring: _hideStuff,
                  child: AnimatedOpacity(
                    opacity: _hideStuff ? 0 : 1,
                    duration: const Duration(milliseconds: 250),
                    child: Container(
                      height: bottomBarHeight,
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.8),
                      ),
                      child: context.getBreakPoint == BreakPoint.mobile &&
                              widget.extraBottomSpacingForMobileShare
                          ? Column(
                              children: <Widget>[
                                SizedBox(
                                  height: 48,
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: SmartsellSpacingConstants.spacing16,
                                    ),
                                    child: Center(
                                      child: _progressRow(context, chewie, value, ended),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 40),
                              ],
                            )
                          : Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: SmartsellSpacingConstants.spacing16,
                              ),
                              child: Center(
                                child: _progressRow(context, chewie, value, ended),
                              ),
                            ),
                    ),
                  ),
                ),
              ),
              if (widget.disableVideoSeeking)
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  bottom: bottomBarHeight,
                  child: IgnorePointer(
                    ignoring: _hideStuff,
                    child: AnimatedOpacity(
                      opacity: _hideStuff ? 0 : 1,
                      duration: const Duration(milliseconds: 250),
                      child: ColoredBox(
                        color: context.theme.transparent,
                        child: Center(
                          child: _CenterPlayToggle(
                            isPlaying: value.isPlaying,
                            isEnded: ended,
                            onTap: () => _togglePlay(chewie),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              if (widget.showCloseButton)
                Positioned(
                  right: 20,
                  top: 10,
                  child: IgnorePointer(
                    ignoring: _hideStuff,
                    child: AnimatedOpacity(
                      opacity: _hideStuff ? 0 : 1,
                      duration: const Duration(milliseconds: 250),
                      child: Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: context.theme.brandSecondaryLight,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: IconButton(
                          onPressed: () {
                            RouterCommands.pop(context);
                          },
                          icon: Icon(
                            Icons.close_rounded,
                            color: context.theme.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _progressRow(
    BuildContext context,
    ChewieController chewie,
    VideoPlayerValue value,
    bool ended,
  ) {
    return Container(
      height: 32,
      constraints: const BoxConstraints(minHeight: 32),
      child: Row(
        children: <Widget>[
          _SeekbarPlayToggle(
            isPlaying: value.isPlaying,
            isEnded: ended,
            onTap: () => _togglePlay(chewie),
          ),
          SizedBox(width: SmartsellSpacingConstants.spacing12),
          Expanded(
            child: Stack(
              children: [
                Center(
                  child: AbsorbPointer(
                    absorbing: widget.disableVideoSeeking,
                    child: MaterialVideoProgressBar(
                      chewie.videoPlayerController,
                      barHeight: 5,
                      handleHeight: 7,
                      height: 32,
                      draggableProgressBar: !widget.disableVideoSeeking,
                      colors: ChewieProgressColors(
                        playedColor: context.theme.brandPrimaryLight,
                        handleColor: context.theme.brandPrimaryDark,
                      ),
                    ),
                  ),
                ),
                if (widget.disableVideoSeeking)
                  ColoredBox(
                    color: context.theme.transparent,
                    child: const SizedBox.expand(),
                  ),
              ],
            ),
          ),
          SizedBox(width: SmartsellSpacingConstants().s),
          Text(
            _formatDuration(value.position),
            style: const TextStyle(
              fontSize: S3ChewiePlayerControls.fontSize,
              color: Colors.white,
            ),
          ),
          const Text(
            ' / ',
            style: TextStyle(
              fontSize: S3ChewiePlayerControls.fontSize,
              color: Colors.white,
            ),
          ),
          Text(
            _formatDuration(value.duration),
            style: const TextStyle(
              fontSize: S3ChewiePlayerControls.fontSize,
              color: Colors.white,
            ),
          ),
          if (widget.showMuteButton) ...[
            SizedBox(width: SmartsellSpacingConstants.spacing12),
            GestureDetector(
              onTap: () => _toggleMute(chewie),
              child: Icon(
                value.volume == 0 ? Icons.volume_off : Icons.volume_up,
                color: Colors.white,
                size: 20,
              ),
            ),
          ],
          if (widget.showFullscreenButton && !UniversalPlatform.isWeb) ...[
            SizedBox(width: SmartsellSpacingConstants.spacing12),
            GestureDetector(
              onTap: widget.onToggleOverlayFullscreen,
              child: Icon(
                widget.isOverlayFullscreen() ? Icons.fullscreen_exit : Icons.fullscreen,
                color: Colors.white,
                size: 20,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _CenterPlayToggle extends StatelessWidget {
  final bool isPlaying;
  final bool isEnded;
  final VoidCallback onTap;

  const _CenterPlayToggle({
    required this.isPlaying,
    required this.isEnded,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = context.theme.white;
    final Widget child = isEnded
        ? Icon(
            Icons.replay,
            color: color,
            shadows: [context.theme.largeShadow],
            size: 64,
          )
        : isPlaying
            ? Icon(
                Icons.pause_circle_outline,
                color: color,
                shadows: [context.theme.largeShadow],
                size: 64,
              )
            : Icon(
                Icons.play_circle_outline,
                color: color,
                shadows: [context.theme.largeShadow],
                size: 64,
              );

    return InkWell(
      borderRadius: BorderRadius.circular(50),
      onTap: onTap,
      child: SizedBox(
        height: 100,
        width: 100,
        child: child,
      ),
    );
  }
}

class _SeekbarPlayToggle extends StatelessWidget {
  final bool isPlaying;
  final bool isEnded;
  final VoidCallback onTap;

  const _SeekbarPlayToggle({
    required this.isPlaying,
    required this.isEnded,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = context.theme.black;
    final Widget child = isEnded
        ? Icon(Icons.replay, color: color, shadows: [context.theme.largeShadow])
        : isPlaying
            ? Icon(Icons.pause, color: color, shadows: [context.theme.largeShadow])
            : Icon(Icons.play_arrow, color: color, shadows: [context.theme.largeShadow]);

    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: onTap,
      child: Container(
        height: 24,
        width: 24,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: context.theme.white,
        ),
        child: child,
      ),
    );
  }
}

String _formatDuration(Duration duration) {
  String twoDigits(int n) => n.toString().padLeft(2, '0');
  final hours = duration.inHours;
  final minutes = duration.inMinutes.remainder(60);
  final seconds = duration.inSeconds.remainder(60);
  if (hours > 0) {
    return '$hours:${twoDigits(minutes)}:${twoDigits(seconds)}';
  }
  return '${twoDigits(minutes)}:${twoDigits(seconds)}';
}
