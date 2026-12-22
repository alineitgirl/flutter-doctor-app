import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../errors/failure.dart';

/// Сообщение об ошибке загрузки с кнопкой «Повторить».
///
/// Если передана [error] и это сбой сети, текст подсказывает проверить
/// интернет.
class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.onRetry, this.error});

  final VoidCallback onRetry;
  final Object? error;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 12,
        children: [
          Text(
            error is NetworkFailure ? l10n.errorNetwork : l10n.commonLoadError,
            textAlign: TextAlign.center,
          ),
          FilledButton(onPressed: onRetry, child: Text(l10n.commonRetry)),
        ],
      ),
    );
  }
}
