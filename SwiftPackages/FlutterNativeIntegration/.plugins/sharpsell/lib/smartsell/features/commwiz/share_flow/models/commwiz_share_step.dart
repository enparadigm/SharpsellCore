/// Steps hosted by the CommWiz share sheet / dialog.
enum CommwizShareStep {
  selectRecipient,

  /// Confirm existing recipient or add a new one (API decides which UI).
  recipientDetails,
  templates,
}
