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
/// Unread is signalled four ways so it never relies on colour alone: a
/// bold title, a "New" text label, an accent bar on the left edge, and the
/// screen-reader label. Read notices fade back.
class NoticeCard extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final colors = context.colors;
    final noticeColors = context.noticeColors;
    final lang = context.locale.languageCode;
    final unread = !notice.isRead;
    final radius = BorderRadius.circular(spacing.radiusMd);

    final time = formatRelativeTime(
      notice.publishedAt,
      now: now,
      languageCode: lang,
    );
    final meta = '$time · ${notice.category.label}';
    final title = notice.title(lang);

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
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 250),
        // Read notices fade back, but an open one is always fully legible.
        opacity: unread || expanded ? 1 : noticeColors.readOpacity,
        child: Card(
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: radius,
            side: BorderSide(
              color: expanded ? colors.primary : colors.outlineVariant,
              width: expanded ? 1.5 : 1,
            ),
          ),
          child: InkWell(
            onTap: onTap,
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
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
                          ),
                          AnimatedSize(
                            duration: const Duration(milliseconds: 220),
                            curve: Curves.easeOutCubic,
                            alignment: Alignment.topCenter,
                            child: expanded
                                ? _Body(notice: notice, languageCode: lang)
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
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.notice,
    required this.title,
    required this.meta,
    required this.unread,
  });

  final Notice notice;
  final String title;
  final String meta;
  final bool unread;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final colors = context.colors;
    final textStyles = context.textStyles;
    return Row(
      children: [
        Container(
          width: spacing.iconTile,
          height: spacing.iconTile,
          decoration: BoxDecoration(
            color: context.noticeColors.iconTileBackground,
            borderRadius: BorderRadius.circular(spacing.radiusSm),
          ),
          child: Icon(notice.category.icon, color: colors.primary, size: 22),
        ),
        SizedBox(width: spacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: textStyles.titleSmall?.copyWith(
                  fontWeight: unread ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
              SizedBox(height: spacing.xxs),
              Text(
                meta,
                style: textStyles.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        if (unread) ...[
          SizedBox(width: spacing.sm),
          Text(
            'notices.new'.tr(),
            style: textStyles.labelLarge?.copyWith(
              color: context.noticeColors.unreadAccent,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ],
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
          SizedBox(
            width: double.infinity,
            child: Text(
              notice.body(languageCode),
              style: context.textStyles.bodyMedium?.copyWith(height: 1.45),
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
        showFeedbackSnackBar(context, message: 'notices.linkCopied'.tr());
      },
    );
  }
}
