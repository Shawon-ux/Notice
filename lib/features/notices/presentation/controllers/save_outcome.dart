/// Result of an optimistic save, so the screen knows whether to show the
/// "couldn't save" snackbar.
enum SaveOutcome {
  /// Saved on the server.
  saved,

  /// Nothing to do: already in that state, or a save for it is in flight
  /// (this is the double-tap guard).
  skipped,

  /// The server refused; the change was rolled back.
  failed,
}
