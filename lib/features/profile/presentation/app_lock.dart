import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/providers/clock_provider.dart';
import '../../../core/security/biometric_auth.dart';
import '../../../core/widgets/gradient_button.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/presentation/auth_providers.dart';
import '../../auth/presentation/widgets/auth_layout.dart';
import 'profile_providers.dart';

/// Через сколько в фоне приложение снова попросит отпечаток. Короткие
/// отлучки (камера, выбор файла, системный диалог) не блокируют.
const appLockTimeout = Duration(minutes: 1);

/// Закрывает приложение экраном блокировки, пока пользователь не подтвердит
/// личность отпечатком. Работает, только если вход по отпечатку включён
/// в профиле и есть сессия.
class AppLock extends ConsumerStatefulWidget {
  const AppLock({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<AppLock> createState() => _AppLockState();
}

class _AppLockState extends ConsumerState<AppLock> with WidgetsBindingObserver {
  late bool _locked = _lockRequired;
  DateTime? _backgroundedAt;

  bool get _lockRequired =>
      ref.read(appSettingsControllerProvider).biometricEnabled &&
      ref.read(currentUserIdProvider) != null;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final now = ref.read(clockProvider)();
    switch (state) {
      case AppLifecycleState.paused || AppLifecycleState.hidden:
        _backgroundedAt ??= now;
      case AppLifecycleState.resumed:
        final since = _backgroundedAt;
        _backgroundedAt = null;
        if (since != null &&
            now.difference(since) >= appLockTimeout &&
            _lockRequired) {
          setState(() => _locked = true);
        }
      case AppLifecycleState.inactive || AppLifecycleState.detached:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    // После выхода из аккаунта блокировать нечего.
    ref.listen(currentUserIdProvider, (_, id) {
      if (id == null && _locked) setState(() => _locked = false);
    });

    return Stack(
      children: [
        // Содержимое остаётся живым, но не видно и не читается вслух.
        Visibility(visible: !_locked, maintainState: true, child: widget.child),
        if (_locked)
          Positioned.fill(
            child: _LockScreen(
              onUnlocked: () => setState(() => _locked = false),
            ),
          ),
      ],
    );
  }
}

class _LockScreen extends ConsumerStatefulWidget {
  const _LockScreen({required this.onUnlocked});

  final VoidCallback onUnlocked;

  @override
  ConsumerState<_LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends ConsumerState<_LockScreen> {
  bool _busy = false;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    // Системный диалог сразу, без лишнего нажатия.
    WidgetsBinding.instance.addPostFrameCallback((_) => _unlock());
  }

  Future<void> _unlock() async {
    if (_busy || !mounted) return;
    final l10n = AppLocalizations.of(context);
    setState(() => _busy = true);
    final ok = await ref
        .read(biometricAuthProvider)
        .authenticate(
          reason: l10n.biometricReason,
          title: l10n.profileBiometric,
          cancel: l10n.commonCancel,
        );
    if (!mounted) return;
    if (ok) {
      widget.onUnlocked();
    } else {
      setState(() {
        _busy = false;
        _failed = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Material(
      child: BrandBackdrop(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: ExcludeSemantics(
                  child: Container(
                    width: 96,
                    height: 96,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withValues(alpha: 0.15),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.34),
                      ),
                    ),
                    child: const Icon(
                      Icons.fingerprint_rounded,
                      size: 52,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            AuthSheet(
              padding: EdgeInsets.fromLTRB(24, 26, 24, 20 + bottomInset),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 12,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      l10n.lockTitle,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ),
                  Semantics(
                    liveRegion: _failed,
                    child: Text(
                      _failed ? l10n.biometricFailed : l10n.lockBody,
                      style: TextStyle(
                        fontSize: 15,
                        color: _failed
                            ? AppColors.overdueForeground
                            : AppColors.textSecondary,
                        fontWeight: _failed ? FontWeight.w700 : null,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  GradientButton(
                    label: l10n.lockUnlock,
                    loading: _busy,
                    onPressed: _unlock,
                  ),
                  // Запасной путь, если отпечаток не срабатывает.
                  TextButton(
                    onPressed: _busy
                        ? null
                        : () => ref.read(authRepositoryProvider).signOut(),
                    child: Text(l10n.lockSignOut),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
