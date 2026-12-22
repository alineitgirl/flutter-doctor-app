import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'visit_attachment.freezed.dart';

/// Файл, прикреплённый к визиту: фото заключения, снимок или PDF.
@freezed
abstract class VisitAttachment with _$VisitAttachment {
  const factory VisitAttachment({
    required String id,

    /// Исходное имя файла, показывается пользователю.
    required String fileName,

    /// Путь в хранилище: `<user_id>/<visit_id>/<id>.<ext>`.
    required String storagePath,
  }) = _VisitAttachment;
}

/// Выбранный, но ещё не загруженный файл.
class AttachmentUpload {
  const AttachmentUpload({
    required this.fileName,
    required this.bytes,
    required this.mimeType,
  });

  final String fileName;
  final Uint8List bytes;
  final String mimeType;
}

/// Ограничения совпадают с настройками бакета `visit-files` в миграции.
const maxAttachmentBytes = 20 * 1024 * 1024;
const maxAttachmentsPerVisit = 10;

enum AttachmentKind { image, pdf }

const _mimeByExtension = {
  'jpg': 'image/jpeg',
  'jpeg': 'image/jpeg',
  'png': 'image/png',
  'heic': 'image/heic',
  'pdf': 'application/pdf',
};

String _extension(String fileName) {
  final dot = fileName.lastIndexOf('.');
  return dot < 0 ? '' : fileName.substring(dot + 1).toLowerCase();
}

/// MIME-тип по расширению или `null`, если формат не поддерживается.
String? attachmentMimeType(String fileName) =>
    _mimeByExtension[_extension(fileName)];

/// Расширение для пути в хранилище («jpg», «pdf»).
String attachmentExtension(String fileName) => _extension(fileName);

AttachmentKind attachmentKind(String fileName) =>
    _extension(fileName) == 'pdf' ? AttachmentKind.pdf : AttachmentKind.image;

enum AttachmentProblem { unsupported, tooLarge, tooMany }

/// Можно ли прикрепить [file], если у визита уже [currentCount] файлов.
AttachmentProblem? validateAttachment(
  AttachmentUpload file, {
  required int currentCount,
}) {
  if (currentCount >= maxAttachmentsPerVisit) return AttachmentProblem.tooMany;
  if (attachmentMimeType(file.fileName) == null) {
    return AttachmentProblem.unsupported;
  }
  if (file.bytes.lengthInBytes > maxAttachmentBytes) {
    return AttachmentProblem.tooLarge;
  }
  return null;
}

/// Визит сохранён, но часть файлов не удалось загрузить или удалить.
class AttachmentsNotSavedException implements Exception {
  const AttachmentsNotSavedException();
}
