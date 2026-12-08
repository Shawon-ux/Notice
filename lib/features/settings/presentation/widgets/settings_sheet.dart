import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/debug/debug_switches.dart';
import '../../../../core/l10n/app_locales.dart';
import '../../../../core/theme/app_theme.dart';
import '../controllers/theme_mode_controller.dart';

/// Opens the settings sheet. [onReload] lets the debug section reload the
/// notices from scratch, so the loading and error states can be shown.
Future<void> showSettingsSheet(
  BuildContext context, {
  required VoidCallback onReload,
}) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (_) => SettingsSheet(onReload: onReload),
  );
}

class SettingsSheet extends ConsumerWidget {
  const SettingsSheet({required this.onReload, super.key});

  final VoidCallback onReload;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spacing = context.spacing;
    final themeMode = ref.watch(appThemeModeProvider);
    final languageCode = context.locale.languageCode;

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(spacing.lg, 0, spacing.lg, spacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'settings.title'.tr(),
              style: context.textStyles.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: spacing.lg),
            _SectionLabel('settings.language'.tr()),
            SegmentedButton<String>(
              segments: [
                ButtonSegment(
                  value: AppLocales.english.languageCode,
                  label: Text('settings.english'.tr()),
                ),
                ButtonSegment(
                  value: AppLocales.bangla.languageCode,
                  label: Text('settings.bangla'.tr()),
                ),
              ],
              selected: {languageCode},
              onSelectionChanged: (selection) =>
                  context.setLocale(Locale(selection.first)),
            ),
            SizedBox(height: spacing.lg),
            _SectionLabel('settings.theme'.tr()),
            SegmentedButton<ThemeMode>(
              segments: [
                ButtonSegment(
                  value: ThemeMode.system,
                  label: Text('settings.themeSystem'.tr()),
                ),
                ButtonSegment(
                  value: ThemeMode.light,
                  label: Text('settings.themeLight'.tr()),
                ),
                ButtonSegment(
                  value: ThemeMode.dark,
                  label: Text('settings.themeDark'.tr()),
                ),
              ],
              selected: {themeMode},
              onSelectionChanged: (selection) => ref
                  .read(appThemeModeProvider.notifier)
                  .select(selection.first),
            ),
            if (kDebugMode) ...[
              SizedBox(height: spacing.xl),
              _DebugSection(onReload: onReload),
            ],
          ],
        ),
      ),
    );
  }
}

/// Only in debug builds: switches that make the mock API fail once, so the
/// error state and the rollback can be shown on demand.
class _DebugSection extends ConsumerWidget {
  const _DebugSection({required this.onReload});

  final VoidCallback onReload;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final switches = ref.watch(debugSwitchesProvider);
    final notifier = ref.read(debugSwitchesProvider.notifier);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionLabel('debug.title'.tr()),
        Text(
          'debug.hint'.tr(),
          style: context.textStyles.bodySmall?.copyWith(
            color: context.colors.onSurfaceVariant,
          ),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text('debug.failNextLoad'.tr()),
          value: switches.failNextLoad,
          onChanged: notifier.setFailNextLoad,
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text('debug.failNextSave'.tr()),
          value: switches.failNextSave,
          onChanged: notifier.setFailNextSave,
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text('debug.emptyResponse'.tr()),
          value: switches.emptyResponse,
          onChanged: notifier.setEmptyResponse,
        ),
        SizedBox(height: context.spacing.sm),
        OutlinedButton.icon(
          onPressed: () {
            Navigator.of(context).pop();
            onReload();
          },
          icon: const Icon(Icons.refresh),
          label: Text('debug.reload'.tr()),
        ),
      ],
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: context.spacing.sm),
      child: Text(
        text,
        style: context.textStyles.labelLarge?.copyWith(
          color: context.colors.onSurfaceVariant,
        ),
      ),
    );
  }
}
