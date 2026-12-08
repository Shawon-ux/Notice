import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';

/// Swipe either way to mark a notice read or unread. The card never leaves
/// the list: the swipe springs back and the state change shows on the card.
class SwipeToToggleRead extends StatelessWidget {
  const SwipeToToggleRead({
    required this.noticeId,
    required this.isRead,
    required this.onSwipe,
    required this.child,
    super.key,
  });

  final String noticeId;
  final bool isRead;
  final VoidCallback onSwipe;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey('swipe-$noticeId'),
      confirmDismiss: (_) async {
        onSwipe();
        return false;
      },
      background: _SwipeBackground(isRead: isRead, alignStart: true),
      secondaryBackground: _SwipeBackground(isRead: isRead, alignStart: false),
      child: child,
    );
  }
}

class _SwipeBackground extends StatelessWidget {
  const _SwipeBackground({required this.isRead, required this.alignStart});

  final bool isRead;
  final bool alignStart;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final colors = context.colors;
    final label = isRead ? 'swipe.markUnread'.tr() : 'swipe.markRead'.tr();
    final icon = isRead
        ? Icons.mark_email_unread_outlined
        : Icons.mark_email_read_outlined;
    final content = [
      Icon(icon, color: colors.onPrimaryContainer),
      SizedBox(width: spacing.sm),
      Text(
        label,
        style: context.textStyles.labelLarge?.copyWith(
          color: colors.onPrimaryContainer,
        ),
      ),
    ];
    return Container(
      padding: EdgeInsets.symmetric(horizontal: spacing.lg),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(spacing.radiusMd),
      ),
      child: Row(
        mainAxisAlignment: alignStart
            ? MainAxisAlignment.start
            : MainAxisAlignment.end,
        children: alignStart ? content : content.reversed.toList(),
      ),
    );
  }
}
