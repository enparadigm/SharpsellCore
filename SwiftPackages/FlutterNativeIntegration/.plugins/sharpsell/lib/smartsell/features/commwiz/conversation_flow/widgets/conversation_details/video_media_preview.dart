import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/common_tasks/toast.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_media_placeholder.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_network_image.dart';
import 'package:sharpsell/standard_components/fullscreen_popup.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Reusable video preview: thumbnail + gradient + centered play + duration.
///
/// Used by [VideoBubble] and the template bubble's VIDEO header. Does **not**
/// include BubbleChrome, caption, or meta row — the caller wraps those.
class VideoMediaPreview extends StatelessWidget {
  const VideoMediaPreview({
    this.thumbnailUrl,
    this.thumbnail,
    this.videoUrl,
    this.durationLabel = '0:00',
    this.mediaHeight = 200,
    this.onPlay,
    super.key,
  });

  /// Network thumbnail URL. Ignored when [thumbnail] is provided.
  final String? thumbnailUrl;

  /// Optional custom thumbnail widget (e.g. placeholder).
  final Widget? thumbnail;

  /// Remote video URL for playback via [FullScreenPopup].
  final String? videoUrl;

  /// Display duration under the camera icon (e.g. `0:10`).
  final String durationLabel;

  final double mediaHeight;

  /// Optional override; when set, skips default play behavior.
  final VoidCallback? onPlay;

  static const double _mediaRadius = 8;
  static const double _playSize = 50;

  void _handlePlay(BuildContext context) {
    if (onPlay != null) {
      onPlay!();
      return;
    }

    final String? url = videoUrl?.trim();
    if (url == null || url.isEmpty) {
      Toast.show(context: context, text: 'Video URL not found');
      return;
    }

    showDialog(
      context: context,
      useRootNavigator: true,
      builder: (_) => OrientationBuilder(
        builder: (context, _) {
          return FullScreenPopup(
            videoUrl: url,
            heading: 'Video',
            isVideoPopup: true,
            isInitialOrientationChangeNotRequired: true,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(_mediaRadius),
      child: SizedBox(
        width: double.infinity,
        height: mediaHeight,
        child: Stack(
          fit: StackFit.expand,
          children: [
            thumbnail ??
                (thumbnailUrl != null && thumbnailUrl!.isNotEmpty
                    ? BubbleNetworkImage(
                        url: thumbnailUrl!,
                        width: double.infinity,
                        height: mediaHeight,
                        fallback: BubbleMediaPlaceholder(height: mediaHeight),
                      )
                    : BubbleMediaPlaceholder(height: mediaHeight)),
            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 40,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Color(0x88000000),
                      Color(0x00000000),
                    ],
                  ),
                ),
              ),
            ),
            Center(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => _handlePlay(context),
                  customBorder: const CircleBorder(),
                  child: const Icon(
                    Icons.play_circle_filled,
                    size: _playSize,
                    color: BrandColors.white,
                  ),
                ),
              ),
            ),
            Positioned(
              left: AppSpacing.spacing8,
              bottom: AppSpacing.spacing4,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.videocam_rounded,
                    size: 12,
                    color: BrandColors.white,
                  ),
                  const SizedBox(width: AppSpacing.spacing2),
                  Text(
                    durationLabel,
                    style: BrandTypography.p5Mob.copyWith(
                      color: BrandColors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
