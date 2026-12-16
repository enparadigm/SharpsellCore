import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_network_image.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/ui/chat_reaction.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_chrome.dart';
import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_meta_row.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Location / map preview chat bubble with optional address caption.
///
/// Figma: Who?=Friend, Type=Location (3034:33056).
/// Map preview uses [mapImageUrl] when set, otherwise the dummy map asset.
class LocationBubble extends StatelessWidget {
  const LocationBubble({
    required this.direction,
    required this.timeLabel,
    this.mapImageUrl,
    this.name,
    this.address,
    this.mapHeight = 157,
    this.status = CommwizMessageStatus.none,
    this.showFailedLabel = false,
    this.reactions = const [],
    this.onReactionTap,
    this.menuActions = const [],
    this.onTap,
    this.senderName,
    this.quotedName,
    this.quotedText,
    this.onQuoteTap,
    super.key,
  });

  /// Network map / static-map preview URL.
  final String? mapImageUrl;

  /// Optional place name under the map.
  final String? name;

  /// Optional address / caption under the map.
  final String? address;

  final double mapHeight;
  final CommwizDirection direction;
  final String timeLabel;
  final CommwizMessageStatus status;
  final bool showFailedLabel;
  final List<ChatReaction> reactions;
  final VoidCallback? onReactionTap;
  final List<BubbleMenuOption> menuActions;

  final String? senderName;
  final String? quotedName;
  final String? quotedText;
  final VoidCallback? onQuoteTap;
  final VoidCallback? onTap;

  static const double _mapRadius = 8;
  static const EdgeInsets _padding = BubbleChrome.shellPadding;
  static const String _markerAsset = 'assets/images/commwiz/map_marker.svg';
  static const String _roundaboutAsset = 'assets/images/commwiz/map_roundabout.svg';
  static const String _dummyMapAsset = 'assets/images/commwiz/dummy_map_image.jpg';

  Widget _dummyMap() {
    return Image.asset(
      _dummyMapAsset,
      package: 'sharpsell',
      fit: BoxFit.cover,
      width: double.infinity,
      height: mapHeight,
    );
  }

  @override
  Widget build(BuildContext context) {
    final String? trimmedName = name?.trim();
    final bool hasName = trimmedName != null && trimmedName.isNotEmpty;
    final String? trimmedAddress = address?.trim();
    final bool hasAddress = trimmedAddress != null && trimmedAddress.isNotEmpty;
    final bool hasCaption = hasName || hasAddress;
    final String? url = mapImageUrl?.trim();

    final Widget map = ClipRRect(
      borderRadius: BorderRadius.circular(_mapRadius),
      child: SizedBox(
        width: double.infinity,
        height: mapHeight,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (url != null && url.isNotEmpty)
              BubbleNetworkImage(
                url: url,
                width: double.infinity,
                height: mapHeight,
                fallback: _dummyMap(),
              )
            else
              _dummyMap(),
            const Align(
              alignment: Alignment(0, -0.15),
              child: _MapPin(),
            ),
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: 176,
                height: 40,
                decoration: const BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment(0.85, 1.1),
                    radius: 1.1,
                    colors: [
                      Color(0x87000000),
                      Color(0x00000000),
                    ],
                  ),
                ),
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.only(
                  right: AppSpacing.spacing4,
                  bottom: AppSpacing.spacing4,
                ),
                child: BubbleMetaRow(
                  timeLabel: timeLabel,
                  direction: direction,
                  status: status,
                  showFailedLabel: showFailedLabel,
                  overlayOnDark: true,
                ),
              ),
            ),
          ],
        ),
      ),
    );

    return BubbleChrome(
      direction: direction,
      reactions: reactions,
      onReactionTap: onReactionTap,
      menuActions: menuActions,
      quotedName: quotedName,
      quotedText: quotedText,
      onQuoteTap: onQuoteTap,
      padding: _padding,
      clipContent: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(onTap: onTap, child: map),
          ),
          if (hasCaption) ...[
            Padding(
              padding: BubbleChrome.messagePadding,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (hasName)
                      Text(
                        trimmedName,
                        style: BrandTypography.p1Mob,
                      ),
                    if (hasName && hasAddress) SizedBox(height: AppSpacing.spacing2),
                    if (hasAddress)
                      Text(
                        trimmedAddress,
                        style: hasName
                            ? BrandTypography.p3Mob.copyWith(
                                color: BrandColors.grey600,
                              )
                            : BrandTypography.p1Mob,
                      ),
                  ],
                ),
              ),
            ),
            SizedBox(height: AppSpacing.spacing4),
          ],
        ],
      ),
    );
  }
}

class _MapPin extends StatelessWidget {
  const _MapPin();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 40,
      height: 48,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          Positioned(
            top: 20,
            child: SvgPicture.asset(
              LocationBubble._roundaboutAsset,
              package: 'sharpsell',
              width: 36,
              height: 36,
            ),
          ),
          Positioned(
            top: 2,
            child: SvgPicture.asset(
              LocationBubble._markerAsset,
              package: 'sharpsell',
              width: 14,
              height: 36.5,
            ),
          ),
        ],
      ),
    );
  }
}
