import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';

/// Shows one short message at a time, with an optional leading [icon] and an
/// action such as Retry or Undo. Earlier messages are replaced, not queued,
/// so they never pile up.
void showFeedbackSnackBar(
  BuildContext context, {
  required String message,
  IconData? icon,
  String? actionLabel,
  VoidCallback? onAction,
}) {
  final colors = context.colors;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Row(
          children: [
            if (icon != null) ...[
              Icon(icon, size: 20, color: colors.onInverseSurface),
              SizedBox(width: context.spacing.md),
            ],
            Expanded(child: Text(message)),
          ],
        ),
        duration: const Duration(seconds: 5),
        // Close by itself even with an action, so it never blocks the list.
        persist: false,
        action: actionLabel == null || onAction == null
            ? null
            : SnackBarAction(label: actionLabel, onPressed: onAction),
      ),
    );
}
