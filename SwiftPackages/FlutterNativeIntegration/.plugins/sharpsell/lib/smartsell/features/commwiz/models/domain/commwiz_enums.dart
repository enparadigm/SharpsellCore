/// Shared Commwiz enums.
///
/// Every `fromApi` here falls back to an `unknown` member rather than throwing.
/// The backend adds WABA message types and conversation statuses independently
/// of app releases, so an unrecognised string must degrade to a fallback UI —
/// never break parsing of the whole list.

/// Filter chips on the conversation list. Maps to the `kind` query parameter of
/// `GET commwiz/conversations`.
///
/// The `All` tab must **omit** the parameter — [queryValue] is null for
/// [ConversationKind.all] and Retrofit drops null query params.
enum ConversationKind {
  all(null, 'All'),
  unread('Unread', 'Unread'),

  /// Supported by the API but **not shown in the current design** — the chip row
  /// is All / Unread / Opted Out only. Kept so the `kind` values stay complete;
  /// add it to [visible] if the design brings the chip back.
  blocked('Blocked', 'Blocked'),

  optedOut('Opted Out', 'Opted Out');

  const ConversationKind(this.queryValue, this.label);

  /// Value sent as `kind`. Null means "do not send the parameter".
  final String? queryValue;

  /// Chip label.
  final String label;

  /// Chips rendered on the conversation list, in design order.
  static const List<ConversationKind> visible = [
    ConversationKind.all,
    ConversationKind.unread,
    ConversationKind.optedOut,
  ];
}

/// Lifecycle state of a conversation, from `conversations[].status`.
///
/// The contract documents `BLOCKED | OPTED-OUT | WABA_NUMBER_CHANGED` but the
/// sample payload returns `Open`, so casing and separators are normalised
/// before matching.
enum ConversationStatus {
  open,
  blocked,
  optedOut,
  wabaNumberChanged,
  unknown;

  static ConversationStatus fromApi(String? value) {
    switch (_normalise(value)) {
      case 'OPEN':
        return ConversationStatus.open;
      case 'BLOCKED':
        return ConversationStatus.blocked;
      case 'OPTED_OUT':
        return ConversationStatus.optedOut;
      case 'WABA_NUMBER_CHANGED':
        return ConversationStatus.wabaNumberChanged;
      default:
        return ConversationStatus.unknown;
    }
  }

  /// The recipient's number changed; the conversation's `next_conversation_id`
  /// points at the thread that replaced this one.
  bool get isSuperseded => this == ConversationStatus.wabaNumberChanged;
}

/// WABA message type, from `message_type`. Drives which bubble the chat view
/// renders and which preview the list row shows.
enum CommwizMessageType {
  text,
  image,
  gif,
  video,
  audio,
  voiceNote,
  document,
  contacts,
  location,
  sticker,
  template,
  button,
  unsupported,
  unknown;

  static CommwizMessageType fromApi(String? value) {
    switch (_normalise(value)) {
      case 'TEXT':
        return CommwizMessageType.text;
      case 'IMAGE':
        return CommwizMessageType.image;
      case 'GIF':
        return CommwizMessageType.gif;
      case 'VIDEO':
        return CommwizMessageType.video;
      case 'AUDIO':
        return CommwizMessageType.audio;
      case 'VOICE_NOTE':
        return CommwizMessageType.voiceNote;
      case 'DOCUMENT':
        return CommwizMessageType.document;
      case 'CONTACTS':
        return CommwizMessageType.contacts;
      case 'LOCATION':
        return CommwizMessageType.location;
      case 'STICKER':
        return CommwizMessageType.sticker;
      case 'TEMPLATE':
        return CommwizMessageType.template;
      case 'BUTTON':
        return CommwizMessageType.button;
      case 'UNSUPPORTED':
        return CommwizMessageType.unsupported;
      default:
        return CommwizMessageType.unknown;
    }
  }

  /// Types whose list preview is a filename/caption rather than body text.
  bool get isMedia => const {
        CommwizMessageType.image,
        CommwizMessageType.gif,
        CommwizMessageType.video,
        CommwizMessageType.audio,
        CommwizMessageType.voiceNote,
        CommwizMessageType.document,
        CommwizMessageType.sticker,
      }.contains(this);
}

/// Delivery state of a message, from `message_status` / `status`.
///
/// Inbound messages carry a null status; [CommwizMessageStatus.none] represents
/// that so callers never handle a nullable enum.
enum CommwizMessageStatus {
  none,
  queued,
  /// Accepted by Meta; same delivery-tick UI as [queued].
  metaAccepted,
  sent,
  delivered,
  read,
  failed,
  received;

  static CommwizMessageStatus fromApi(String? value) {
    switch (_normalise(value)) {
      case 'QUEUED':
        return CommwizMessageStatus.queued;
      case 'METAACCEPTED':
        return CommwizMessageStatus.metaAccepted;
      case 'SENT':
        return CommwizMessageStatus.sent;
      case 'DELIVERED':
        return CommwizMessageStatus.delivered;
      case 'READ':
        return CommwizMessageStatus.read;
      case 'FAILED':
        return CommwizMessageStatus.failed;
      case 'RECEIVED':
        return CommwizMessageStatus.received;
      default:
        return CommwizMessageStatus.none;
    }
  }

  /// Whether a delivery tick should be drawn. Inbound rows show none.
  bool get hasTick => this != CommwizMessageStatus.none && this != CommwizMessageStatus.received;
}

/// Delivery state of an attachment, from `media_status` / `media_thumbnail_status`.
///
/// Media is fetched asynchronously after a message arrives, so a bubble is
/// often rendered before its attachment exists. `pending` must show a
/// placeholder rather than a broken image.
enum CommwizMediaStatus {
  /// Not a media message.
  none,

  /// Still being fetched server-side; [MessageDto.mediaUrl] is null.
  pending,
  ready,
  failed,
  unknown;

  static CommwizMediaStatus fromApi(String? value) {
    switch (_normalise(value)) {
      case 'NONE':
        return CommwizMediaStatus.none;
      case 'PENDING':
        return CommwizMediaStatus.pending;
      case 'READY':
        return CommwizMediaStatus.ready;
      case 'FAILED':
        return CommwizMediaStatus.failed;
      default:
        return CommwizMediaStatus.unknown;
    }
  }

  bool get isReady => this == CommwizMediaStatus.ready;
}

/// Which side of the thread a message sits on.
enum CommwizDirection {
  inbound,
  outbound;

  static CommwizDirection fromApi(String? value) =>
      _normalise(value) == 'OUTBOUND' ? CommwizDirection.outbound : CommwizDirection.inbound;

  bool get isOutbound => this == CommwizDirection.outbound;
}

/// Consent level on a recipient / company share config.
///
/// API wire values:
/// | Level | Name             |
/// | ----: | ---------------- |
/// |    -1 | Withdrawn        |
/// |     0 | Not set          |
/// |     1 | Implicit         |
/// |     2 | Seller-confirmed |
/// |     3 | Explicit         |
/// Level	Name	How it's reached
/// 0	Not set	Default, no consent basis yet
/// 1	Implicit -	Seller sends the recipient's first message
/// 2	Seller-confirmed -	Seller ticks "I confirm I have consent"
/// 3	Explicit	-Recipient sends any genuine reply (not "STOP") — permanent, exempt from resets
/// -1	 - Withdrawn	Recipient replies STOP, or Meta blocks the number/conversation — permanent, overrides everything
enum ConsentLevel {
  withdrawn(-1,
      'Withdrawn'), //https://www.figma.com/design/2KjUNwbLx129txZDqM5Jtg/Commwiz---App?node-id=3528-35397&m=dev
  notSet(0, 'Not set'),
  implicit(1, 'Implicit'),
  sellerConfirmed(2, 'Seller-confirmed'),
  explicit(3, 'Explicit');

// when the setting is L2 and user consent is 0 or 1 then consent checkbox
// When setting is L3 then if the user consent is 2,1,0 then the consent template should go
  const ConsentLevel(this.value, this.label);

  /// Integer sent/received by the API (`recipient_consent_level`).
  final int value;

  /// Human-readable name for UI / debugging.
  final String label;

  /// Legacy alias for [withdrawn.value]. Prefer [withdrawn].
  static const int optedOut = -1;

  /// Legacy alias for [notSet.value]. Prefer [notSet].
  static const int none = 0;

  /// Maps an API int to [ConsentLevel], or `null` when unknown / missing.
  static ConsentLevel? fromApi(int? level) {
    if (level == null) return null;
    for (final ConsentLevel item in ConsentLevel.values) {
      if (item.value == level) return item;
    }
    return null;
  }

  /// Same as [fromApi], falling back to [notSet] for null/unknown values.
  static ConsentLevel fromApiOrNotSet(int? level) => fromApi(level) ?? ConsentLevel.notSet;

  static bool isOptedOut(int? level) => level == withdrawn.value;

  bool get isWithdrawn => this == ConsentLevel.withdrawn;

  bool get isGranted =>
      this == ConsentLevel.implicit ||
      this == ConsentLevel.sellerConfirmed ||
      this == ConsentLevel.explicit;
}

/// Uppercases and collapses `-`/space to `_` so `Opted Out`, `OPTED-OUT` and
/// `opted_out` all match.
String _normalise(String? value) {
  if (value == null) return '';
  return value.trim().toUpperCase().replaceAll(RegExp(r'[\s-]+'), '_');
}
