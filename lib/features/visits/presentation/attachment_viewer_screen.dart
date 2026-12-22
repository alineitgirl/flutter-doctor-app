import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:printing/printing.dart';

import '../../../core/errors/failure.dart';
import '../../../core/widgets/error_view.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/visit_attachment.dart';
import 'visits_providers.dart';

/// Просмотр вложения внутри приложения: фото с масштабированием, PDF
/// постранично. Файл не покидает приложение и не попадает в общие папки.
class AttachmentViewerScreen extends ConsumerWidget {
  /// Файл из хранилища.
  const AttachmentViewerScreen.stored({super.key, required this.attachment})
    : fileName = null,
      bytes = null;

  /// Ещё не загруженный файл из формы.
  const AttachmentViewerScreen.local({
    super.key,
    required String this.fileName,
    required Uint8List this.bytes,
  }) : attachment = null;

  final VisitAttachment? attachment;
  final String? fileName;
  final Uint8List? bytes;

  static Future<void> open(BuildContext context, Widget screen) =>
      Navigator.of(context, rootNavigator: true).push(
        MaterialPageRoute<void>(fullscreenDialog: true, builder: (_) => screen),
      );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final stored = attachment;
    final name = stored?.fileName ?? fileName!;

    Widget content(Uint8List data) => switch (attachmentKind(name)) {
      AttachmentKind.pdf => PdfPreview(
        build: (_) async => data,
        allowPrinting: false,
        allowSharing: false,
        canChangePageFormat: false,
        canChangeOrientation: false,
        canDebug: false,
        useActions: false,
        pdfFileName: name,
      ),
      AttachmentKind.image => InteractiveViewer(
        maxScale: 5,
        child: Center(
          child: Image.memory(
            data,
            semanticLabel: name,
            errorBuilder: (_, _, _) => Text(l10n.attachOpenError),
          ),
        ),
      ),
    };

    return Scaffold(
      appBar: AppBar(
        title: Text(name, overflow: TextOverflow.ellipsis),
        leading: CloseButton(onPressed: () => Navigator.of(context).pop()),
      ),
      body: stored == null
          ? content(bytes!)
          : ref
                .watch(attachmentBytesProvider(stored))
                .when(
                  data: content,
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (e, _) => e is NotFoundFailure
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Text(
                              l10n.attachNotFound,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        )
                      : ErrorView(
                          error: e,
                          onRetry: () =>
                              ref.invalidate(attachmentBytesProvider(stored)),
                        ),
                ),
    );
  }
}
