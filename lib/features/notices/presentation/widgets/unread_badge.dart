import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/localized_digits.dart';
import '../../../../core/theme/app_theme.dart';

/// Pill with the number of unread notices. Hidden when there are none.
class UnreadBadge extends StatelessWidget {
  const UnreadBadge({required this.count, super.key});

  final int count;

  @override
  Widget build(BuildContext context) {
    final lang = context.locale.languageCode;
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      transitionBuilder: (child, animation) =>
          ScaleTransition(scale: animation, child: child),
      child: count == 0
          ? const SizedBox.shrink(key: ValueKey('none'))
          : Semantics(
              key: const ValueKey('badge'),
              label: 'notices.unreadCount'.tr(
                args: [localizeDigits(count, lang)],
              ),
              excludeSemantics: true,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: context.spacing.sm,
                  vertical: context.spacing.xxs,
                ),
                decoration: BoxDecoration(
                  color: context.colors.primary,
                  borderRadius: BorderRadius.circular(context.spacing.radiusLg),
                ),
                child: Text(
                  localizeDigits(count, lang),
                  style: context.textStyles.labelMedium?.copyWith(
                    color: context.colors.onPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
    );
  }
}
