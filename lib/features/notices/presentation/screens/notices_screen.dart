import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/notice.dart';
import '../../domain/failures/notice_failure.dart';
import '../controllers/notice_view_state.dart';
import '../controllers/notices_controller.dart';
import '../controllers/save_outcome.dart';
import '../widgets/feedback_snack_bar.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_filter_bar.dart';
import '../widgets/notice_list_skeleton.dart';
import '../widgets/notice_message_view.dart';
import '../widgets/unread_badge.dart';

/// The notice board: the app's single screen.
class NoticesScreen extends ConsumerStatefulWidget {
  const NoticesScreen({super.key});

  @override
  ConsumerState<NoticesScreen> createState() => _NoticesScreenState();
}

class _NoticesScreenState extends ConsumerState<NoticesScreen> {
  NoticesController get _controller =>
      ref.read(noticesControllerProvider.notifier);

  @override
  Widget build(BuildContext context) {
    final notices = ref.watch(noticesControllerProvider);
    final unreadCount = ref.watch(unreadCountProvider);
    final filter = ref.watch(selectedNoticeFilterProvider);
    final expandedId = ref.watch(expandedNoticeProvider);
    final hasNotices = notices.value?.isNotEmpty ?? false;
    final spacing = context.spacing;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: spacing.lg,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('notices.title'.tr()),
            SizedBox(width: spacing.sm),
            UnreadBadge(count: unreadCount),
          ],
        ),
        actions: [
          if (hasNotices)
            TextButton(
              onPressed: unreadCount == 0 ? null : _markAllRead,
              child: Text('notices.markAllRead'.tr()),
            ),
          SizedBox(width: spacing.sm),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (hasNotices)
              NoticeFilterBar(
                selected: filter,
                onSelected: ref
                    .read(selectedNoticeFilterProvider.notifier)
                    .select,
              ),
            Expanded(
              child: _buildContent(
                notices,
                filter: filter,
                expandedId: expandedId,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(
    AsyncValue<List<Notice>> notices, {
    required NoticeFilter filter,
    required String? expandedId,
  }) {
    if (notices.hasValue) {
      final all = notices.value!;
      final visible = applyNoticeFilter(all, filter, expandedId: expandedId);
      final Widget child;
      if (all.isEmpty) {
        child = NoticeMessageView.empty(context);
      } else if (visible.isEmpty) {
        child = NoticeMessageView.caughtUp(context);
      } else {
        child = _NoticeList(
          notices: visible,
          expandedId: expandedId,
          onTap: _onNoticeTap,
        );
      }
      return RefreshIndicator(onRefresh: _refresh, child: child);
    }

    if (notices.isLoading) return const NoticeListSkeleton();

    return NoticeMessageView.error(
      context,
      onRetry: () => ref.invalidate(noticesControllerProvider),
    );
  }

  void _onNoticeTap(Notice notice) {
    final opening = ref.read(expandedNoticeProvider) != notice.id;
    ref.read(expandedNoticeProvider.notifier).toggle(notice.id);
    if (opening && !notice.isRead) _markRead(notice.id);
  }

  Future<void> _markRead(String id) async {
    final outcome = await _controller.markRead(id);
    if (outcome != SaveOutcome.failed || !mounted) return;
    showFeedbackSnackBar(
      context,
      message: 'feedback.markReadFailed'.tr(),
      actionLabel: 'feedback.retry'.tr(),
      onAction: () => _markRead(id),
    );
  }

  Future<void> _markAllRead() async {
    final outcome = await _controller.markAllRead();
    if (outcome != SaveOutcome.failed || !mounted) return;
    showFeedbackSnackBar(
      context,
      message: 'feedback.markAllFailed'.tr(),
      actionLabel: 'feedback.retry'.tr(),
      onAction: _markAllRead,
    );
  }

  Future<void> _refresh() async {
    try {
      await _controller.refresh();
    } on NoticeFailure {
      if (!mounted) return;
      showFeedbackSnackBar(context, message: 'feedback.refreshFailed'.tr());
    }
  }
}

class _NoticeList extends StatelessWidget {
  const _NoticeList({
    required this.notices,
    required this.expandedId,
    required this.onTap,
  });

  final List<Notice> notices;
  final String? expandedId;
  final ValueChanged<Notice> onTap;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final now = DateTime.now();
    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(
        spacing.lg,
        spacing.xs,
        spacing.lg,
        spacing.xl,
      ),
      itemCount: notices.length,
      separatorBuilder: (_, _) => SizedBox(height: spacing.md),
      itemBuilder: (context, index) {
        final notice = notices[index];
        return NoticeCard(
          key: ValueKey(notice.id),
          notice: notice,
          expanded: notice.id == expandedId,
          now: now,
          onTap: () => onTap(notice),
        );
      },
    );
  }
}
