import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/l10n/app_locales.dart';
import 'core/storage/shared_preferences_provider.dart';
import 'features/notices/data/notice_data_providers.dart';
import 'features/notices/domain/repositories/notice_repository.dart';

/// Composition root: the only place that knows which implementation backs
/// each domain contract.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      // Errors are shown with a Retry button, so Riverpod's automatic
      // retry is turned off: it would hide the error state.
      retry: (retryCount, error) => null,
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        noticeRepositoryProvider.overrideWith(
          (ref) => ref.watch(noticeRepositoryImplProvider),
        ),
      ],
      child: EasyLocalization(
        supportedLocales: AppLocales.supported,
        path: AppLocales.path,
        fallbackLocale: AppLocales.english,
        startLocale: AppLocales.english,
        saveLocale: true,
        child: const NoticeApp(),
      ),
    ),
  );
}
