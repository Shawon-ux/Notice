import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';

/// Gently pulsing placeholders shown while notices load.
class NoticeListSkeleton extends StatefulWidget {
  const NoticeListSkeleton({this.itemCount = 6, super.key});

  final int itemCount;

  @override
  State<NoticeListSkeleton> createState() => _NoticeListSkeletonState();
}

class _NoticeListSkeletonState extends State<NoticeListSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
    lowerBound: 0.45,
  )..repeat(reverse: true);

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return Semantics(
      label: 'states.loading'.tr(),
      liveRegion: true,
      child: ExcludeSemantics(
        child: FadeTransition(
          opacity: _pulse,
          child: ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.all(spacing.lg),
            itemCount: widget.itemCount,
            separatorBuilder: (_, _) => SizedBox(height: spacing.md),
            itemBuilder: (context, _) => const _SkeletonRow(),
          ),
        ),
      ),
    );
  }
}

class _SkeletonRow extends StatelessWidget {
  const _SkeletonRow();

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final color = context.noticeColors.skeleton;
    Widget bar(double widthFactor, double height) => FractionallySizedBox(
      widthFactor: widthFactor,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(spacing.radiusSm),
        ),
      ),
    );

    return Row(
      children: [
        Container(
          width: spacing.iconTile + spacing.xs,
          height: spacing.iconTile + spacing.xs,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(spacing.radiusMd),
          ),
        ),
        SizedBox(width: spacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              bar(1, spacing.md),
              SizedBox(height: spacing.sm),
              bar(0.55, spacing.md),
            ],
          ),
        ),
      ],
    );
  }
}
