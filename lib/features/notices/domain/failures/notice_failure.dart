/// Errors the notices feature can surface. The UI turns these into friendly,
/// translated messages; raw exception text is never shown to the student.
sealed class NoticeFailure implements Exception {
  const NoticeFailure();
}

/// No connection, or the request timed out.
final class NoticeNetworkFailure extends NoticeFailure {
  const NoticeNetworkFailure();
}

/// The server answered, but not with success.
final class NoticeServerFailure extends NoticeFailure {
  const NoticeServerFailure(this.statusCode);
  final int? statusCode;
}

/// Anything else, for example a response we could not parse.
final class NoticeUnknownFailure extends NoticeFailure {
  const NoticeUnknownFailure(this.cause);
  final Object cause;
}
