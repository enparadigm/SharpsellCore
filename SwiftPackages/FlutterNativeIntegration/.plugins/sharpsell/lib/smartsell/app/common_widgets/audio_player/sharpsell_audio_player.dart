import 'dart:async';

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/app/common_widgets/audio_player/audio_player_seek_bar.dart';
import 'package:sharpsell/smartsell/app/common_widgets/audio_player/audio_player_stream_events/audio_player_stream_events.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/app/common_widgets/audio_player/utils/audio_manager.dart';
import 'package:sharpsell/util/util.dart';
import 'package:universal_platform/universal_platform.dart';

class SharpsellAudioPlayer extends StatefulWidget {
  final String audioUrl;
  final bool isRemoteUrl;
  final bool? isPlayButtonEnabled;
  final bool? isSmallAudioPlayer;
  final int? audioDuration;
  final Function(AudioPlayer audioPlayer) onPlayAudio;
  final Function(AudioPlayer audioPlayer) onPauseAudio;
  final VoidCallback onAudioProcessingCompleted;
  final bool? isRecordedAudioBufferingForWeb;
  final double iconSize;
  final Color iconColor;
  final IconData? playIcon;
  final IconData? pauseIcon;
  final bool isForChatScreen;
  final AudioPlayer? audioPlayer;
  final BoxDecoration? audioPlayerBgContainerDecoration;

  const SharpsellAudioPlayer({
    Key? key,
    required this.onPlayAudio,
    required this.onPauseAudio,
    this.isRecordedAudioBufferingForWeb = false,
    required this.onAudioProcessingCompleted,
    required this.audioUrl,
    required this.isRemoteUrl,
    this.isSmallAudioPlayer = false,
    this.isPlayButtonEnabled = true,
    this.audioDuration,
    required this.iconSize,
    required this.iconColor,
    this.playIcon = Icons.play_circle_outline_outlined,
    this.pauseIcon = Icons.pause_circle_outline_outlined,
    this.isForChatScreen = false,
    this.audioPlayerBgContainerDecoration,
    this.audioPlayer,
  }) : super(key: key);

  @override
  State<SharpsellAudioPlayer> createState() => _SharpsellAudioPlayerState();
}

class _SharpsellAudioPlayerState extends State<SharpsellAudioPlayer> {
  // region Property Declaration
  late AudioPlayer audioPlayer;
  StreamSubscription? _audioPlayerStreamSub;
  StreamSubscription? _audioPlayerErrorStateStreamSub;
  final ValueNotifier<bool> isWebLocalAudioBuffering = ValueNotifier(false);
  Duration pausePosition = Duration.zero;
  bool isPlayerLoading = false;
  Stream<PositionData> get _positionDataStream => Rx.combineLatest3<Duration, Duration, Duration?, PositionData>(
        audioPlayer.positionStream,
        audioPlayer.bufferedPositionStream,
        audioPlayer.durationStream,
        (position, bufferedPosition, duration) => PositionData(position, bufferedPosition, duration!),
      );

  // endregion Property Declaration

  // region Build Function
  @override
  void initState() {
    if (widget.audioPlayer != null){
      audioPlayer = widget.audioPlayer!;
    } else {
      audioPlayer = AudioPlayer();
    }
    setAudioSourceUrl(audioUrl: widget.audioUrl);
    if (widget.isRecordedAudioBufferingForWeb! == true) {
      bufferAudioForWeb();
    }
    audioEventStreamListeners();
    super.initState();
  }

  @override
  void dispose() {
    Log.i("Sharpsell - Disposing the audio player");
    _audioPlayerErrorStateStreamSub?.cancel();
    _audioPlayerStreamSub?.cancel();
    audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: isWebLocalAudioBuffering,
      builder: (_, __, ___) {
        if (widget.isSmallAudioPlayer!) {
          return widget.isForChatScreen ? Row(
            children: [
              playPauseButton(),
              SizedBox(width: SmartsellSpacingConstants.spacing8,),
              Expanded(child: slider()),
              SizedBox(width: SmartsellSpacingConstants.spacing8,),
              // if (!isWebLocalAudioBuffering.value)
              //   StreamBuilder<Duration?>(
              //     stream: audioPlayer.durationStream,
              //     builder: (context, durationSnapshot) {
              //       return StreamBuilder<Duration>(
              //         stream: audioPlayer.positionStream,
              //         builder: (context, snapshot) {
              //           final audioDuration = snapshot.data;
              //           int durationInMilliSeconds = 0;
              //           if (widget.audioDuration != null) {
              //             // Show the overall audio duration got from Audio Meta Data from BE
              //             durationInMilliSeconds = Util.convertSecondsToMilliseconds(seconds: widget.audioDuration!).toInt();
              //           }
              //           else if (durationSnapshot.data != null) {
              //             // add 0.5 seconds with the actual duration to avoid the slider error max value error
              //             durationInMilliSeconds = durationSnapshot.data!.inMilliseconds;
              //           }
              //           else {
              //             // Set some default value to avoid error in the seek bar
              //             durationInMilliSeconds = Util.convertSecondsToMilliseconds(seconds: 0).toInt();
              //           }
              //           String audioPosition = '';
              //           if (audioDuration == null) {
              //             audioPosition = '0:00';
              //           } else {
              //             audioPosition = convertDurationToStringForChatHistory(audioDuration);//'$audioDuration'
              //           }
              //           return Container(
              //             padding: EdgeInsets.all(SmartsellSpacingConstants.spacing4,),
              //             decoration: BoxDecoration(
              //               color: context.theme.black.withOpacity(0.3),
              //               // border: Border.all(color: context.theme.grey2),
              //               borderRadius: const BorderRadius.all(Radius.circular(4)),
              //             ),
              //             child: Text(
              //               '$audioPosition / ${Util.convertMillisToHoursMinutesAndSeconds(durationInMilliSeconds)}',
              //               style: context.theme.textTheme.paragraph3Light,
              //             ),
              //           );
              //         },
              //       );
              //     },
              //   ),
            ],
          ) : Row(
            children: [
              playPauseButton(),
              SizedBox(width: SmartsellSpacingConstants.spacing16),
              if (!isWebLocalAudioBuffering.value)
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: slider()),
                      Row(
                        children: [
                          StreamBuilder<Duration>(
                            stream: audioPlayer.positionStream,
                            builder: (context, snapshot) {
                              final audioDuration = snapshot.data;
                              String audioPosition = '';
                              if (audioDuration == null) {
                                audioPosition = '00:00';
                              } else {
                                audioPosition = convertDurationToString(audioDuration);//'$audioDuration'
                              }
                              return Text(
                                audioPosition,
                                style: context.theme.textTheme.paragraph3Dark,
                              );
                            },
                          ),
                          const Spacer(),
                          StreamBuilder<Duration?>(
                            stream: audioPlayer.durationStream,
                            builder: (context, snapshot) {
                              int durationInMilliSeconds = 0;
                              if (widget.audioDuration != null) {
                                // Show the overall audio duration got from Audio Meta Data from BE
                                durationInMilliSeconds = Util.convertSecondsToMilliseconds(seconds: widget.audioDuration!).toInt();
                              } else if (snapshot.data != null) {
                                // add 0.5 seconds with the actual duration to avoid the slider error max value error
                                durationInMilliSeconds = snapshot.data!.inMilliseconds;
                              } else {
                                // Set some default value to avoid error in the seek bar
                                durationInMilliSeconds = Util.convertSecondsToMilliseconds(seconds: 0).toInt();
                              }
                              return Text(
                                Util.convertMillisToHoursMinutesAndSeconds(durationInMilliSeconds),
                                style: context.theme.textTheme.paragraph3Dark,
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
            ],
          );
        }
        return Container(
          decoration: widget.audioPlayerBgContainerDecoration,
          padding: EdgeInsets.symmetric(
              horizontal: SmartsellSpacingConstants.spacing8,
              vertical: SmartsellSpacingConstants.spacing4
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              playPauseButton(),
              SizedBox(width: SmartsellSpacingConstants.spacing8),
              if (!isWebLocalAudioBuffering.value)
              Expanded(child: slider()),
              SizedBox(width: SmartsellSpacingConstants.spacing16),
              if (!isWebLocalAudioBuffering.value)
                StreamBuilder<Duration>(
                  stream: audioPlayer.positionStream,
                  builder: (context, snapshot) {
                    final currentPosition = snapshot.data?.inMilliseconds.toDouble() ?? 0.0;
                    // Show recorded time if not able to get the audio player duration
                    final overallDuration = audioPlayer.duration?.inMilliseconds.toDouble() ?? (Util.convertSecondsToMilliseconds(seconds: widget.audioDuration ?? 0));
                    return Text(
                      "${getDuration(currentPosition)} / ${getDuration(overallDuration)}",
                      style: context.theme.textTheme.paragraph1Dark,
                    );
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  StreamBuilder<PlayerState> playPauseButton() {
    return StreamBuilder<PlayerState>(
      stream: audioPlayer.playerStateStream,
      builder: (context, snapshot) {
        final playerState = snapshot.data;
        final ProcessingState? processingState = playerState?.processingState;
        final playing = playerState?.playing;

        if (processingState == ProcessingState.loading || processingState == ProcessingState.buffering || processingState == ProcessingState.idle) {
          if (widget.isPlayButtonEnabled!) {
            return getCircularLoader();
          } else {
            return Container();
          }
        } else if (playing != true) {
          return getPlayButton();
        } else if (processingState == ProcessingState.completed) {
          if (isWebLocalAudioBuffering.value) {
            stopAudioBufferingForWeb();
          }
          pausePosition = Duration.zero;
          return getPlayButton();
        } else if (processingState != ProcessingState.completed) {
          if (isWebLocalAudioBuffering.value) {
            return getCircularLoader();
          }
          if (!widget.isPlayButtonEnabled!) {
            return Container();
          }
          return InkWell(
            onTap: () async {
              Log.i('Sharpsell - Pausing recorded audio at ${audioPlayer.position.inMilliseconds}');

              pausePosition = audioPlayer.position;
              await audioPlayer.seek(pausePosition);
              await audioPlayer.pause();
              widget.onPauseAudio(audioPlayer);
            },
            child: Icon(widget.pauseIcon, size: widget.iconSize, color: widget.iconColor),
          );
        } else {
          // Default
          return getPlayButton();
        }
      },
    );
  }

  // endregion Build Function

  // region Widget(s) Function

  Widget slider() {
    if (widget.isRecordedAudioBufferingForWeb! == true) {
      return StreamBuilder<PositionData>(
        stream: _positionDataStream,
        builder: (context, positionStreamSnapshot) {
          final positionData = positionStreamSnapshot.data;
          final overallRecordedAudioDuration = positionData?.duration.inMilliseconds.toDouble() ?? 0;
          return SeekBar(
            activeTrackColor: widget.iconColor,
            inActiveTrackColor: context.theme.grey3,
            thumbColor: widget.iconColor,
            // adding + 200 milliseconds to avoid error when the slider ends coz recorded audio might have overall duration wrong in some cases
            duration: overallRecordedAudioDuration + 200,
            position: positionData?.position ?? Duration.zero,
            onChangeEnd: (duration) async {
              await updateSliderAndPlayAudio(duration);
            },
          );
        },
      );
    } else {
      return StreamBuilder<Duration?>(
        stream: audioPlayer.durationStream,
        builder: (context, snapshot) {
          double durationInMilliSeconds = 0;
          if (widget.audioDuration != null) {
            // Show the overall audio duration got from Audio Meta Data from BE
            // Adding + 1 second to it to make handle the double values in milliseconds
            durationInMilliSeconds = Util.convertSecondsToMilliseconds(seconds: widget.audioDuration! + 1);
          } else if (snapshot.data != null) {
            // add 0.2 seconds with the actual duration to avoid the slider error max value error
            durationInMilliSeconds = snapshot.data!.inMilliseconds.toDouble() + 200;
          } else {
            // Set some default value to avoid error in the seek bar
            durationInMilliSeconds = Util.convertSecondsToMilliseconds(seconds: 0);
          }
          return StreamBuilder<Duration>(
            stream: audioPlayer.positionStream,
            builder: (context, snapshot) {
              final currentPosition = isPlayerLoading ? pausePosition : snapshot.data;
              return SeekBar(
                activeTrackColor: widget.iconColor,
                inActiveTrackColor: context.theme.grey3,
                thumbColor: widget.iconColor,
                duration: double.tryParse(durationInMilliSeconds.toStringAsFixed(0)) ?? 0.0,
                position: currentPosition ?? Duration.zero,
                // bufferedPosition: positionData?.bufferedPosition ?? Duration.zero,
                onChangeEnd: (duration) async {
                  await updateSliderAndPlayAudio(duration);
                },
              );
            },
          );
        },
      );
    }
  }

  Widget getPlayButton() {
    Widget playButton() {
      return InkWell(
        onTap: () async {
          Log.i('Sharpsell - Playing recorded audio ');
          widget.onPlayAudio(audioPlayer);

          isPlayerLoading = true;
          await audioPlayer.load();
          isPlayerLoading = false;

          // if (UniversalPlatform.isWeb) {
          // Loading the Audio player for web to get the audio details for recorded audio
          // await audioPlayer.load();
          // }
          if (pausePosition != Duration.zero) {
            // isPlayerLoading = true;
            // await audioPlayer.load();
            // isPlayerLoading = false;
            Log.i('Sharpsell - Seeking to pause position ${pausePosition.inMilliseconds}');
            await audioPlayer.seek(pausePosition).then((value) async {
              await audioPlayer.play();
            });
          } else {
            await audioPlayer.play();
          }
        },
        child: Icon(widget.playIcon, size: widget.iconSize, color: widget.iconColor,  shadows: widget.isForChatScreen ? <BoxShadow>[
          context.theme.xlShadow,
        ] : null,),
      );
    }

    if (!widget.isPlayButtonEnabled!) {
      return Container();
    }
    // Show the loader when buffering the recorded Audio From Local BLOB
    if (UniversalPlatform.isWeb) {
      if (isWebLocalAudioBuffering.value) {
        return getCircularLoader();
      } else {
        return playButton();
      }
    }
    // Return play button for android and iOS
    return playButton();
  }

  Widget getCircularLoader() {
    return SizedBox(
      width: 20,
      height: 20,
      child: Padding(
        padding: EdgeInsets.all(SmartsellSpacingConstants.spacing4),
        child: const CircularProgressIndicator(),
      ),
    );
  }

// endregion Widget(s) Function

  // region Common Function

  void audioEventStreamListeners() {
    _audioPlayerErrorStateStreamSub = audioPlayer.playbackEventStream.listen(
      (event) {
      },
      onError: (Object e, StackTrace stackTrace) {
        Log.e('Sharpsell -  AudioPlayer playback stream error occurred: $e');
        Log.e('Sharpsell - $stackTrace');
      },
    );
    _audioPlayerStreamSub = audioPlayerEventBus.on<AudioPlayerState>().listen((event) async {
      if (event.isStop ?? false) {
        if (audioPlayer.playing) {
          Log.i('Sharpsell - Stopping audio player in event bus');
          await audioPlayer.stop();
        }
      } else if (event.isPause ?? false) {
        if (audioPlayer.playing) {
          Log.i('Sharpsell - Stopping audio player in event bus');
          await audioPlayer.pause();
        }
      } else if (event.setAudioSourceURL != null && event.setAudioSourceURL!.isNotEmpty) {
        setAudioSourceUrl(audioUrl: event.setAudioSourceURL!);
      }
    });
  }

  Future<void> updateSliderAndPlayAudio(Duration duration) async {
    pausePosition = duration;
    await audioPlayer.seek(pausePosition);
    if (audioPlayer.playing) {
      // Pausing the audio here wanted-ly to get the audio track buffered before it is played. If audio is not paused it won't play the audio.
      await audioPlayer.pause();
      await audioPlayer.play();
    } else {
      await audioPlayer.pause();
    }
  }

  String getDuration(double value) {
    final Duration duration = Duration(milliseconds: value.round());
    return [duration.inMinutes, duration.inSeconds].map((e) => e.remainder(60).toString().padLeft(2, "0")).join(":");
  }

  Future<void> setAudioSourceUrl({required String audioUrl}) async {

    if (widget.audioUrl.isNotEmpty) {
      try {
        // For Remote CDN URL
        if (widget.isRemoteUrl) {
          // todo: test caching in android and iOS
          // final audioSource = LockCachingAudioSource(Uri.parse(widget.audioUrl));
          // await audioPlayer.setAudioSource(audioSource);
          // await audioPlayer.setUrl(widget.audioUrl);
          await audioPlayer.setAudioSource(AudioSource.uri(Uri.parse(widget.audioUrl), tag: widget.key));
          return;
        }
        // For Local audio recorded

        if (UniversalPlatform.isWeb) {
          await audioPlayer.setAudioSource(AudioSource.uri(Uri.parse(audioUrl)));
        } else {
          await AudioManager.initAudioSession();
          await audioPlayer.setAudioSource(AudioSource.file(audioUrl));
        }
      } catch (error, stacktrace) {
        Log.e('Error in setting local audio source - $error');
        Log.e('Stacktrace - $stacktrace');
      }
    } else {
      Log.e('Sharpsell - Recorded audio is empty');
    }
  }

  Future<void> bufferAudioForWeb() async {
    // In web, for the first time after recording we are not getting the Duration which we will use to show the seekbar.
    // So Buffering the audio first to get the duration first and enabling the play button after that.
    if (UniversalPlatform.isWeb) {
      isWebLocalAudioBuffering.value = true;
      await audioPlayer.setSpeed(15.0);
      await audioPlayer.setVolume(0.0);
      await audioPlayer.play();
    }
  }

  Future<void> stopAudioBufferingForWeb() async {
    await audioPlayer.setSpeed(1.0);
    await audioPlayer.setVolume(1.0);
    await audioPlayer.seek(Duration.zero);
    await audioPlayer.pause();
    isWebLocalAudioBuffering.value = false;
    widget.onAudioProcessingCompleted();
  }

  String convertDurationToString(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    final String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    final String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    return "$twoDigitMinutes:$twoDigitSeconds";
  }

  String convertDurationToStringForChatHistory(Duration duration) {
    String oneDigitMinute(int n) => n.toString().padLeft(1, "0");
    String twoDigitsSeconds(int n) => n.toString().padLeft(2, "0");
    final String oneDigitMinutes = oneDigitMinute(duration.inMinutes.remainder(60));
    final String twoDigitSeconds = twoDigitsSeconds(duration.inSeconds.remainder(60));
    return "$oneDigitMinutes:$twoDigitSeconds";
  }
// endregion Common Function
}
