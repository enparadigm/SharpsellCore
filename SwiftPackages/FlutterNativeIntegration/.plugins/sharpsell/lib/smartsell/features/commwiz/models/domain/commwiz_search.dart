/// Minimum-length rule for Commwiz's **server-backed** searches.
///
/// Used by the conversation list and the Select Recipient picker. Deliberately
/// **not** applied to in-chat search: that one matches against a thread already
/// held in memory, so there is no request to spare and no reason to make the
/// seller type four characters before anything happens.
class CommwizSearch {
  const CommwizSearch._();

  /// Shortest query that is allowed to reach the API.
  ///
  /// Applies to names too, not just message bodies: a 1–3 character name
  /// fragment matches most of the address book, so the response is noise the
  /// seller has to scroll past rather than a useful shortlist.
  static const int minQueryLength = 4;

  /// Shown in place of results while the query is too short.
  static const String tooShortMessage = 'Type at least $minQueryLength characters to search';

  /// True when something was typed but it is not yet long enough to run.
  ///
  /// An **empty** query is not "too short" — it means "not searching", which is
  /// a different state showing the unfiltered list.
  static bool isTooShort(String? raw) {
    final String query = (raw ?? '').trim();
    return query.isNotEmpty && query.length < minQueryLength;
  }

  /// True when the query is long enough to send to the API or match against.
  static bool isRunnable(String? raw) => (raw ?? '').trim().length >= minQueryLength;
}
