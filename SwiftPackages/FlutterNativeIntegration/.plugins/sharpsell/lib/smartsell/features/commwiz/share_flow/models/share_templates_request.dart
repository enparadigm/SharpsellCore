import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_recipient.dart';

/// Body for `POST /pyapi/commwiz/share/templates`.
class ShareTemplatesRequest {
  const ShareTemplatesRequest({
    required this.recipientName,
    required this.consentConfirmed,
    required this.pluginName,
    required this.contentType,
    required this.contentTypeUrl,
    this.recipientPhone,
    this.conversationId,
    this.sourceKey,
  });

  /// Actual recipient number. Sent for Add / phonebook. Omitted for recent
  /// conversations (those use [conversationId] instead).
  final String? recipientPhone;

  /// Recent-conversations `conversation_id`. Sent only when the contact was
  /// picked from recent conversations.
  final String? conversationId;

  final String recipientName;
  final bool consentConfirmed;
  final String? sourceKey;
  final String pluginName;
  final CommwizShareContentType contentType;
  final String contentTypeUrl;

  /// Builds the templates payload from the selected recipient.
  ///
  /// Recent conversations → `conversation_id`, no `recipient_phone`.
  /// Add new / phonebook → `recipient_phone`, no `conversation_id`.
  factory ShareTemplatesRequest.fromRecipient({
    required ShareRecipient? recipient,
    required bool consentConfirmed,
    required String pluginName,
    required CommwizShareContentType contentType,
    required String contentTypeUrl,
    String? sourceKey,
  }) {
    final String phone = recipient?.phoneNumber.trim() ?? '';
    final String? conversationId = recipient?.id?.trim();
    final bool fromRecent = recipient?.source == ShareRecipientSource.recent;
    final bool hasConversationId = conversationId != null && conversationId.isNotEmpty;
    final bool useConversationId = fromRecent && hasConversationId;

    return ShareTemplatesRequest(
      recipientPhone: useConversationId || phone.isEmpty ? null : phone,
      conversationId: useConversationId ? conversationId : null,
      recipientName: recipient?.name.trim() ?? '',
      consentConfirmed: consentConfirmed,
      sourceKey: sourceKey,
      pluginName: pluginName,
      contentType: contentType,
      contentTypeUrl: contentTypeUrl,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (recipientPhone != null && recipientPhone!.isNotEmpty) 'recipient_phone': recipientPhone,
      if (conversationId != null && conversationId!.isNotEmpty) 'conversation_id': conversationId,
      'recipient_name': recipientName,
      'consent_confirmed': consentConfirmed,
      'source_key': sourceKey,
      'plugin_name': pluginName,
      'content_type': CommwizShareContent.templatesApiType(
        contentType: contentType,
        contentTypeUrl: contentTypeUrl,
      ).apiValue,
      'content_type_url': contentTypeUrl,
    };
  }
}
