import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/conversations_response.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Single-line preview of a thread's last message: optional delivery ticks,
/// optional message-type glyph, then the text.
///
/// Media messages come back with an empty `message` body — the filename is the
/// preview, and when that is also absent we fall back to a type label ("Photo",
/// "Location") as the design does.
class MessageTypePreview extends StatelessWidget {
  const MessageTypePreview({required this.lastMessage, super.key});

  final LastMessageDto? lastMessage;

  @override
  Widget build(BuildContext context) {
    final LastMessageDto? last = lastMessage;
    if (last == null) return const SizedBox.shrink();

    final CommwizMessageType type = last.messageType;
    final CommwizMessageStatus status = last.messageStatus;
    final IconData? typeIcon = _typeIcon(type);

    return Row(
      children: [
        if (status.hasTick) ...[
          _DeliveryTick(status: status),
           SizedBox(width: AppSpacing.spacing2),
        ],
        if (typeIcon != null) ...[
          Icon(typeIcon, size: 14, color: BrandColors.grey800),
          SizedBox(width: AppSpacing.spacing2),
        ],
        Expanded(
          child: Text(
            _previewText(last, type),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.theme.textTheme.paragraph3Dark.copyWith(
              color: BrandColors.grey600,
            ),
          ),
        ),
      ],
    );
  }

  String _previewText(LastMessageDto last, CommwizMessageType type) {
    // `location`, `contacts` and `button` send an object rather than text.
    switch (type) {
      case CommwizMessageType.button:
        final String? label = last.buttonText;
        if (label != null && label.trim().isNotEmpty) return label;
      case CommwizMessageType.location:
        final String? place = last.locationName;
        if (place != null && place.trim().isNotEmpty) return place;
      case CommwizMessageType.contacts:
        final String? contact = last.contactName;
        if (contact != null && contact.trim().isNotEmpty) return contact;
      default:
        break;
    }

    // Body text, or the caption for captioned media.
    final String? body = last.text;
    if (body != null && body.trim().isNotEmpty) return body;

    // Only documents preview by filename. The design shows a type label for
    // everything else — Frame A renders an uncaptioned image as "Photo", not
    // "photo.jpg".
    if (type == CommwizMessageType.document) {
      final String? filename = last.mediaFilename;
      if (filename != null && filename.trim().isNotEmpty) return filename;
    }

    return _typeLabel(type);
  }

  IconData? _typeIcon(CommwizMessageType type) {
    switch (type) {
      case CommwizMessageType.image:
        return Icons.photo_camera_outlined;
      case CommwizMessageType.video:
        return Icons.videocam_outlined;
      case CommwizMessageType.gif:
        return Icons.gif_box_outlined;
      case CommwizMessageType.audio:
      case CommwizMessageType.voiceNote:
        return Icons.mic_none;
      case CommwizMessageType.document:
        return Icons.insert_drive_file_outlined;
      case CommwizMessageType.location:
        return Icons.location_on_outlined;
      case CommwizMessageType.contacts:
        return Icons.person_outline;
      case CommwizMessageType.sticker:
        return Icons.emoji_emotions_outlined;
      case CommwizMessageType.template:
        return Icons.description_outlined;
      case CommwizMessageType.button:
        return Icons.smart_button_outlined;
      case CommwizMessageType.unsupported:
      case CommwizMessageType.unknown:
        return Icons.error_outline;
      case CommwizMessageType.text:
        return null;
    }
  }

  String _typeLabel(CommwizMessageType type) {
    switch (type) {
      case CommwizMessageType.image:
        return 'Photo';
      case CommwizMessageType.video:
        return 'Video';
      case CommwizMessageType.gif:
        return 'GIF';
      case CommwizMessageType.audio:
        return 'Audio';
      case CommwizMessageType.voiceNote:
        return 'Voice note';
      case CommwizMessageType.document:
        return 'Document';
      case CommwizMessageType.location:
        return 'Location';
      case CommwizMessageType.contacts:
        return 'Contact';
      case CommwizMessageType.sticker:
        return 'Sticker';
      case CommwizMessageType.template:
        return 'Template';
      case CommwizMessageType.button:
        return 'Button';
      case CommwizMessageType.unsupported:
      case CommwizMessageType.unknown:
        return 'Unsupported message type';
      case CommwizMessageType.text:
        return '';
    }
  }
}

class _DeliveryTick extends StatelessWidget {
  const _DeliveryTick({required this.status});

  final CommwizMessageStatus status;

  @override
  Widget build(BuildContext context) {
    late final IconData icon;
    late final Color color;

    switch (status) {
      case CommwizMessageStatus.queued:
      case CommwizMessageStatus.metaAccepted:
        icon = Icons.schedule;
        color = BrandColors.grey600;
      case CommwizMessageStatus.sent:
        icon = Icons.done;
        color = BrandColors.grey600;
      case CommwizMessageStatus.delivered:
        icon = Icons.done_all;
        color = BrandColors.grey600;
      case CommwizMessageStatus.read:
        icon = Icons.done_all;
        color = BrandColors.brandSecondaryLight;
      case CommwizMessageStatus.failed:
        icon = Icons.error_outline;
        color = BrandColors.grey600;
      case CommwizMessageStatus.none:
      case CommwizMessageStatus.received:
        return const SizedBox.shrink();
    }

    return Icon(icon, size: 14, color: color);
  }
}
