import 'package:intl/intl.dart';

/// Formatting helpers shared by the conversation list rows.
///
/// All of these take an explicit [now] so they stay pure and testable — the
/// screen passes the view model's ticking clock rather than reading
/// `DateTime.now()` inside a build method.
class ConversationFormatters {
  const ConversationFormatters._();

  /// WABA free-form reply window. A seller may only send a free-form message
  /// within 24h of the recipient's last inbound message.
  static const Duration freeFormWindow = Duration(hours: 24);

  /// Initials for the avatar: one letter for a single-word name, first + last
  /// for a multi-word one (`Anika New Gr` → `AG`). Falls back to the phone
  /// number's last digit, then `?`, so the avatar is never blank.
  static String initials(String? name, {String? phoneNumber}) {
    final String trimmed = (name ?? '').trim();
    if (trimmed.isNotEmpty) {
      final List<String> words = trimmed
          .split(RegExp(r'\s+'))
          .where((String w) => w.isNotEmpty)
          .toList();
      if (words.length == 1) {
        return words.first.characters1();
      }
      return '${words.first.characters1()}${words.last.characters1()}';
    }

    final String phone = (phoneNumber ?? '').trim();
    if (phone.isNotEmpty) return phone.substring(phone.length - 1);
    return '?';
  }

  /// Row timestamp. Three formats, matching the design:
  /// today → `05:30 pm`, yesterday → `Yesterday`, older → `27/07/26`.
  static String timestamp(DateTime? value, {required DateTime now}) {
    if (value == null) return '';
    final DateTime local = value.toLocal();
    final DateTime day = DateTime(local.year, local.month, local.day);
    final DateTime today = DateTime(now.year, now.month, now.day);

    if (day == today) {
      return DateFormat('hh:mm a').format(local).toLowerCase();
    }
    if (day == today.subtract(const Duration(days: 1))) {
      return 'Yesterday';
    }
    return DateFormat('dd/MM/yy').format(local);
  }

  /// Trailing label on a search message hit.
  ///
  /// The design shows `Mon`, so recent hits use a weekday abbreviation rather
  /// than the list's clock time. Only that one sample exists — today and
  /// older-than-a-week are assumptions.
  static String dayLabel(DateTime? value, {required DateTime now}) {
    if (value == null) return '';
    final DateTime local = value.toLocal();
    final DateTime day = DateTime(local.year, local.month, local.day);
    final DateTime today = DateTime(now.year, now.month, now.day);

    if (day == today) return DateFormat('hh:mm a').format(local).toLowerCase();
    if (day == today.subtract(const Duration(days: 1))) return 'Yesterday';
    if (today.difference(day).inDays < 7) return DateFormat('EEE').format(local);
    return DateFormat('dd/MM/yy').format(local);
  }

  /// Time left in the free-form window, or null when it has closed or there is
  /// no inbound message to measure from.
  ///
  /// Note this is derived purely from [lastRecipientMessageAt]. The server's
  /// `is_free_form_window_open` remains the authority on *whether* the window
  /// is open (it measures from `freeform_window_started_from`, which is not
  /// always this timestamp) — this only drives how full the ring is drawn.
  static Duration? windowRemaining(
    DateTime? lastRecipientMessageAt, {
    required DateTime now,
  }) {
    if (lastRecipientMessageAt == null) return null;
    final Duration remaining =
        lastRecipientMessageAt.toLocal().add(freeFormWindow).difference(now);
    return remaining.isNegative ? null : remaining;
  }

  /// Ring label — `18h` down to `59m`, then `1m`.
  static String windowLabel(Duration remaining) {
    if (remaining.inHours >= 1) return '${remaining.inHours}h';
    final int minutes = remaining.inMinutes;
    return '${minutes < 1 ? 1 : minutes}m';
  }

  /// Fraction of the window still open, clamped to 0..1. Drives the arc sweep.
  static double windowFraction(Duration remaining) {
    final double fraction =
        remaining.inSeconds / freeFormWindow.inSeconds;
    return fraction.clamp(0.0, 1.0);
  }

  /// Unread badge text. The design caps the count at `99+`.
  static String unreadBadge(int count) => count > 99 ? '99+' : '$count';
}

extension _FirstLetter on String {
  /// First character, uppercased. Safe on an empty string.
  String characters1() => isEmpty ? '' : this[0].toUpperCase();
}
