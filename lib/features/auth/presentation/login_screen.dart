import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/routes.dart';
import '../../../app/theme/app_colors.dart';
import '../../../core/errors/failure_message.dart';
import '../../../core/widgets/gradient_button.dart';
import '../../../l10n/app_localizations.dart';
import '../../profile/domain/profile.dart';
import '../domain/auth_validators.dart';
import 'auth_providers.dart';
import 'widgets/auth_layout.dart';

/// 02 · Вход; при [signUp] — регистрация в том же оформлении.
///
/// После успешного входа переход на Главную делает redirect роутера.
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key, this.signUp = false});

  final bool signUp;

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _obscure = true;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() => _error = null);
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();

    setState(() => _busy = true);
    final repo = ref.read(authRepositoryProvider);
    try {
      if (widget.signUp) {
        await repo.signUp(
          email: _email.text,
          password: _password.text,
          fullName: _name.text,
        );
      } else {
        await repo.signIn(email: _email.text, password: _password.text);
      }
    } catch (e) {
      if (mounted) {
        setState(
          () => _error = failureMessage(AppLocalizations.of(context), e),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _forgotPassword() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final email = await showDialog<String>(
      context: context,
      builder: (context) => _ResetPasswordDialog(initialEmail: _email.text),
    );
    if (email == null) return;
    try {
      await ref.read(authRepositoryProvider).sendPasswordReset(email);
      messenger.showSnackBar(SnackBar(content: Text(l10n.authResetSent)));
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(failureMessage(l10n, e))));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final signUp = widget.signUp;
    final topInset = MediaQuery.paddingOf(context).top;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      body: BrandBackdrop(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(28, topInset + 36, 28, 32),
                child: _Header(
                  title: signUp ? l10n.signUpTitle : l10n.loginTitle,
                  subtitle: signUp ? l10n.signUpSubtitle : l10n.loginSubtitle,
                ),
              ),
            ),
            SliverFillRemaining(
              hasScrollBody: false,
              child: AuthSheet(
                padding: EdgeInsets.fromLTRB(24, 28, 24, 16 + bottomInset),
                child: Form(
                  key: _formKey,
                  child: AutofillGroup(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: 16,
                      children: [
                        if (signUp)
                          _LabeledField(
                            label: l10n.authName,
                            child: TextFormField(
                              controller: _name,
                              textInputAction: TextInputAction.next,
                              textCapitalization: TextCapitalization.words,
                              autofillHints: const [AutofillHints.name],
                              // Ограничение совпадает с БД (profiles.full_name).
                              inputFormatters: [
                                LengthLimitingTextInputFormatter(
                                  maxFullNameLength,
                                ),
                              ],
                              decoration: _fieldDecoration(
                                Icons.person_outline_rounded,
                              ),
                              validator: (v) => (v ?? '').trim().isEmpty
                                  ? l10n.validationRequired
                                  : null,
                            ),
                          ),
                        _LabeledField(
                          label: l10n.authEmail,
                          child: TextFormField(
                            controller: _email,
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.next,
                            autocorrect: false,
                            autofillHints: const [AutofillHints.email],
                            decoration: _fieldDecoration(Icons.mail_outline),
                            validator: (v) => isValidEmail(v ?? '')
                                ? null
                                : l10n.validationEmail,
                          ),
                        ),
                        _LabeledField(
                          label: l10n.authPassword,
                          child: TextFormField(
                            controller: _password,
                            obscureText: _obscure,
                            textInputAction: TextInputAction.done,
                            autocorrect: false,
                            enableSuggestions: false,
                            autofillHints: [
                              signUp
                                  ? AutofillHints.newPassword
                                  : AutofillHints.password,
                            ],
                            onFieldSubmitted: (_) => _submit(),
                            decoration: _fieldDecoration(Icons.lock_outline)
                                .copyWith(
                                  suffixIcon: IconButton(
                                    tooltip: _obscure
                                        ? l10n.authShowPassword
                                        : l10n.authHidePassword,
                                    icon: Icon(
                                      _obscure
                                          ? Icons.visibility_outlined
                                          : Icons.visibility_off_outlined,
                                    ),
                                    onPressed: () =>
                                        setState(() => _obscure = !_obscure),
                                  ),
                                ),
                            validator: (v) {
                              final value = v ?? '';
                              if (signUp && !isValidPassword(value)) {
                                return l10n.validationPasswordShort(
                                  minPasswordLength,
                                );
                              }
                              return value.isEmpty
                                  ? l10n.validationRequired
                                  : null;
                            },
                          ),
                        ),
                        if (!signUp)
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: _busy ? null : _forgotPassword,
                              child: Text(l10n.authForgot),
                            ),
                          ),
                        if (_error != null)
                          Semantics(
                            liveRegion: true,
                            child: Text(
                              _error!,
                              style: const TextStyle(
                                color: AppColors.overdueForeground,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        GradientButton(
                          label: signUp ? l10n.authSignUp : l10n.authSignIn,
                          loading: _busy,
                          onPressed: _submit,
                        ),
                        const Spacer(),
                        _SwitchModeRow(signUp: signUp),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

InputDecoration _fieldDecoration(IconData icon) {
  OutlineInputBorder border(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(18),
    borderSide: BorderSide(color: color, width: 1.5),
  );

  return InputDecoration(
    prefixIcon: Icon(icon, color: AppColors.textSecondary),
    fillColor: Colors.white.withValues(alpha: 0.78),
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
    enabledBorder: border(AppColors.fieldBorder),
    focusedBorder: border(AppColors.link),
    errorBorder: border(AppColors.overdueForeground),
    focusedErrorBorder: border(AppColors.overdueForeground),
  );
}

class _Header extends StatelessWidget {
  const _Header({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ExcludeSemantics(
          child: Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: Colors.white.withValues(alpha: 0.15),
              border: Border.all(color: Colors.white.withValues(alpha: 0.34)),
            ),
            child: const Icon(
              Icons.favorite_border_rounded,
              color: Colors.white,
              size: 28,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Semantics(
          header: true,
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              height: 38 / 32,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.64,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          style: const TextStyle(
            color: AppColors.onBrandMuted,
            fontSize: 15,
            height: 22 / 15,
          ),
        ),
      ],
    );
  }
}

class _LabeledField extends StatelessWidget {
  const _LabeledField({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        ExcludeSemantics(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        Semantics(label: label, child: child),
      ],
    );
  }
}

class _SwitchModeRow extends StatelessWidget {
  const _SwitchModeRow({required this.signUp});

  final bool signUp;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          signUp ? l10n.authHaveAccount : l10n.authNoAccount,
          style: const TextStyle(fontSize: 14, color: AppColors.textSecondary),
        ),
        TextButton(
          style: TextButton.styleFrom(
            textStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
            ),
          ),
          onPressed: () =>
              context.go(signUp ? AppRoutes.login : AppRoutes.signUp),
          child: Text(signUp ? l10n.authToSignIn : l10n.authCreate),
        ),
      ],
    );
  }
}

class _ResetPasswordDialog extends StatefulWidget {
  const _ResetPasswordDialog({required this.initialEmail});

  final String initialEmail;

  @override
  State<_ResetPasswordDialog> createState() => _ResetPasswordDialogState();
}

class _ResetPasswordDialogState extends State<_ResetPasswordDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _email = TextEditingController(text: widget.initialEmail);

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  void _send() {
    if (_formKey.currentState!.validate()) {
      Navigator.of(context).pop(_email.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AlertDialog(
      title: Text(l10n.authResetTitle),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            Text(l10n.authResetBody),
            TextFormField(
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              autocorrect: false,
              decoration: InputDecoration(labelText: l10n.authEmail),
              validator: (v) =>
                  isValidEmail(v ?? '') ? null : l10n.validationEmail,
              onFieldSubmitted: (_) => _send(),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.commonCancel),
        ),
        TextButton(onPressed: _send, child: Text(l10n.authResetSend)),
      ],
    );
  }
}
