import 'package:event_bus/event_bus.dart';

EventBus audioPlayerEventBus = EventBus();

class AudioPlayerState {
  final bool? isPause;
  final bool? isPlay;
  final bool? isStop;
  final String? setAudioSourceURL;
  AudioPlayerState({this.isPause, this.isPlay, this.isStop, this.setAudioSourceURL});
}