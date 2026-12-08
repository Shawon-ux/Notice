import 'package:material_ui/material_ui.dart';

import 'app_palette.dart';
import 'app_spacing.dart';
import 'notice_colors.dart';

/// Builds the light and dark [ThemeData] from the brief's palette.
abstract final class AppTheme {
  static const AppSpacing _spacing = AppSpacing();

  static ThemeData light() {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppPalette.primary,
          brightness: Brightness.light,
        ).copyWith(
          primary: AppPalette.primary,
          onPrimary: Colors.white,
          primaryContainer: AppPalette.primarySoft,
          onPrimaryContainer: AppPalette.ink,
          surface: Colors.white,
          onSurface: AppPalette.ink,
          error: AppPalette.alert,
          inverseSurface: AppPalette.ink,
        );
    return _build(
      scheme,
      const NoticeColors(
        unreadAccent: AppPalette.primary,
        iconTileBackground: AppPalette.primarySoft,
        skeleton: Color(0xFFDDE3EC),
        errorTint: Color(0xFFFBE4E1),
        emptyTint: Color(0xFFD5EEF4),
        readOpacity: 0.55,
      ),
    );
  }

  static ThemeData dark() {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppPalette.primary,
          brightness: Brightness.dark,
        ).copyWith(
          primary: const Color(0xFF38BDF8),
          onPrimary: AppPalette.ink,
          primaryContainer: const Color(0xFF123744),
          onPrimaryContainer: AppPalette.primarySoft,
          surface: AppPalette.ink,
          onSurface: const Color(0xFFE6EEF2),
          error: const Color(0xFFFF6B70),
          inverseSurface: AppPalette.primarySoft,
        );
    return _build(
      scheme,
      const NoticeColors(
        unreadAccent: Color(0xFF38BDF8),
        iconTileBackground: Color(0xFF173F4D),
        skeleton: Color(0xFF233B47),
        errorTint: Color(0xFF4A2326),
        emptyTint: Color(0xFF173F4D),
        readOpacity: 0.5,
      ),
    );
  }

  static ThemeData _build(ColorScheme scheme, NoticeColors noticeColors) {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
    );
    final cardBorder = scheme.outlineVariant;
    return base.copyWith(
      extensions: <ThemeExtension<dynamic>>[_spacing, noticeColors],
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: base.textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
          color: scheme.onSurface,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: scheme.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_spacing.radiusMd),
          side: BorderSide(color: cardBorder),
        ),
      ),
      chipTheme: base.chipTheme.copyWith(
        shape: const StadiumBorder(),
        showCheckmark: false,
        selectedColor: scheme.primary,
        secondarySelectedColor: scheme.primary,
        labelStyle: base.textTheme.labelLarge,
        secondaryLabelStyle: base.textTheme.labelLarge?.copyWith(
          color: scheme.onPrimary,
        ),
        side: BorderSide(color: scheme.outline),
        padding: EdgeInsets.symmetric(horizontal: _spacing.xs),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: base.textTheme.bodyMedium?.copyWith(
          color: scheme.onInverseSurface,
        ),
        actionTextColor: scheme.inversePrimary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_spacing.radiusSm),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: const StadiumBorder(),
          padding: EdgeInsets.symmetric(
            horizontal: _spacing.xl,
            vertical: _spacing.sm,
          ),
        ),
      ),
    );
  }
}

/// Short-hands so widgets can write `context.spacing.md`.
extension ThemeContextX on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get textStyles => Theme.of(this).textTheme;
  AppSpacing get spacing => Theme.of(this).extension<AppSpacing>()!;
  NoticeColors get noticeColors => Theme.of(this).extension<NoticeColors>()!;
}
