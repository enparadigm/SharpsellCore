import 'package:sharpsell/smartsell/features/commwiz/models/network/conversations_response.dart';

/// One row in the search results' **Chats** section.
///
/// The API splits contact matches across two lists — `conversations` (existing
/// threads) and `recipients` (contacts the seller has never messaged) — but the
/// design shows a single "Chats" section, and both render identically as name +
/// phone. They are merged in [fromSearchResults].
///
/// [conversationId] is null for a recipient, which is what distinguishes
/// "open this thread" from "start a new one".
class ChatMatch {
  const ChatMatch({
    required this.id,
    required this.name,
    this.phoneNumber,
    this.conversationId,
  });

  /// Stable list key. The conversation id where there is one, else the phone.
  final String id;

  final String name;
  final String? phoneNumber;

  /// Null when this is a contact with no conversation yet.
  final String? conversationId;

  bool get hasConversation => conversationId != null;

  factory ChatMatch.fromConversation(ConversationDto conversation) {
    return ChatMatch(
      id: conversation.conversationId ??
          conversation.displayPhoneNumber ??
          conversation.recipientName ??
          '',
      name: conversation.recipientName ?? conversation.displayPhoneNumber ?? '',
      phoneNumber: conversation.displayPhoneNumber,
      conversationId: conversation.conversationId,
    );
  }

  factory ChatMatch.fromRecipient(RecipientMatchDto recipient) {
    return ChatMatch(
      id: recipient.conversationId ??
          recipient.recipientPhoneNumber ??
          recipient.recipientName ??
          '',
      name: recipient.recipientName ?? recipient.displayPhoneNumber ?? '',
      phoneNumber: recipient.displayPhoneNumber,
      // `recipients[]` now carries this, so a contact match opens its thread
      // directly instead of dead-ending.
      conversationId: recipient.conversationId,
    );
  }

  /// Rows for the search results' **Chats** section.
  ///
  /// `recipients` is every contact whose **name or number** matched, including
  /// people the seller has never messaged. `conversations` is a superset — it
  /// also includes threads that matched only because a message body hit, so
  /// those parents can be joined to [messageHits].
  ///
  /// Number search is the gap: the server puts matching threads in
  /// `conversations` and may only put a subset (or contacts-without-threads)
  /// in `recipients`. Using `recipients` alone then hides existing chats.
  ///
  /// A conversation is kept unless it is a **message-hit-only** parent: its id
  /// is in [messageHits], it is not in [recipients], and neither its name nor
  /// its phone matches [query]. Recipients whose thread is already listed are
  /// skipped so existing chats keep the richer [ConversationDto] data.
  static List<ChatMatch> fromSearchResults({
    required List<ConversationDto> conversations,
    required List<RecipientMatchDto> recipients,
    required List<MessageHitDto> messageHits,
    required String query,
  }) {
    final Set<String> messageHitConversationIds = messageHits
        .map((MessageHitDto hit) => hit.conversationId)
        .whereType<String>()
        .where((String id) => id.isNotEmpty)
        .toSet();
    final Set<String> recipientConversationIds = recipients
        .map((RecipientMatchDto recipient) => recipient.conversationId)
        .whereType<String>()
        .where((String id) => id.isNotEmpty)
        .toSet();

    final Set<String> seenConversationIds = <String>{};
    final List<ChatMatch> matches = <ChatMatch>[];

    for (final ConversationDto conversation in conversations) {
      final String? id = conversation.conversationId;
      final bool listedAsRecipient =
          id != null && recipientConversationIds.contains(id);
      final bool listedAsMessageHit =
          id != null && messageHitConversationIds.contains(id);
      final bool isMessageHitOnly = listedAsMessageHit &&
          !listedAsRecipient &&
          !matchesContactQuery(conversation, query);
      if (isMessageHitOnly) continue;

      matches.add(ChatMatch.fromConversation(conversation));
      if (id != null && id.isNotEmpty) seenConversationIds.add(id);
    }

    for (final RecipientMatchDto recipient in recipients) {
      final String? id = recipient.conversationId;
      if (id != null && id.isNotEmpty && seenConversationIds.contains(id)) {
        continue;
      }
      matches.add(ChatMatch.fromRecipient(recipient));
    }

    return List<ChatMatch>.unmodifiable(matches);
  }

  /// Whether this thread's **contact** (name or number) matches [query].
  ///
  /// Digit-only comparison covers formatted numbers (`+91 **********`)
  /// against a query typed as `**********`.
  static bool matchesContactQuery(
    ConversationDto conversation,
    String query,
  ) {
    final String needle = query.trim().toLowerCase();
    if (needle.isEmpty) return false;

    final String name = (conversation.recipientName ?? '').toLowerCase();
    if (name.contains(needle)) return true;

    return _phoneContains(conversation.phoneNumber, needle) ||
        _phoneContains(conversation.phoneNumberMasked, needle) ||
        _phoneContains(conversation.displayPhoneNumber, needle);
  }

  static bool _phoneContains(String? phone, String needle) {
    if (phone == null || phone.isEmpty) return false;
    if (phone.toLowerCase().contains(needle)) return true;

    final String needleDigits = needle.replaceAll(RegExp(r'\D'), '');
    if (needleDigits.isEmpty) return false;
    final String phoneDigits = phone.replaceAll(RegExp(r'\D'), '');
    return phoneDigits.contains(needleDigits);
  }
}
