import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_recipient.dart';

/// Body for `POST /pyapi/commwiz/messages` (template send).
class SendShareMessageRequest {
  const SendShareMessageRequest({
    this.templateId,
    required this.prospectName,
    required this.prospectPhone,
    required this.consentConfirmed,
    this.recipientPhone,
    this.conversationId,
    this.sourceKey,
    this.mediaUrl,
    this.thumbnailUrl,
  });

  /// Sent for Add / phonebook. Omitted for recent conversations.
  final String? recipientPhone;

  /// Sent only when the contact was picked from recent conversations.
  final String? conversationId;

  /// Same share-config `source_key` as the templates API (`lms`, `manual`, …).
  final String? sourceKey;

  /// Omitted when templates are empty and `has_fallback` is true.
  final String? templateId;
  final String prospectName;
  final String prospectPhone;
  final bool consentConfirmed;
  final String? mediaUrl;
  final String? thumbnailUrl;

  /// Recent conversations → `conversation_id`, no top-level `recipient_phone`.
  /// Add new / phonebook → `recipient_phone`, no `conversation_id`.
  factory SendShareMessageRequest.fromRecipient(
      {required ShareRecipient? recipient,
      String? templateId,
      required bool consentConfirmed,
      String? sourceKey,
      String? mediaUrl,
      String? thumbnailUrl}) {
    final String phone = recipient?.phoneNumber.trim() ?? '';
    final String? conversationId = recipient?.id?.trim();
    final bool fromRecent = recipient?.source == ShareRecipientSource.recent;
    final bool hasConversationId = conversationId != null && conversationId.isNotEmpty;
    final bool useConversationId = fromRecent && hasConversationId;

    return SendShareMessageRequest(
      recipientPhone: useConversationId || phone.isEmpty ? null : phone,
      conversationId: useConversationId ? conversationId : null,
      templateId: templateId,
      prospectName: recipient?.name.trim() ?? '',
      prospectPhone: phone,
      consentConfirmed: consentConfirmed,
      sourceKey: sourceKey,
      mediaUrl: mediaUrl,
      thumbnailUrl: thumbnailUrl,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (recipientPhone != null && recipientPhone!.isNotEmpty) 'recipient_phone': recipientPhone,
      if (conversationId != null && conversationId!.isNotEmpty) 'conversation_id': conversationId,
      'type': 'template',
      'consent_confirmed': consentConfirmed,
      'source_key': sourceKey,
      'body': <String, dynamic>{
        if (templateId != null && templateId!.isNotEmpty) 'template_id': templateId,
        'prospect_data': <String, dynamic>{
          'prospect_name': prospectName,
          'prospect_phone': prospectPhone,
        },
        if (mediaUrl != null && mediaUrl!.isNotEmpty) 'media_url': mediaUrl,
        if (thumbnailUrl != null && thumbnailUrl!.isNotEmpty) 'thumbnail_url': thumbnailUrl,
      },
    };
  }
}
