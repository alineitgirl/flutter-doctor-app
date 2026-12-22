import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/routes.dart';
import '../../../core/errors/failure_message.dart';
import '../../../core/widgets/placeholder_screen.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/presentation/auth_providers.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);

    return PlaceholderScreen(
      title: l10n.screenProfile,
      actions: [
        TextButton(
          onPressed: () => context.go(AppRoutes.summary),
          child: Text(l10n.screenSummary),
        ),
        // Выход; после него роутер сам отправит на приветствие.
        TextButton.icon(
          icon: const Icon(Icons.logout_rounded),
          label: Text(l10n.authSignOut),
          onPressed: () async {
            final messenger = ScaffoldMessenger.of(context);
            try {
              await ref.read(authRepositoryProvider).signOut();
            } catch (e) {
              messenger.showSnackBar(
                SnackBar(content: Text(failureMessage(l10n, e))),
              );
            }
          },
        ),
      ],
    );
  }
}
