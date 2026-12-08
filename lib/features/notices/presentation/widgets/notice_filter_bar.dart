import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/localized_digits.dart';
import '../../../../core/theme/app_theme.dart';
import '../controllers/notice_view_state.dart';
import 'category_visuals.dart';

/// A single scrollable row of filter chips under the title.
class NoticeFilterBar extends StatelessWidget {
  const NoticeFilterBar({
    required this.selected,
    required this.unreadCount,
    required this.onSelected,
    super.key,
  });

  final NoticeFilter selected;
  final int unreadCount;
  final ValueChanged<NoticeFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: spacing.lg),
        itemCount: NoticeFilter.values.length,
        separatorBuilder: (_, _) => SizedBox(width: spacing.sm),
        itemBuilder: (context, index) {
          final filter = NoticeFilter.values[index];
          return Center(
            child: _FilterChip(
              filter: filter,
              selected: filter == selected,
              count: filter == NoticeFilter.unread ? unreadCount : null,
              onSelected: () => onSelected(filter),
            ),
          );
        },
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.filter,
    required this.selected,
    required this.count,
    required this.onSelected,
  });

  final NoticeFilter filter;
  final bool selected;
  final int? count;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final spacing = context.spacing;
    final foreground = selected ? colors.onPrimary : colors.onSurfaceVariant;
    final category = filter.category;
    final count = this.count;

    return ChoiceChip(
      selected: selected,
      onSelected: (_) => onSelected(),
      avatar: category == null
          ? null
          : Icon(category.icon, size: 16, color: foreground),
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('filters.${filter.name}'.tr()),
          if (count != null && count > 0) ...[
            SizedBox(width: spacing.xs + spacing.xxs),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: EdgeInsets.symmetric(
                horizontal: spacing.xs + spacing.xxs,
              ),
              decoration: BoxDecoration(
                color: selected
                    ? colors.onPrimary.withValues(alpha: 0.25)
                    : colors.primary.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(spacing.radiusLg),
              ),
              child: Text(
                localizeDigits(count, context.locale.languageCode),
                style: context.textStyles.labelSmall?.copyWith(
                  color: selected ? colors.onPrimary : colors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
