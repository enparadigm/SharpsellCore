import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sharpsell/components/sharpsell_custom_slider/sharpsell_slider_thumb_shape.dart';


class SharpsellMultiColorSlider extends StatefulWidget {
  final double sliderInitialValue;
  final String sliderThumbImageUrl;
  final int? minSliderValue;
  final int maxSliderValue;
 
  const SharpsellMultiColorSlider({Key? key, required this.sliderInitialValue, required this.sliderThumbImageUrl, this.minSliderValue = 0, required this.maxSliderValue}) : super(key: key);

  @override
  _SharpsellMultiColorSliderState createState() => _SharpsellMultiColorSliderState();
}

class _SharpsellMultiColorSliderState extends State<SharpsellMultiColorSlider> {
  double _value = 0;
  SliderImageThumbShape? myShape;

  @override
  void initState() {
    super.initState();
    _value = widget.sliderInitialValue;
    loadSliderThumbShapeFromImage();
  }

  @override
  Widget build(BuildContext context) {
    return SliderTheme(
      data: SliderThemeData(
        thumbShape: myShape,
        thumbColor: Colors.transparent,
        overlayShape: const RoundSliderOverlayShape(overlayRadius: 10),
        trackHeight: 16,
        trackShape: MultiColorTrackShape(
        ), // Set the custom track shape
      ),
      child: Slider(
        value: _value,
        min: widget.minSliderValue!.toDouble(),
        max: widget.maxSliderValue.toDouble(),
        onChanged: (newValue) {
          setState(() {
            _value = newValue;
          });
        },
      ),
    );
  }

 Future<void> loadSliderThumbShapeFromImage() async {
    final ByteData byData = await rootBundle.load("packages/sharpsell/${widget.sliderThumbImageUrl}");
    final Uint8List bytes = Uint8List.view(byData.buffer);
    final ui.Codec codec = await ui.instantiateImageCodec(bytes, targetWidth: 30, targetHeight: 30);
    final ui.Image image = (await codec.getNextFrame()).image;
    myShape = SliderImageThumbShape(image: image);
    setState(() {});
  }
}

class MultiColorTrackShape extends SliderTrackShape {
  final int totalSliderDivisions = 5;
  final List<Color> divisionColors = [
    // added 15 colors to avoid errors when the max-score increased
    Color(0xffF4D11D),
    Color(0xffD1D231),
    Color(0xffB3D342),
    Color(0xff9CD450),
    Color(0xff83D55E),

  ];
  // const MultiColorTrackShape({required this.totalSliderDivisions,required this.divisionColors});
   MultiColorTrackShape();


  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset? offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool? isEnabled,
    bool? isDiscrete,
  }) {
    return Rect.fromLTWH(
      offset!.dx,
      offset.dy + (parentBox.size.height - sliderTheme.trackHeight!) / 2,
      parentBox.size.width,
      sliderTheme.trackHeight!,
    );
  }

  @override
  void paint(
      PaintingContext context,
      Offset offset, {
        required RenderBox parentBox,
        required SliderThemeData sliderTheme,
        Animation<double>? enableAnimation,
        Offset? thumbCenter,
        bool? isEnabled,
        bool? isDiscrete,
        TextDirection? textDirection,
        Offset? secondaryOffset,
      }) {
    if (sliderTheme.trackHeight == null || sliderTheme.trackHeight! <= 0) {
      return;
    }

    final Rect trackRect = getPreferredRect(
      parentBox: parentBox,
      offset: offset,
      sliderTheme: sliderTheme,
      isEnabled: isEnabled,
      isDiscrete: isDiscrete,
    );

    final Paint paint = Paint();


    // Calculate the segment width
    final double segmentWidth = trackRect.width / totalSliderDivisions;

    // Paint colored segments between divisions
    for (int index = 0; index < totalSliderDivisions; index++) {
      final double startX = trackRect.left + (index * segmentWidth);
      final double endX = trackRect.left + ((index + 1) * segmentWidth);

      final Rect segmentRect = Rect.fromLTRB(startX, trackRect.top, endX, trackRect.bottom);

      // Set different colors for segments
      paint.color = divisionColors[index];
      // Draw rounded rectangle
      context.canvas.drawRRect(
        RRect.fromRectAndCorners(
          segmentRect,
          topLeft: index == 0 ? Radius.circular(sliderTheme.trackHeight! / 2) : Radius.zero,
          topRight: (index == totalSliderDivisions - 1) ? Radius.circular(sliderTheme.trackHeight! / 2) : Radius.zero,
          bottomLeft: index == 0 ? Radius.circular(sliderTheme.trackHeight! / 2) : Radius.zero,
          bottomRight: (index == totalSliderDivisions - 1) ? Radius.circular(sliderTheme.trackHeight! / 2) : Radius.zero,
        ),
        paint,
      );

      // Draw vertical white line
      if (index < totalSliderDivisions - 1) {
        final double lineX = startX + segmentWidth;
        context.canvas.drawLine(
          Offset(lineX, trackRect.top),
          Offset(lineX, trackRect.bottom),
          Paint()
            ..color = Colors.white
            ..strokeWidth = 2.0, // Line Width
        );
      }
    }
  }
}
