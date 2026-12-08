import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/notice.dart';
import '../formatters/relative_time.dart';
import 'category_visuals.dart';
import 'feedback_snack_bar.dart';

/// One notice. Tapping opens it in place to show the full text.
///
/// Unread is signalled in several ways so it never relies on colour alone:
/// a bold title, a "New" text label, a dot on the icon, an accent bar on
/// the left edge, and the screen-reader label. Read notices fade back.
class NoticeCard extends StatefulWidget {
  const NoticeCard({
    required this.notice,
    required this.expanded,
    required this.now,
    required this.onTap,
    super.key,
  });

  final Notice notice;
  final bool expanded;
  final DateTime now;
  final VoidCallback onTap;

  @override
  State<NoticeCard> createState() => _NoticeCardState();
}

class _NoticeCardState extends State<NoticeCard> {
  bool _pressed = false;

  static const Duration _motion = Duration(milliseconds: 240);

  void _setPressed(bool value) {
    if (_pressed != value) setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final notice = widget.notice;
    final expanded = widget.expanded;
    final spacing = context.spacing;
    final colors = context.colors;
    final noticeColors = context.noticeColors;
    final lang = context.locale.languageCode;
    final unread = !notice.isRead;
    final radius = BorderRadius.circular(spacing.radiusMd);

    final time = formatRelativeTime(
      notice.publishedAt,
      now: widget.now,
      languageCode: lang,
    );
    final meta = '$time · ${notice.category.label}';
    final title = notice.title(lang);

    final background = unread
        ? Color.alphaBlend(
            colors.primaryContainer.withValues(alpha: 0.35),
            colors.surface,
          )
        : colors.surface;

    return Semantics(
      button: true,
      expanded: expanded,
      label: [
        unread ? 'semantics.unread'.tr() : 'semantics.read'.tr(),
        title,
        meta,
      ].join(', '),
      hint: expanded ? 'semantics.close'.tr() : 'semantics.open'.tr(),
      excludeSemantics: !expanded,
      child: AnimatedScale(
        scale: _pressed ? 0.985 : 1,
        duration: const Duration(milliseconds: 120),
        child: AnimatedOpacity(
          duration: _motion,
          // Read notices fade back, but an open one is always fully legible.
          opacity: unread || expanded ? 1 : noticeColors.readOpacity,
          child: AnimatedContainer(
            duration: _motion,
            curve: Curves.easeOutCubic,
            decoration: BoxDecoration(
              color: background,
              borderRadius: radius,
              border: Border.all(
                color: expanded
                    ? colors.primary
                    : unread
                    ? colors.primary.withValues(alpha: 0.25)
                    : colors.outlineVariant,
                width: expanded ? 1.5 : 1,
              ),
              boxShadow: [
                if (unread || expanded)
                  BoxShadow(
                    color: colors.primary.withValues(
                      alpha: expanded ? 0.14 : 0.07,
                    ),
                    blurRadius: expanded ? 18 : 10,
                    offset: const Offset(0, 4),
                  ),
              ],
            ),
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(
                borderRadius: radius,
                onTap: widget.onTap,
                onTapDown: (_) => _setPressed(true),
                onTapUp: (_) => _setPressed(false),
                onTapCancel: () => _setPressed(false),
                child: ClipRRect(
                  borderRadius: radius,
                  child: IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AnimatedContainer(
                          duration: _motion,
                          width: unread ? spacing.xs : 0,
                          color: noticeColors.unreadAccent,
                        ),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.all(spacing.md),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _Header(
                                  notice: notice,
                                  title: title,
                                  meta: meta,
                                  unread: unread,
                                  expanded: expanded,
                                ),
                                AnimatedSize(
                                  duration: _motion,
                                  curve: Curves.easeOutCubic,
                                  alignment: Alignment.topCenter,
                                  child: expanded
                                      ? _Body(
                                          notice: notice,
                                          languageCode: lang,
                                        )
                                      : const SizedBox(width: double.infinity),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.notice,
    required this.title,
    required this.meta,
    required this.unread,
    required this.expanded,
  });

  final Notice notice;
  final String title;
  final String meta;
  final bool unread;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final colors = context.colors;
    final textStyles = context.textStyles;
    final accent = context.noticeColors.unreadAccent;
    return Row(
      children: [
        _IconTile(notice: notice, unread: unread),
        SizedBox(width: spacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: expanded ? null : 2,
                overflow: expanded ? null : TextOverflow.ellipsis,
                style: textStyles.titleSmall?.copyWith(
                  fontWeight: unread ? FontWeight.w700 : FontWeight.w500,
                  height: 1.3,
                ),
              ),
              SizedBox(height: spacing.xxs),
              Row(
                children: [
                  Icon(
                    Icons.schedule,
                    size: 13,
                    color: colors.onSurfaceVariant,
                  ),
                  SizedBox(width: spacing.xs),
                  Flexible(
                    child: Text(
                      meta,
                      overflow: TextOverflow.ellipsis,
                      style: textStyles.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                  if (notice.hasLink) ...[
                    SizedBox(width: spacing.xs),
                    Icon(
                      Icons.attach_file,
                      size: 13,
                      color: colors.onSurfaceVariant,
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
        SizedBox(width: spacing.sm),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: unread
                  ? Container(
                      key: const ValueKey('new'),
                      padding: EdgeInsets.symmetric(
                        horizontal: spacing.sm,
                        vertical: spacing.xxs,
                      ),
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(spacing.radiusLg),
                      ),
                      child: Text(
                        'notices.new'.tr(),
                        style: textStyles.labelMedium?.copyWith(
                          color: accent,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    )
                  : const SizedBox.shrink(key: ValueKey('read')),
            ),
            SizedBox(height: spacing.xxs),
            AnimatedRotation(
              turns: expanded ? 0.5 : 0,
              duration: const Duration(milliseconds: 240),
              curve: Curves.easeOutCubic,
              child: Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 20,
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Category icon, with a small dot in the corner while unread.
class _IconTile extends StatelessWidget {
  const _IconTile({required this.notice, required this.unread});

  final Notice notice;
  final bool unread;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final colors = context.colors;
    final noticeColors = context.noticeColors;
    return SizedBox(
      width: spacing.iconTile + spacing.xs,
      height: spacing.iconTile + spacing.xs,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                color: noticeColors.iconTileBackground,
                borderRadius: BorderRadius.circular(spacing.radiusMd),
              ),
              child: Icon(
                notice.category.icon,
                color: colors.primary,
                size: 22,
              ),
            ),
          ),
          Positioned(
            top: -2,
            right: -2,
            child: AnimatedScale(
              scale: unread ? 1 : 0,
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutBack,
              child: Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: noticeColors.unreadAccent,
                  shape: BoxShape.circle,
                  border: Border.all(color: colors.surface, width: 2),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.notice, required this.languageCode});

  final Notice notice;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return Padding(
      padding: EdgeInsets.only(top: spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(height: 1, color: context.colors.outlineVariant),
          SizedBox(height: spacing.md),
          SizedBox(
            width: double.infinity,
            child: Text(
              notice.body(languageCode),
              style: context.textStyles.bodyMedium?.copyWith(height: 1.5),
            ),
          ),
          if (notice.hasLink) ...[
            SizedBox(height: spacing.md),
            _AttachmentChip(link: notice.link!),
          ],
        ],
      ),
    );
  }
}

/// Shown when a notice has a link. Tapping copies the link; the mock data
/// only has example.com addresses, so opening them would lead nowhere.
class _AttachmentChip extends StatelessWidget {
  const _AttachmentChip({required this.link});

  final String link;

  @override
  Widget build(BuildContext context) {
    final uri = Uri.tryParse(link);
    final name = uri == null
        ? link
        : (uri.pathSegments.isNotEmpty ? uri.pathSegments.last : uri.host);
    return ActionChip(
      avatar: Icon(Icons.attach_file, size: 18, color: context.colors.primary),
      label: Text('${'notices.attachment'.tr()} · $name'),
      tooltip: link,
      onPressed: () async {
        await Clipboard.setData(ClipboardData(text: link));
        if (!context.mounted) return;
        showFeedbackSnackBar(
          context,
          message: 'notices.linkCopied'.tr(),
          icon: Icons.link,
        );
      },
    );
  }
}
