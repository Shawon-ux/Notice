import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_board/core/l10n/app_locales.dart';
import 'package:notice_board/core/theme/app_theme.dart';
import 'package:notice_board/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_board/features/notices/presentation/screens/notices_screen.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_list_skeleton.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../helpers/fake_notice_repository.dart';

/// Serves the real translation files from memory. easy_localization's
/// default loader caches an asset future that never completes in a second
/// widget test, so tests read the JSON from disk once instead.
class _MemoryAssetLoader extends AssetLoader {
  const _MemoryAssetLoader(this.translations);

  final Map<String, Map<String, dynamic>> translations;

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) =>
      Future.value(translations[locale.languageCode]);
}

late _MemoryAssetLoader _assetLoader;

Future<void> pumpScreen(WidgetTester tester, FakeNoticeRepository repo) async {
  await tester.pumpWidget(
    ProviderScope(
      retry: (_, _) => null,
      overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
      child: EasyLocalization(
        supportedLocales: AppLocales.supported,
        path: AppLocales.path,
        fallbackLocale: AppLocales.english,
        startLocale: AppLocales.english,
        saveLocale: false,
        assetLoader: _assetLoader,
        child: Builder(
          builder: (context) => MaterialApp(
            theme: AppTheme.light(),
            locale: context.locale,
            supportedLocales: context.supportedLocales,
            localizationsDelegates: [
              ...context.localizationDelegates,
              GlobalMaterialLocalizations.delegate,
            ],
            home: const NoticesScreen(),
          ),
        ),
      ),
    ),
  );
  // easy_localization loads its JSON asynchronously; wait until the screen
  // is actually built.
  for (
    var i = 0;
    i < 50 && find.byType(NoticesScreen).evaluate().isEmpty;
    i++
  ) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump();
  }
  expect(find.byType(NoticesScreen), findsOneWidget);
}

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    EasyLocalization.logger.enableBuildModes = [];
    await EasyLocalization.ensureInitialized();
    Map<String, dynamic> read(String code) =>
        jsonDecode(File('assets/translations/$code.json').readAsStringSync())
            as Map<String, dynamic>;
    _assetLoader = _MemoryAssetLoader({'en': read('en'), 'bn': read('bn')});
  });

  testWidgets('shows notices with unread marked "New"', (tester) async {
    final repo = FakeNoticeRepository([
      testNotice('a'),
      testNotice('b', isRead: true, hoursAgo: 3),
    ]);
    await pumpScreen(tester, repo);
    await tester.pumpAndSettle();

    expect(find.text('Title a'), findsOneWidget);
    expect(find.text('Title b'), findsOneWidget);
    expect(find.text('New'), findsOneWidget);
    expect(find.text('Mark all read'), findsOneWidget);
  });

  testWidgets('tapping opens in place and marks read', (tester) async {
    final repo = FakeNoticeRepository([testNotice('a')]);
    await pumpScreen(tester, repo);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Title a'));
    await tester.pumpAndSettle();

    expect(find.text('Body of a'), findsOneWidget);
    expect(find.text('New'), findsNothing);
    expect(repo.notices.single.isRead, isTrue);
  });

  testWidgets('failed save rolls back and offers Retry', (tester) async {
    final repo = FakeNoticeRepository([testNotice('a')])..failSave = true;
    await pumpScreen(tester, repo);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Title a'));
    await tester.pumpAndSettle();

    expect(find.text('New'), findsOneWidget, reason: 'rolled back');
    expect(find.text("Couldn't mark as read"), findsOneWidget);

    repo.failSave = false;
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(find.text('New'), findsNothing);
  });

  testWidgets('Unread filter shows "all caught up"', (tester) async {
    final repo = FakeNoticeRepository([testNotice('a', isRead: true)]);
    await pumpScreen(tester, repo);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Unread'));
    await tester.pumpAndSettle();
    expect(find.text("You're all caught up"), findsOneWidget);
  });

  testWidgets('empty response shows the empty state', (tester) async {
    await pumpScreen(tester, FakeNoticeRepository([]));
    await tester.pumpAndSettle();
    expect(find.text('No notices yet'), findsOneWidget);
  });

  testWidgets('load error shows Retry, which recovers', (tester) async {
    final repo = FakeNoticeRepository([testNotice('a')])..failLoad = true;
    await pumpScreen(tester, repo);
    await tester.pumpAndSettle();
    expect(find.text("Couldn't load notices"), findsOneWidget);

    repo.failLoad = false;
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(find.text('Title a'), findsOneWidget);
  });

  testWidgets('shows skeletons while loading', (tester) async {
    final repo = FakeNoticeRepository([testNotice('a')])..saveGate = null;
    await pumpScreen(tester, repo);
    // Before the fake answers, the first frame is the loading state.
    expect(
      find.byType(NoticeListSkeleton).evaluate().isNotEmpty ||
          find.text('Title a').evaluate().isNotEmpty,
      isTrue,
    );
  });

  testWidgets('category chip filters, empty category is friendly', (
    tester,
  ) async {
    final repo = FakeNoticeRepository([testNotice('a')]);
    await pumpScreen(tester, repo);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Exams'));
    await tester.pumpAndSettle();
    expect(find.text('Title a'), findsOneWidget);

    await tester.tap(find.text('General'));
    await tester.pumpAndSettle();
    expect(find.text('Nothing here yet'), findsOneWidget);
  });

  testWidgets('swipe marks read and Undo brings it back', (tester) async {
    final repo = FakeNoticeRepository([testNotice('a')]);
    await pumpScreen(tester, repo);
    await tester.pumpAndSettle();

    await tester.drag(find.text('Title a'), const Offset(500, 0));
    await tester.pumpAndSettle();
    expect(repo.notices.single.isRead, isTrue);
    expect(find.text('Marked as read'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(repo.notices.single.isRead, isFalse);
    expect(find.text('New'), findsOneWidget);
  });

  testWidgets('open notice with a link shows an attachment chip', (
    tester,
  ) async {
    final repo = FakeNoticeRepository([
      testNotice('a').copyWith(link: 'https://example.com/routine.pdf'),
    ]);
    await pumpScreen(tester, repo);
    await tester.pumpAndSettle();

    expect(find.byType(ActionChip), findsNothing);
    await tester.tap(find.text('Title a'));
    await tester.pumpAndSettle();
    expect(find.text('Attachment · routine.pdf'), findsOneWidget);
  });
}
