import 'package:material_ui/material_ui.dart';

/// Brand colours from the design brief. Widgets never read these directly:
/// they go through [ColorScheme] or [NoticeColors] so light and dark mode
/// stay consistent.
abstract final class AppPalette {
  static const Color primary = Color(0xFF0891B2);
  static const Color primarySoft = Color(0xFFE6F6FA);
  static const Color ink = Color(0xFF0F2530);
  static const Color alert = Color(0xFFE5484D);
}
