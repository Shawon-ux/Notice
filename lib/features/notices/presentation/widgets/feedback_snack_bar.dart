import 'package:material_ui/material_ui.dart';

/// Shows one short message at a time, with an optional action such as Retry
/// or Undo. Earlier messages are replaced, not queued, so they never pile up.
void showFeedbackSnackBar(
  BuildContext context, {
  required String message,
  String? actionLabel,
  VoidCallback? onAction,
}) {
  final messenger = ScaffoldMessenger.of(context);
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 5),
        // Close by itself even with an action, so it never blocks the list.
        persist: false,
        action: actionLabel == null || onAction == null
            ? null
            : SnackBarAction(label: actionLabel, onPressed: onAction),
      ),
    );
}
