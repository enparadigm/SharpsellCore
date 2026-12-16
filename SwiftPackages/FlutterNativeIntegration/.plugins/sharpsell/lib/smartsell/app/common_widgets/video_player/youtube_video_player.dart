import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'package:sharpsell/router/app_router.dart';
import 'package:sharpsell/router/router_commands.dart';
import 'package:sharpsell/smartsell/app/common_tasks/device_type.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_tasks/native_channel.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/app/common_widgets/video_player/s3_video_player/s3_video_player.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/standard_components/standard_mobile_app_bar.dart';
import 'package:universal_html/html.dart' as html;
import 'package:universal_platform/universal_platform.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

/// YouTube top chrome (title + mute/CC/settings) — keep tappable when seek locked.
const _kTopChromeHeight = 56.0;

/// YouTube bottom progress bar — block scrub when seek locked.
const _kBottomBarHeight = 48.0;

/// One YouTube player, on [youtube_player_iframe], for web and mobile.
///
/// [embedded] is the Launchpad popup and the web dialog: the player fills the
/// box it is given, YouTube's own controls stay visible, and the host owns
/// close and orientation. The mobile dialog leaves [embedded] false and adds
/// the orientation lock, close button, and seek-lock bar.
class YoutubeVideoPlayer extends StatefulWidget {
  final String url;
  final String heading;
  final bool verticalOrientation;
  final bool isLive;
  final bool disableVideoSeeking;
  final VoidCallback? onVideoEnd;
  final bool isRoleplaySampleVideo;
  final bool isFromLearning;
  final VoidCallback? onVideoError;

  /// Launchpad and the web dialog. No orientation changes and no dialog pop.
  final bool embedded;

  /// Used by the embedded player. Ignored by the mobile dialog.
  final double? aspectRatio;

  const YoutubeVideoPlayer({
    required this.url,
    Key? key,
    this.onVideoError,
    this.isLive = false,
    this.isRoleplaySampleVideo = false,
    this.disableVideoSeeking = false,
    this.heading = "",
    this.verticalOrientation = false,
    this.onVideoEnd,
    this.isFromLearning = false,
    this.embedded = false,
    this.aspectRatio = 21 / 10,
  }) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _YoutubeVideoPlayerState();
  }
}

class _YoutubeVideoPlayerState extends State<YoutubeVideoPlayer> {
  YoutubePlayerController? _controller;
  StreamSubscription<YoutubePlayerValue>? _playerSub;
  StreamSubscription<html.KeyboardEvent>? _webKeys;
  bool _didHandleEnd = false;
  bool _isMuted = false;

  @override
  void initState() {
    super.initState();
    final String? videoId = YoutubePlayerController.convertUrlToId(widget.url);
    Log.i(
      'Sharpsell - YoutubeVideoPlayer embedded: ${widget.embedded}, disableVideoSeeking: ${widget.disableVideoSeeking}, url: ${widget.url}',
    );
    if (videoId == null) {
      if (!widget.embedded) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          RouterCommands.pop(context);
          widget.onVideoError?.call();
        });
      }
      return;
    }

    if (!widget.embedded) {
      SystemChrome.setPreferredOrientations([
        if (widget.verticalOrientation)
          DeviceOrientation.portraitUp
        else
          DeviceOrientation.landscapeLeft,
      ]);
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.leanBack);
    }

    final seekLocked = widget.disableVideoSeeking;
    _controller = YoutubePlayerController.fromVideoId(
      videoId: videoId,
      autoPlay: widget.embedded ? !widget.isRoleplaySampleVideo : true,
      params: YoutubePlayerParams(
        enableCaption: false,
        strictRelatedVideos: true,
        showVideoAnnotations: false,
        origin: 'https://www.youtube-nocookie.com',
        enableKeyboard: !seekLocked,
        // Embedded keeps YouTube's controls and blocks the scrubber with an
        // overlay. The mobile dialog hides those controls and draws its own bar.
        showControls: widget.embedded || !seekLocked,
        showFullscreenButton:
            widget.embedded ? !UniversalPlatform.isWeb && !seekLocked : !seekLocked,
      ),
    );
    _controller?.unMute();
    if (UniversalPlatform.isWeb) {
      _webKeys = html.window.onKeyDown.listen((event) {
        if (event.keyCode != 77) return;
        final controller = _controller;
        if (controller == null) return;
        event.preventDefault();
        unawaited(_toggleMute(controller));
      });
    }
    _playerSub = _controller?.listen((event) {
      if (event.playerState == PlayerState.ended && !_didHandleEnd) {
        _didHandleEnd = true;
        if (!widget.embedded) {
          _controller?.seekTo(seconds: 0);
        }
        _controller?.pauseVideo();
        if (widget.onVideoEnd != null) {
          Future.delayed(const Duration(milliseconds: 500), () {
            if (!mounted) return;
            _controller?.exitFullScreen();
            if (!widget.embedded) {
              _returnToPreviousOrientation();
              RouterCommands.pop(context);
            }
            widget.onVideoEnd?.call();
          });
        }
      } else if (event.playerState != PlayerState.ended) {
        _didHandleEnd = false;
      }
    });
  }

  @override
  void deactivate() {
    _controller?.pauseVideo();
    super.deactivate();
  }

  @override
  void dispose() {
    _webKeys?.cancel();
    _playerSub?.cancel();
    if (!widget.embedded) {
      _returnToPreviousOrientation();
    }
    _controller?.close();
    super.dispose();
  }

  Future<void> _returnToPreviousOrientation() async {
    await SystemChrome.setPreferredOrientations([
      if (DeviceType().isPhone) DeviceOrientation.portraitUp,
      if (widget.isFromLearning) ...[
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ],
    ]);
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: SystemUiOverlay.values,
    );
  }

  void _togglePlayPause(YoutubePlayerController controller) {
    if (controller.value.playerState == PlayerState.playing) {
      controller.pauseVideo();
    } else {
      controller.playVideo();
    }
  }

  Future<void> _toggleMute(YoutubePlayerController controller) async {
    if (_isMuted) {
      await controller.unMute();
    } else {
      await controller.mute();
    }
    if (mounted) {
      setState(() {
        _isMuted = !_isMuted;
      });
    }
  }

  List<DeviceOrientation> get _lockedOrientations {
    if (widget.verticalOrientation) {
      return const [DeviceOrientation.portraitUp];
    }
    return const [DeviceOrientation.landscapeLeft];
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    if (controller == null) {
      if (widget.embedded) {
        return Center(
          child: Text(
            'Not able to load sample video',
            style: context.theme.textTheme.heading4Dark,
          ),
        );
      }
      return Container();
    }
    if (widget.embedded) return _buildEmbedded(controller);
    return _buildDialog(controller);
  }

  Widget _buildEmbedded(YoutubePlayerController controller) {
    final player = _embeddedPlayer(controller);
    if (!widget.disableVideoSeeking) return player;

    return Stack(
      children: [
        player,
        // Center: tap play/pause; top/bottom left clear for YouTube chrome.
        Positioned(
          top: _kTopChromeHeight,
          left: 0,
          right: 0,
          bottom: _kBottomBarHeight,
          child: PointerInterceptor(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => _togglePlayPause(controller),
              child: const SizedBox.expand(),
            ),
          ),
        ),
        // Bottom: block progress bar scrub.
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: _kBottomBarHeight,
          child: PointerInterceptor(
            child: const SizedBox.expand(),
          ),
        ),
      ],
    );
  }

  Widget _embeddedPlayer(YoutubePlayerController controller) {
    final aspectRatio = widget.aspectRatio;
    return Center(
      child: aspectRatio != null
          ? SizedBox.expand(
              child: YoutubePlayer(
                controller: controller,
                aspectRatio: aspectRatio,
                enableFullScreenOnVerticalDrag: false,
              ),
            )
          : SizedBox.expand(child: YoutubePlayer(controller: controller)),
    );
  }

  Widget _buildDialog(YoutubePlayerController controller) {
    return YoutubeValueBuilder(
      controller: controller,
      buildWhen: (o, n) => o.fullScreenOption != n.fullScreenOption,
      builder: (context, value) {
        return PopScope(
          canPop: !value.fullScreenOption.enabled,
          onPopInvokedWithResult: (didPop, _) async {
            if (value.fullScreenOption.enabled) {
              controller.exitFullScreen();
              return;
            }
            await _returnToPreviousOrientation();
            if (!didPop && mounted) {
              RouterCommands.pop(context);
            }
          },
          child: YoutubePlayerScaffold(
            controller: controller,
            autoFullScreen: false,
            enableFullScreenOnVerticalDrag: false,
            defaultOrientations: _lockedOrientations,
            lockedOrientations: _lockedOrientations,
            fullscreenOrientations: widget.verticalOrientation
                ? const [DeviceOrientation.portraitUp]
                : const [
                    DeviceOrientation.landscapeLeft,
                    DeviceOrientation.landscapeRight,
                  ],
            builder: (context, player) {
              return Scaffold(
                backgroundColor: context.theme.fullBlack,
                appBar:
                    widget.heading.isNotEmpty ? StandardMobileAppBar(title: widget.heading) : null,
                body: LayoutBuilder(
                  builder: (context, constraint) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: SizedBox(
                            height: widget.verticalOrientation
                                ? MediaQuery.of(context).size.height * 0.78
                                : null,
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                player,
                                if (widget.disableVideoSeeking)
                                  Positioned(
                                    top: 56,
                                    left: 0,
                                    right: 0,
                                    bottom: 48,
                                    child: PointerInterceptor(
                                      child: GestureDetector(
                                        behavior: HitTestBehavior.opaque,
                                        onTap: () => _togglePlayPause(controller),
                                        child: const SizedBox.expand(),
                                      ),
                                    ),
                                  ),
                                if (!widget.verticalOrientation)
                                  Positioned(
                                    right: 20,
                                    top: 10,
                                    child: PointerInterceptor(
                                      child: Container(
                                        height: 40,
                                        width: 40,
                                        decoration: BoxDecoration(
                                          color: context.theme.brandSecondaryLight,
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        child: IconButton(
                                          onPressed: () async {
                                            await _returnToPreviousOrientation();
                                            if (context.mounted) {
                                              RouterCommands.pop(context);
                                            }
                                          },
                                          icon: Icon(
                                            Icons.close_rounded,
                                            color: context.theme.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                if (widget.disableVideoSeeking)
                                  Positioned(
                                    left: 0,
                                    right: 0,
                                    bottom: 0,
                                    child: PointerInterceptor(
                                      child: _YoutubeSeekLockBar(
                                        controller: controller,
                                        isMuted: _isMuted,
                                        onToggleMute: () => _toggleMute(controller),
                                        onToggleFullscreen: () {
                                          controller.toggleFullScreen();
                                        },
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              );
            },
          ),
        );
      },
    );
  }
}

/// Visible non-interactive progress + mute/fullscreen when seek is locked.
class _YoutubeSeekLockBar extends StatelessWidget {
  final YoutubePlayerController controller;
  final bool isMuted;
  final VoidCallback onToggleMute;
  final VoidCallback onToggleFullscreen;

  const _YoutubeSeekLockBar({
    required this.controller,
    required this.isMuted,
    required this.onToggleMute,
    required this.onToggleFullscreen,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<YoutubeVideoState>(
      stream: controller.videoStateStream,
      builder: (context, snapshot) {
        final position = snapshot.data?.position ?? Duration.zero;
        final duration = controller.value.metaData.duration;
        final remaining = duration > position ? duration - position : Duration.zero;
        final fraction = duration.inMilliseconds <= 0
            ? 0.0
            : (position.inMilliseconds / duration.inMilliseconds).clamp(0.0, 1.0);

        return ColoredBox(
          color: Colors.black.withOpacity(0.8),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: SmartsellSpacingConstants().s,
              vertical: SmartsellSpacingConstants().s,
            ),
            child: Row(
              children: [
                Text(
                  _formatDuration(position),
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
                SizedBox(width: SmartsellSpacingConstants().s),
                Expanded(
                  child: Opacity(
                    opacity: 0.6,
                    child: SliderTheme(
                      data: SliderThemeData(
                        trackHeight: 2,
                        thumbShape: const RoundSliderThumbShape(
                          enabledThumbRadius: 7.0,
                        ),
                        activeTrackColor: context.theme.brandPrimaryLight,
                        inactiveTrackColor: context.theme.brandPrimaryLight.withOpacity(0.5),
                        thumbColor: context.theme.brandPrimaryLight,
                      ),
                      child: Slider(
                        value: fraction.isNaN ? 0 : fraction,
                        onChanged: null,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: SmartsellSpacingConstants().s),
                Text(
                  _formatDuration(remaining),
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
                SizedBox(width: SmartsellSpacingConstants().s),
                IconButton(
                  onPressed: onToggleMute,
                  icon: Icon(
                    isMuted ? Icons.volume_off : Icons.volume_up,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                IconButton(
                  onPressed: onToggleFullscreen,
                  icon: YoutubeValueBuilder(
                    controller: controller,
                    builder: (context, value) {
                      return Icon(
                        value.fullScreenOption.enabled ? Icons.fullscreen_exit : Icons.fullscreen,
                        color: Colors.white,
                        size: 20,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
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

void showVideoPlayerDialog({
  required BuildContext context,
  required String url,
  String heading = "", // to show the app bar on video player
  bool verticalOrientation = false, // the orientation of parent screen for player
  // only works for youtube videos
  VoidCallback? onVideoEnd,
  // only works on mobile devices
  bool disableVideoSeeking = false,
  // only required for youtube videos in mobile devices, not required in web as web youtube play detects automatically
  // if the video is live
  bool isLive = false,
  bool isRoleplaySampleVideo = false,
  bool isScreenshotEnabled = true,
  bool shouldShowAppBar = false,
  bool isFromLearning = false,
}) {
  if (isScreenshotEnabled) {
    NativeChannel.enableScreenShotBasedOnGlobalValue();
  } else {
    NativeChannel.disableScreenShot();
  }
  final bool isS3PlayerRequired = url.contains('.mp4') || url.contains('.m3u8');
  if (!isS3PlayerRequired) {
    if (url.contains("shorts")) {
      Log.e("Sharpsell - Received a youtube short URL in youtube player. URL - $url");
      Toast.show(context: context, text: "Not a valid video url");
      return;
    }
  }
  showDialog(
    context: globalNavigationKey.currentContext!,
    useRootNavigator: false,
    barrierColor: context.theme.fullBlack,
    builder: (BuildContext context) {
      if (UniversalPlatform.isWeb) {
        return Dialog(
          insetPadding: EdgeInsets.all(SmartsellSpacingConstants().l3),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: EdgeInsets.all(SmartsellSpacingConstants().m),
            child: isS3PlayerRequired
                ? S3VideoPlayer(
                    url: url,
                    onVideoEnd: onVideoEnd,
                    heading: heading,
                    verticalOrientation: verticalOrientation,
                    isAutoplayEnabled: !isRoleplaySampleVideo,
                    isFromRolePlay: isRoleplaySampleVideo,
                    shouldShowAppBar: shouldShowAppBar,
                    shouldChangeOrientation: !isFromLearning,
                  )
                : YoutubeVideoPlayer(
                    url: url,
                    embedded: true,
                    disableVideoSeeking: disableVideoSeeking,
                    isRoleplaySampleVideo: isRoleplaySampleVideo,
                    onVideoEnd: onVideoEnd,
                  ),
          ),
        );
      } else {
        return Dialog(
          insetPadding: EdgeInsets.zero,
          child: isS3PlayerRequired
              ? S3VideoPlayer(
                  url: url,
                  onVideoEnd: onVideoEnd,
                  heading: heading,
                  verticalOrientation: verticalOrientation,
                  isAutoplayEnabled: !isRoleplaySampleVideo,
                  isFromRolePlay: isRoleplaySampleVideo,
                  shouldShowAppBar: shouldShowAppBar,
                  disableVideoSeeking: disableVideoSeeking,
                  shouldChangeOrientation: !isFromLearning,
                )
              : YoutubeVideoPlayer(
                  url: url,
                  onVideoEnd: onVideoEnd,
                  disableVideoSeeking: disableVideoSeeking,
                  isLive: isLive,
                  heading: heading,
                  verticalOrientation: verticalOrientation,
                  isRoleplaySampleVideo: isRoleplaySampleVideo,
                  isFromLearning: isFromLearning,
                  onVideoError: () {
                    Toast.show(
                      context: context,
                      duration: const Duration(seconds: 4),
                      text: 'Not able to load video. Contact admin.',
                    );
                  },
                ),
        );
      }
    },
  );
}
