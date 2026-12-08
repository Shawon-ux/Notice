import 'package:material_ui/material_ui.dart';

/// Semantic colours for the notice board that the Material [ColorScheme]
/// has no slot for.
@immutable
class NoticeColors extends ThemeExtension<NoticeColors> {
  const NoticeColors({
    required this.unreadAccent,
    required this.iconTileBackground,
    required this.skeleton,
    required this.errorTint,
    required this.emptyTint,
    required this.readOpacity,
  });

  /// Bar, dot and "New" label on unread cards.
  final Color unreadAccent;

  /// Background of the category icon tile.
  final Color iconTileBackground;

  /// Placeholder blocks while loading.
  final Color skeleton;

  /// Soft circle behind the error-state icon.
  final Color errorTint;

  /// Soft circle behind the empty-state icon.
  final Color emptyTint;

  /// How much read notices fade back.
  final double readOpacity;

  @override
  NoticeColors copyWith({
    Color? unreadAccent,
    Color? iconTileBackground,
    Color? skeleton,
    Color? errorTint,
    Color? emptyTint,
    double? readOpacity,
  }) {
    return NoticeColors(
      unreadAccent: unreadAccent ?? this.unreadAccent,
      iconTileBackground: iconTileBackground ?? this.iconTileBackground,
      skeleton: skeleton ?? this.skeleton,
      errorTint: errorTint ?? this.errorTint,
      emptyTint: emptyTint ?? this.emptyTint,
      readOpacity: readOpacity ?? this.readOpacity,
    );
  }

  @override
  NoticeColors lerp(ThemeExtension<NoticeColors>? other, double t) {
    if (other is! NoticeColors) return this;
    return NoticeColors(
      unreadAccent: Color.lerp(unreadAccent, other.unreadAccent, t)!,
      iconTileBackground: Color.lerp(
        iconTileBackground,
        other.iconTileBackground,
        t,
      )!,
      skeleton: Color.lerp(skeleton, other.skeleton, t)!,
      errorTint: Color.lerp(errorTint, other.errorTint, t)!,
      emptyTint: Color.lerp(emptyTint, other.emptyTint, t)!,
      readOpacity: readOpacity + (other.readOpacity - readOpacity) * t,
    );
  }
}
