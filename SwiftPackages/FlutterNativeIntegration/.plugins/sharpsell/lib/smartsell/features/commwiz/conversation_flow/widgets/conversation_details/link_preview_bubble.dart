// import 'package:flutter/material.dart';
// import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_network_image.dart';
// import 'package:sharpsell/smartsell/features/commwiz/models/ui/chat_reaction.dart';
// import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_chrome.dart';
// import 'package:sharpsell/smartsell/features/commwiz/conversation_flow/widgets/conversation_details/bubble_meta_row.dart';
// import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
// import 'package:sharpsell_design_library/app/app.dart';

// /// Link preview chat bubble (small horizontal card + URL).
// ///
// /// Figma:
// /// - Outbound: Who?=Me, Type=Link small (3034:33210)
// /// - Inbound: Who?=Friend, Type=Link small (3034:33227)
// ///
// /// Preview card fill: outbound brandSecondaryLight @ 10%, inbound lightGrey.
// class LinkPreviewBubble extends StatelessWidget {
//   const LinkPreviewBubble({
//     required this.direction,
//     required this.timeLabel,
//     required this.url,
//     this.title,
//     this.description,
//     this.domain,
//     this.previewImageUrl,
//     this.onLinkTap,
//     this.status = CommwizMessageStatus.none,
//     this.showFailedLabel = false,
//     this.reactions = const [],
//     this.onReactionTap,
//     this.menuActions = const [],
//     this.senderName,
//     this.quotedName,
//     this.quotedText,
//     this.onQuoteTap,
//     super.key,
//   });

//   final String url;
//   final String? title;
//   final String? description;
//   final String? domain;

//   /// Network thumbnail for the preview card (left 80×81).
//   final String? previewImageUrl;
//   final VoidCallback? onLinkTap;

//   final CommwizDirection direction;
//   final String timeLabel;
//   final CommwizMessageStatus status;
//   final bool showFailedLabel;
//   final List<ChatReaction> reactions;
//   final VoidCallback? onReactionTap;
//   final List<BubbleMenuOption> menuActions;

//   final String? senderName;
//   final String? quotedName;
//   final String? quotedText;
//   final VoidCallback? onQuoteTap;

//   static const double _cardRadius = 8;
//   static const double _previewWidth = 80;
//   static const double _previewHeight = 80;
//   static const EdgeInsets _padding = BubbleChrome.shellPadding;

//   /// Stand-in for the preview thumbnail — used when there is no image, while one
//   /// loads, and when it fails. Sized by the surrounding box, so all three states
//   /// occupy the same space and the card never reflows.
//   Widget _linkFallback() => ColoredBox(
//         color: BrandColors.grey200,
//         child: Icon(
//           Icons.link,
//           color: BrandColors.grey400,
//           size: 24,
//         ),
//       );

//   @override
//   Widget build(BuildContext context) {
//     final bool isOutbound = direction.isOutbound;
//     final Color cardColor = isOutbound ? BrandColors.brandSecondaryLight10 : BrandColors.grey100;

//     final String? trimmedTitle = title?.trim();
//     final String? trimmedDescription = description?.trim();
//     final String? trimmedDomain = domain?.trim();
//     final String? imageUrl = previewImageUrl?.trim();

//     return BubbleChrome(
//       direction: direction,
//       reactions: reactions,
//       onReactionTap: onReactionTap,
//       menuActions: menuActions,
//       quotedName: quotedName,
//       quotedText: quotedText,
//       onQuoteTap: onQuoteTap,
//       padding: _padding,
//       clipContent: false,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.end,
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Container(
//             width: double.infinity,
//             constraints: const BoxConstraints(minWidth: 164),
//             height: _previewHeight,
//             decoration: BoxDecoration(
//               color: cardColor,
//               borderRadius: BorderRadius.circular(_cardRadius),
//             ),
//             clipBehavior: Clip.antiAlias,
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 SizedBox(
//                   width: _previewWidth,
//                   height: _previewHeight,
//                   child: imageUrl != null && imageUrl.isNotEmpty
//                       ? BubbleNetworkImage(
//                           url: imageUrl,
//                           width: _previewWidth,
//                           height: _previewHeight,
//                           fallback: _linkFallback(),
//                         )
//                       : _linkFallback(),
//                 ),
//                 Expanded(
//                   child: Padding(
//                     padding: const EdgeInsets.all(AppSpacing.spacing8),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         if (trimmedTitle != null && trimmedTitle.isNotEmpty)
//                           Text(
//                             trimmedTitle,
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                             style: BrandTypography.p1Mob,
//                           ),
//                         if (trimmedDescription != null && trimmedDescription.isNotEmpty) ...[
//                           SizedBox(height: AppSpacing.spacing2),
//                           Text(
//                             trimmedDescription,
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                             style: BrandTypography.p5Mob.copyWith(
//                               color: BrandColors.grey600,
//                             ),
//                           ),
//                         ],
//                         if (trimmedDomain != null && trimmedDomain.isNotEmpty) ...[
//                           SizedBox(height: AppSpacing.spacing2),
//                           Text(
//                             trimmedDomain,
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                             style: BrandTypography.p5Mob.copyWith(
//                               color: BrandColors.grey600,
//                             ),
//                           ),
//                         ],
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: BubbleChrome.messagePadding,
//             child: Align(
//               alignment: Alignment.centerLeft,
//               child: GestureDetector(
//                 onTap: onLinkTap,
//                 child: Text(
//                   url,
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                   style: BrandTypography.p1Mob.copyWith(
//                     color: BrandColors.brandSecondaryLight,
//                     decoration: TextDecoration.underline,
//                     decorationColor: BrandColors.brandSecondaryLight,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           SizedBox(height: AppSpacing.spacing4),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spacing4),
//             child: BubbleMetaRow(
//               timeLabel: timeLabel,
//               direction: direction,
//               status: status,
//               showFailedLabel: showFailedLabel,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
