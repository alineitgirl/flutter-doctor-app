import 'dart:typed_data';

import 'package:share_plus/share_plus.dart';

import '../domain/summary_link.dart';

/// Системный share sheet (почта, мессенджеры, «Сохранить в файлы»).
class SharePlusSummarySharer implements SummarySharer {
  const SharePlusSummarySharer();

  @override
  Future<void> sharePdf(Uint8List pdf, {required String fileName}) =>
      SharePlus.instance.share(
        ShareParams(
          files: [
            XFile.fromData(pdf, mimeType: 'application/pdf', name: fileName),
          ],
          fileNameOverrides: [fileName],
        ),
      );
}
