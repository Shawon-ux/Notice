import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';

/// Centered icon, title and message, used for the empty, caught-up and
/// error states. It scrolls so pull to refresh still works on it.
class NoticeMessageView extends StatelessWidget {
  const NoticeMessageView({
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
    required this.title,
    required this.message,
    this.onRetry,
    super.key,
  });

  /// "No notices yet".
  factory NoticeMessageView.empty(BuildContext context) => NoticeMessageView(
    icon: Icons.campaign_outlined,
    iconBackground: context.noticeColors.emptyTint,
    iconColor: context.colors.primary,
    title: 'states.emptyTitle'.tr(),
    message: 'states.emptyMessage'.tr(),
  );

  /// "You're all caught up", for the Unread filter.
  factory NoticeMessageView.caughtUp(BuildContext context) => NoticeMessageView(
    icon: Icons.done_all,
    iconBackground: context.noticeColors.emptyTint,
    iconColor: context.colors.primary,
    title: 'states.caughtUpTitle'.tr(),
    message: 'states.caughtUpMessage'.tr(),
  );

  /// Nothing in the selected category.
  factory NoticeMessageView.emptyCategory(BuildContext context) =>
      NoticeMessageView(
        icon: Icons.inbox_outlined,
        iconBackground: context.noticeColors.emptyTint,
        iconColor: context.colors.primary,
        title: 'states.emptyCategoryTitle'.tr(),
        message: 'states.emptyCategoryMessage'.tr(),
      );

  /// "Couldn't load notices" with Retry.
  factory NoticeMessageView.error(
    BuildContext context, {
    required VoidCallback onRetry,
  }) => NoticeMessageView(
    icon: Icons.warning_amber_rounded,
    iconBackground: context.noticeColors.errorTint,
    iconColor: context.colors.onSurfaceVariant,
    title: 'states.errorTitle'.tr(),
    message: 'states.errorMessage'.tr(),
    onRetry: onRetry,
  );

  final IconData icon;
  final Color iconBackground;
  final Color iconColor;
  final String title;
  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final textStyles = context.textStyles;
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Center(
            child: Padding(
              padding: EdgeInsets.all(spacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.8, end: 1),
                    duration: const Duration(milliseconds: 420),
                    curve: Curves.easeOutBack,
                    builder: (context, scale, child) =>
                        Transform.scale(scale: scale, child: child),
                    child: Container(
                      width: 104,
                      height: 104,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: iconBackground.withValues(alpha: 0.45),
                      ),
                      alignment: Alignment.center,
                      child: Container(
                        width: 76,
                        height: 76,
                        decoration: BoxDecoration(
                          color: iconBackground,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(icon, size: 36, color: iconColor),
                      ),
                    ),
                  ),
                  SizedBox(height: spacing.lg),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: textStyles.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: spacing.xs),
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: textStyles.bodyMedium?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                  if (onRetry != null) ...[
                    SizedBox(height: spacing.lg),
                    FilledButton.icon(
                      onPressed: onRetry,
                      icon: const Icon(Icons.refresh, size: 18),
                      label: Text('states.retry'.tr()),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
