import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/routes.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_tokens.dart';
import '../../../core/errors/failure_message.dart';
import '../../../core/security/biometric_auth.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/gradient_header.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/presentation/auth_providers.dart';
import '../domain/app_settings.dart';
import '../domain/profile.dart';
import '../../reminders/presentation/reminders_providers.dart';
import 'profile_providers.dart';
import 'widgets/profile_avatar.dart';

/// Есть ли на устройстве биометрия (для переключателя «Вход по отпечатку»).
final biometricAvailableProvider = FutureProvider.autoDispose<bool>(
  (ref) => ref.watch(biometricAuthProvider).isAvailable(),
);

/// 13 · Профиль и данные.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileControllerProvider).value;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      body: ListView(
        padding: EdgeInsets.only(bottom: bottomInset + 16),
        children: [
          _ProfileHeader(profile: profile),
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 12,
              children: [_AccountCard(), _SecurityCard(), _MoreCard()],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({required this.profile});

  final Profile? profile;

  @override
  Widget build(BuildContext context) {
    final p = profile;

    return GradientHeader(
      child: Row(
        spacing: 16,
        children: [
          ProfileAvatar(initial: p?.initial, radius: 34, fontSize: 28),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 3,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    p?.displayName ?? '',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.22,
                    ),
                  ),
                ),
                if (p != null && p.displayName != p.email)
                  Text(
                    p.email,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.onBrandMuted,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AccountCard extends ConsumerWidget {
  const _AccountCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final language = ref.watch(appSettingsControllerProvider).language;

    return _SettingsCard(
      children: [
        _SettingsRow(
          icon: Icons.person_outline_rounded,
          title: l10n.profilePersonalData,
          onTap: () => context.push(AppRoutes.personalData),
        ),
        _SettingsRow(
          icon: Icons.language_rounded,
          title: l10n.profileLanguage,
          trailing: _LanguageSwitch(
            value: language,
            onChanged: (v) =>
                ref.read(appSettingsControllerProvider.notifier).setLanguage(v),
          ),
        ),
      ],
    );
  }
}

class _SecurityCard extends ConsumerWidget {
  const _SecurityCard();

  Future<void> _toggleBiometric(
    BuildContext context,
    WidgetRef ref, {
    required bool enable,
  }) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final settings = ref.read(appSettingsControllerProvider.notifier);

    if (enable) {
      // Включаем только после успешной проверки: так пользователь знает,
      // что сможет разблокировать приложение.
      final ok = await ref
          .read(biometricAuthProvider)
          .authenticate(
            reason: l10n.biometricEnableReason,
            title: l10n.profileBiometric,
            cancel: l10n.commonCancel,
          );
      if (!ok) {
        messenger.showSnackBar(SnackBar(content: Text(l10n.biometricFailed)));
        return;
      }
    }
    await settings.setBiometric(enabled: enable);
  }

  Future<void> _toggleNotifications(
    BuildContext context,
    WidgetRef ref, {
    required bool enable,
  }) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final settings = ref.read(appSettingsControllerProvider.notifier);

    if (enable) {
      // Android 13+: без системного разрешения уведомления не покажутся.
      final granted = await ref
          .read(notificationSchedulerProvider)
          .requestPermission();
      ref.invalidate(notificationsPermittedProvider);
      if (!granted) {
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.notificationsPermissionDenied)),
        );
        return;
      }
    }
    await settings.setNotifications(enabled: enable);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(appSettingsControllerProvider);
    final available = ref.watch(biometricAvailableProvider).value ?? false;
    final permitted = ref.watch(notificationsPermittedProvider).value ?? true;
    final notificationsOn = settings.notificationsEnabled && permitted;

    return _SettingsCard(
      children: [
        _SettingsRow(
          icon: Icons.fingerprint_rounded,
          title: l10n.profileBiometric,
          subtitle: available ? null : l10n.profileBiometricUnavailable,
          trailing: Switch(
            value: settings.biometricEnabled && available,
            onChanged: available
                ? (v) => _toggleBiometric(context, ref, enable: v)
                : null,
          ),
          isToggle: true,
        ),
        _SettingsRow(
          icon: Icons.notifications_none_rounded,
          title: l10n.profileNotifications,
          subtitle: settings.notificationsEnabled && !permitted
              ? l10n.profileNotificationsBlocked
              : l10n.profileNotificationsHint,
          trailing: Switch(
            key: const Key('profile-notifications'),
            value: notificationsOn,
            onChanged: (v) => _toggleNotifications(context, ref, enable: v),
          ),
          isToggle: true,
        ),
      ],
    );
  }
}

class _MoreCard extends ConsumerWidget {
  const _MoreCard();

  Future<void> _signOut(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.profileSignOutConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.commonCancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.authSignOut),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      // После выхода роутер сам отправит на приветствие.
      await ref.read(authRepositoryProvider).signOut();
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(failureMessage(l10n, e))));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);

    return _SettingsCard(
      children: [
        _SettingsRow(
          icon: Icons.description_outlined,
          title: l10n.screenSummary,
          onTap: () => context.go(AppRoutes.summary),
        ),
        _SettingsRow(
          icon: Icons.logout_rounded,
          title: l10n.authSignOut,
          onTap: () => _signOut(context, ref),
        ),
      ],
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0)
              Divider(
                height: 1,
                indent: 14,
                endIndent: 14,
                color: AppColors.navy.withValues(alpha: 0.09),
              ),
            children[i],
          ],
        ],
      ),
    );
  }
}

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.isToggle = false,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  /// Строка с переключателем: название и состояние читаются вместе.
  final bool isToggle;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    final row = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 56),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        child: Row(
          spacing: 12,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: AppColors.linkSoft,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 18, color: AppColors.link),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: TextStyle(
                        fontSize: 12,
                        color: tokens.textSecondary,
                      ),
                    ),
                ],
              ),
            ),
            trailing ??
                (onTap != null
                    ? Icon(
                        Icons.chevron_right_rounded,
                        color: tokens.textSecondary,
                      )
                    : const SizedBox.shrink()),
          ],
        ),
      ),
    );

    if (isToggle) return MergeSemantics(child: row);
    if (onTap == null) return row;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(tokens.cardRadius),
      child: row,
    );
  }
}

/// Сегментированный переключатель RU / RO.
class _LanguageSwitch extends StatelessWidget {
  const _LanguageSwitch({required this.value, required this.onChanged});

  final AppLanguage value;
  final ValueChanged<AppLanguage> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final options = [
      (AppLanguage.ru, 'RU', l10n.languageRu),
      (AppLanguage.ro, 'RO', l10n.languageRo),
    ];

    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: AppColors.navy.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 3,
        children: [
          for (final (language, code, name) in options)
            Semantics(
              button: true,
              selected: language == value,
              label: name,
              excludeSemantics: true,
              child: GestureDetector(
                onTap: () => onChanged(language),
                child: AnimatedContainer(
                  duration: MediaQuery.disableAnimationsOf(context)
                      ? Duration.zero
                      : const Duration(milliseconds: 180),
                  constraints: const BoxConstraints(
                    minHeight: 44,
                    minWidth: 52,
                  ),
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: language == value ? Colors.white : null,
                    borderRadius: BorderRadius.circular(11),
                    boxShadow: language == value
                        ? [
                            BoxShadow(
                              color: AppColors.shadow.withValues(alpha: 0.14),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ]
                        : null,
                  ),
                  child: Text(
                    code,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: language == value
                          ? FontWeight.w800
                          : FontWeight.w700,
                      color: language == value
                          ? AppColors.link
                          : AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
