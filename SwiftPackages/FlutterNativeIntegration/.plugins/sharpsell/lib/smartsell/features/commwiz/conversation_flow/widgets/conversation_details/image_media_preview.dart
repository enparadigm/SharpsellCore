import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_media_placeholder.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_network_image.dart';
import 'package:sharpsell/standard_components/fullscreen_popup.dart';

/// Reusable image preview: rounded image with tap-to-fullscreen.
///
/// Used by [ImageBubble] and the template bubble's IMAGE header. Does **not**
/// include BubbleChrome, caption, or meta row — the caller wraps those.
class ImageMediaPreview extends StatelessWidget {
  const ImageMediaPreview({
    this.imageUrl,
    this.mediaUrl,
    this.placeholder,
    this.mediaHeight = 150,
    this.fit = BoxFit.cover,
    super.key,
  });

  /// Network image URL. When null the [placeholder] is shown.
  final String? imageUrl;
  final String? mediaUrl;

  /// Shown when [imageUrl] is null or empty (e.g. [BubbleMediaPlaceholder]).
  final Widget? placeholder;

  final double mediaHeight;
  final BoxFit fit;

  static const double _mediaRadius = 8;

  @override
  Widget build(BuildContext context) {
    final String? trimmedImage = imageUrl?.trim();
    final bool hasUrl = trimmedImage != null && trimmedImage.isNotEmpty;
    final String? openUrl = (mediaUrl ?? imageUrl)?.trim();

    final Widget media = ClipRRect(
      borderRadius: BorderRadius.circular(_mediaRadius),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 303, maxWidth: 242),
        child: hasUrl
            ? BubbleNetworkImage(
                url: trimmedImage,
                fit: fit,
                width: double.infinity,
                fallback: BubbleMediaPlaceholder(height: mediaHeight),
              )
            : (placeholder ?? BubbleMediaPlaceholder(height: mediaHeight)),
      ),
    );

    if (!hasUrl || openUrl == null || openUrl.isEmpty) return media;

    return InkWell(
      onTap: () {
        showDialog(
          context: context,
          useRootNavigator: true,
          builder: (_) => OrientationBuilder(
            builder: (_, __) {
              return FullScreenPopup(
                heading: 'Preview',
                isInitialOrientationChangeNotRequired: true,
                isPosterPopup: true,
                isPosterZoomable: true,
                posterFile: openUrl,
              );
            },
          ),
        );
      },
      child: media,
    );
  }
}
