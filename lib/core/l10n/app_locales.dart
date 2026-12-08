import 'dart:ui';

/// Locales the app ships with. Text lives in `assets/translations`.
abstract final class AppLocales {
  static const Locale english = Locale('en');
  static const Locale bangla = Locale('bn');
  static const List<Locale> supported = [english, bangla];
  static const String path = 'assets/translations';
}
