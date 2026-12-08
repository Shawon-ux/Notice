import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';

/// Card-shaped placeholders with a soft shimmer, shown while notices load.
class NoticeListSkeleton extends StatefulWidget {
  const NoticeListSkeleton({this.itemCount = 6, super.key});

  final int itemCount;

  @override
  State<NoticeListSkeleton> createState() => _NoticeListSkeletonState();
}

class _NoticeListSkeletonState extends State<NoticeListSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _shimmer = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..repeat();

  @override
  void dispose() {
    _shimmer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final base = context.noticeColors.skeleton;
    final highlight = Color.alphaBlend(
      context.colors.surface.withValues(alpha: 0.6),
      base,
    );
    return Semantics(
      label: 'states.loading'.tr(),
      liveRegion: true,
      child: ExcludeSemantics(
        child: AnimatedBuilder(
          animation: _shimmer,
          builder: (context, child) {
            // A bright band sweeps left to right across every block.
            final t = _shimmer.value * 3 - 1;
            return ShaderMask(
              blendMode: BlendMode.srcATop,
              shaderCallback: (bounds) => LinearGradient(
                begin: Alignment(t - 1, -0.3),
                end: Alignment(t + 1, 0.3),
                colors: [base, highlight, base],
                stops: const [0.35, 0.5, 0.65],
              ).createShader(bounds),
              child: child,
            );
          },
          child: ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.all(spacing.lg),
            itemCount: widget.itemCount,
            separatorBuilder: (_, _) => SizedBox(height: spacing.md),
            itemBuilder: (context, index) => _SkeletonCard(
              // Vary line lengths so it looks like real content.
              titleWidth: const [0.85, 0.6, 0.75, 0.5, 0.7, 0.65][index % 6],
            ),
          ),
        ),
      ),
    );
  }
}

class _SkeletonCard extends StatelessWidget {
  const _SkeletonCard({required this.titleWidth});

  final double titleWidth;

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

    return Container(
      padding: EdgeInsets.all(spacing.md),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(spacing.radiusMd),
        border: Border.all(color: context.colors.outlineVariant),
      ),
      child: Row(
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
                bar(titleWidth, spacing.md + spacing.xxs),
                SizedBox(height: spacing.sm),
                bar(0.4, spacing.sm + spacing.xxs),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
