import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_enums.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/messages_response.dart';

/// Visual weight of the composer notice.
///
/// Figma's `Alerts` component ships two variants and they are not
/// interchangeable: [info] is the grey card, [error] the red one. Only a hard
/// refusal by the recipient gets [error] — an expired window is routine.
enum CommwizNoticeSeverity {
  /// `lightGrey` fill, `grey2` border, `info` glyph.
  info,

  /// `lightVermillion` fill, `vermillion` border, `warning_amber` glyph.
  error,
}

/// Why the composer is or isn't usable.
///
/// The blocked reasons are checked in **severity order**: a deleted recipient,
/// an opt-out, or a changed business number is permanent, so those win over the
/// 24h window, which is merely temporary. Getting that order wrong would tell
/// the seller to wait for a reply that can never arrive.
enum CommwizComposerState {
  /// Free-form window open — the input is live.
  enabled,

  /// `recipient_is_deleted` — permanent, nothing can be sent again.
  recipientDeleted,

  /// `status == OPTED_OUT` — the recipient refused messaging. The only state
  /// the design renders in red.
  optedOut,

  /// `status == WABA_NUMBER_CHANGED` — the thread is orphaned by our own number
  /// change. `next_conversation_id` points at its replacement, when there is
  /// one.
  businessNumberChanged,

  /// Window lapsed. Temporary: an inbound message reopens it, and a template
  /// can be sent meanwhile.
  windowClosed;

  /// Derives the state from a thread.
  ///
  /// [isWindowOpen] is passed in rather than read off [data] because the screen
  /// combines the server flag with a ticking clock — the window can lapse while
  /// the screen is open.
  static CommwizComposerState from(
    MessagesData? data, {
    required bool isWindowOpen,
  }) {
    if (data == null) return CommwizComposerState.windowClosed;
    if (data.recipientIsDeleted) return CommwizComposerState.recipientDeleted;

    final ConversationStatus status = ConversationStatus.fromApi(data.statusRaw);

    if (status == ConversationStatus.optedOut) {
      return CommwizComposerState.optedOut;
    }

    // A superseded thread is identified by `status`, which also carries a
    // `next_conversation_id`. An earlier draft read a `waba_number_changed`
    // boolean from the documented contract instead; the API never sends that
    // key, so it defaulted to false and these threads fell through to
    // [windowClosed] — telling the seller to wait for a reply on a conversation
    // that can never receive one.
    if (status.isSuperseded) {
      return CommwizComposerState.businessNumberChanged;
    }

    return isWindowOpen ? CommwizComposerState.enabled : CommwizComposerState.windowClosed;
  }

  bool get isEnabled => this == CommwizComposerState.enabled;

  /// Which `Alerts` variant renders this state.
  CommwizNoticeSeverity get severity => this == CommwizComposerState.optedOut
      ? CommwizNoticeSeverity.error
      : CommwizNoticeSeverity.info;

  /// Bold first line of the notice. Null when the input is shown instead.
  ///
  /// All copy below is verbatim from Figma — `4267:53657` (deleted),
  /// `4267:53620` (opted out), `4267:53926` (window closed), and
  /// `4267:53694` / `4267:53718` (business number changed).
  String? get title {
    switch (this) {
      case CommwizComposerState.enabled:
        return null;
      case CommwizComposerState.recipientDeleted:
        return 'Recipient Deleted.';
      case CommwizComposerState.optedOut:
        return 'Cannot send message.';
      case CommwizComposerState.businessNumberChanged:
        return 'Business number changed';
      case CommwizComposerState.windowClosed:
        return 'Direct typing unavailable right now';
    }
  }

  /// Explanatory second line.
  ///
  /// [hasNextConversation] only matters for [businessNumberChanged], which the
  /// design draws two ways: when the thread was superseded the seller is sent
  /// to its replacement via [linkLabel]; when it wasn't, they are told to start
  /// a fresh one instead. Both wordings are verbatim — note the deliberate
  /// "continue on this" / "continue this" difference between them.
  String? body({bool hasNextConversation = false}) {
    switch (this) {
      case CommwizComposerState.enabled:
        return null;
      case CommwizComposerState.recipientDeleted:
        return "This recipient has been deleted from your organization's "
            'records. You can no longer interact with them from here.';
      case CommwizComposerState.optedOut:
        return 'This recipient has opted out from receiving messages from '
            'your company.';
      case CommwizComposerState.businessNumberChanged:
        return hasNextConversation
            ? 'Your assigned WhatsApp business number has changed, you can no '
                'longer continue on this conversation.\nTo continue '
                'interacting with this recipient, go to the new conversation → '
            : 'Your assigned WhatsApp business number has changed, you can no '
                'longer continue this conversation. To continue interacting '
                'with this recipient, start a new conversation by sharing '
                'files from the app.';
      case CommwizComposerState.windowClosed:
        return 'Freeform messaging opens once the recipient replies. Until '
            'then, send a template message using the files in the app.';
    }
  }

  /// Tappable run appended to [body], or null when the notice is plain text.
  ///
  /// The trailing `→ ` is part of [body] so the arrow doesn't underline.
  String? linkLabel({bool hasNextConversation = false}) =>
      this == CommwizComposerState.businessNumberChanged && hasNextConversation
          ? 'View Conversation'
          : null;
}

/// Copy for the Recipient Detail alert when this thread replaced an earlier
/// one after a business-number change.
///
/// Not a [CommwizComposerState] — `from()` never returns this, so the composer
/// stays whatever it already was. Figma `4267:54014`.
class CommwizPreviousConversationNotice {
  CommwizPreviousConversationNotice._();

  static const String title = 'Previous conversation available';

  /// Trailing `→ ` is not part of [linkLabel], so the arrow is not underlined.
  static const String body =
      'This recipient has an earlier conversation from a different business '
      'number → ';

  static const String linkLabel = 'View Conversation';
}
