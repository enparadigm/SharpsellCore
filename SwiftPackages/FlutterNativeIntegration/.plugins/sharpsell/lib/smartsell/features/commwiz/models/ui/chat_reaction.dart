import 'package:flutter/foundation.dart';

/// One reactor's emoji reaction on a chat message (max 2 per message in UI).
@immutable
class ChatReaction {
  const ChatReaction({
    required this.emoji,
    required this.reactorName,
    required this.timeLabel,
    this.isMine = false,
  });

  final String emoji;

  /// Exact display name for the reactions sheet row title.
  final String reactorName;

  /// Display time for the sheet (e.g. `10:18 AM`).
  final String timeLabel;

  /// When true, sheet shows "Your reaction" and a Remove action.
  final bool isMine;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ChatReaction &&
        other.emoji == emoji &&
        other.reactorName == reactorName &&
        other.timeLabel == timeLabel &&
        other.isMine == isMine;
  }

  @override
  int get hashCode => Object.hash(emoji, reactorName, timeLabel, isMine);
}
