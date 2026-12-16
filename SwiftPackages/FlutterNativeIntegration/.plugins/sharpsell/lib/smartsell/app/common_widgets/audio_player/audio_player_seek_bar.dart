import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';


class SeekBar extends StatefulWidget {
  final double duration;
  final Duration position;
  // final Duration? bufferedPosition;
  final ValueChanged<Duration>? onChanged;
  final ValueChanged<Duration>? onChangeEnd;
  final Color activeTrackColor;
  final Color inActiveTrackColor;
  final Color thumbColor;

  const SeekBar({
    Key? key,
    required this.duration,
    required this.position,
    // this.bufferedPosition,
    this.onChanged,
    this.onChangeEnd,
    required this.activeTrackColor,
    required this.inActiveTrackColor,
    required this.thumbColor,
  }) : super(key: key);

  @override
  SeekBarState createState() => SeekBarState();
}

class SeekBarState extends State<SeekBar> {
  double? _dragValue;
  late SliderThemeData _sliderThemeData;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    _sliderThemeData = SliderTheme.of(context).copyWith(
      trackHeight: 2.0,
      trackShape: CustomTrackShape(),
      overlayShape: const RoundSliderOverlayShape(overlayRadius: 10),
      thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // SliderTheme(
        //   data: _sliderThemeData.copyWith(
        //     thumbShape: HiddenThumbComponentShape(),
        //   ),
        //   child: ExcludeSemantics(
        //     child: Slider(
        //       activeColor: widget.inActiveTrackColor,
        //       inactiveColor: widget.inActiveTrackColor,
        //       max: widget.duration.inMilliseconds.toDouble(),
        //       value: math.min(
        //         widget.bufferedPosition.inMilliseconds.toDouble(),
        //         widget.duration.inMilliseconds.toDouble(),
        //       ),
        //       onChanged: (value) {
        //         setState(() {
        //           _dragValue = value;
        //         });
        //         if (widget.onChanged != null) {
        //           widget.onChanged!(Duration(milliseconds: value.round()));
        //         }
        //       },
        //       onChangeEnd: (value) {
        //         if (widget.onChangeEnd != null) {
        //           widget.onChangeEnd!(Duration(milliseconds: value.round()));
        //         }
        //         _dragValue = null;
        //       },
        //     ),
        //   ),
        // ),
        SliderTheme(
          data: _sliderThemeData.copyWith(
            inactiveTrackColor: Colors.transparent,
          ),
          child: Slider(
            activeColor: widget.activeTrackColor,
            thumbColor: widget.thumbColor,
            inactiveColor: widget.inActiveTrackColor,
            max: widget.duration,
            value:  _dragValue ?? widget.position.inMilliseconds.toDouble(),
            onChanged: (value) {
              setState(() {
                _dragValue = value;
              });
              if (widget.onChanged != null) {
                Log.d('Drag value ${value.round()}');
                widget.onChanged!(Duration(milliseconds: value.round()));
              }
            },
            onChangeEnd: (value) {
              if (widget.onChangeEnd != null) {
                Log.d('Drag value ${value.round()}');
                widget.onChangeEnd!(Duration(milliseconds: value.round()));
              }
              _dragValue = null;
            },
          ),
        ),
      ],
    );

  }
}

class CustomTrackShape extends RoundedRectSliderTrackShape {
  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final trackHeight = sliderTheme.trackHeight;
    final trackLeft = offset.dx;
    final trackTop = offset.dy + (parentBox.size.height - trackHeight!) / 2;
    final trackWidth = parentBox.size.width;
    return Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight);
  }
}

class HiddenThumbComponentShape extends SliderComponentShape {
  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) => Size.zero;

  @override
  void paint(
      PaintingContext context,
      Offset center, {
        required Animation<double> activationAnimation,
        required Animation<double> enableAnimation,
        required bool isDiscrete,
        required TextPainter labelPainter,
        required RenderBox parentBox,
        required SliderThemeData sliderTheme,
        required TextDirection textDirection,
        required double value,
        required double textScaleFactor,
        required Size sizeWithOverflow,
      }) {}
}

class PositionData {
  final Duration position;
  final Duration bufferedPosition;
  final Duration duration;

  PositionData(this.position, this.bufferedPosition, this.duration);
}