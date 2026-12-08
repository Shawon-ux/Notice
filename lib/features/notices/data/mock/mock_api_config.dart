/// Timing of the fake API. The brief asks for a 5 second load so the
/// skeletons can be checked; saves answer faster so the optimistic update
/// and rollback are easy to see.
abstract final class MockApiConfig {
  static const String baseUrl = 'https://mock.notice101.local';
  static const Duration loadDelay = Duration(seconds: 5);
  static const Duration saveDelay = Duration(milliseconds: 700);
  static const String seedAsset = 'assets/mock/notices.json';
}
