import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_recipient.dart';

/// Body for `POST /pyapi/commwiz/messages` (free-form media, no template).
class SendShareMediaRequest {
  const SendShareMediaRequest({
    required this.mediaType,
    required this.mediaUrl,
    required this.filename,
    this.caption = '',
    this.conversationId,
    this.recipientPhone,
  });

  final String? conversationId;
  final String? recipientPhone;
  final String mediaType;
  final String mediaUrl;
  final String filename;
  final String caption;

  factory SendShareMediaRequest.fromShare({
    required ShareRecipient? recipient,
    String? conversationId,
    required String mediaType,
    required String mediaUrl,
    required String filename,
    String caption = '',
  }) {
    final String? conv = (conversationId ?? recipient?.id)?.trim();
    final bool hasConv = conv != null && conv.isNotEmpty;
    final String phone = recipient?.phoneNumber.trim() ?? '';
    return SendShareMediaRequest(
      conversationId: hasConv ? conv : null,
      recipientPhone: hasConv || phone.isEmpty ? null : phone,
      mediaType: mediaType,
      mediaUrl: mediaUrl,
      filename: filename,
      caption: caption.trim(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'type': 'media',
      if (conversationId != null && conversationId!.isNotEmpty) 'conversation_id': conversationId,
      if (recipientPhone != null && recipientPhone!.isNotEmpty) 'recipient_phone': recipientPhone,
      'body': <String, dynamic>{
        'media_type': mediaType,
        'media_url': mediaUrl,
        'filename': filename,
        if (caption.isNotEmpty) 'caption': caption,
      },
    };
  }
}
