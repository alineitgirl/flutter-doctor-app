import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../features/profile/presentation/app_lock.dart';
import '../features/profile/presentation/profile_providers.dart';
import '../features/reminders/presentation/reminders_providers.dart';
import '../l10n/app_localizations.dart';
import 'router.dart';
import 'theme/app_theme.dart';

class HealthApp extends ConsumerWidget {
  const HealthApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Держит локальные уведомления в соответствии с данными.
    ref.listen(remindersSyncProvider, (_, _) {});
    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      routerConfig: ref.watch(routerProvider),
      locale: Locale(ref.watch(appSettingsControllerProvider).language.name),
      // Поверх всех экранов: блокировка до подтверждения отпечатком.
      builder: (context, child) => AppLock(child: child!),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
    );
  }
}
