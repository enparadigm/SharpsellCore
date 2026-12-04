import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_recipient.dart';

/// Body for `POST /pyapi/commwiz/messages` (free-form text).
class SendShareTextRequest {
  const SendShareTextRequest({required this.message, this.conversationId, this.recipientPhone});

  final String? conversationId;
  final String? recipientPhone;
  final String message;

  factory SendShareTextRequest.fromShare({
    required ShareRecipient? recipient,
    String? conversationId,
    required String message,
  }) {
    final String? conv = (conversationId ?? recipient?.id)?.trim();
    final bool hasConv = conv != null && conv.isNotEmpty;
    final String phone = recipient?.phoneNumber.trim() ?? '';
    return SendShareTextRequest(
      conversationId: hasConv ? conv : null,
      recipientPhone: hasConv || phone.isEmpty ? null : phone,
      message: message,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'type': 'text',
      if (conversationId != null && conversationId!.isNotEmpty) 'conversation_id': conversationId,
      if (recipientPhone != null && recipientPhone!.isNotEmpty) 'recipient_phone': recipientPhone,
      'body': <String, dynamic>{'message': message},
    };
  }
}
