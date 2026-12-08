import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../controllers/notice_view_state.dart';

/// The row of filter chips under the title.
class NoticeFilterBar extends StatelessWidget {
  const NoticeFilterBar({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final NoticeFilter selected;
  final ValueChanged<NoticeFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return Padding(
      padding: EdgeInsets.fromLTRB(spacing.lg, 0, spacing.lg, spacing.sm),
      child: Wrap(
        spacing: spacing.sm,
        runSpacing: spacing.sm,
        children: [
          for (final filter in NoticeFilter.values)
            ChoiceChip(
              label: Text('filters.${filter.name}'.tr()),
              selected: filter == selected,
              onSelected: (_) => onSelected(filter),
            ),
        ],
      ),
    );
  }
}
