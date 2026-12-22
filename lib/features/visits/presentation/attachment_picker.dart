import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/visit_attachment.dart';

part 'attachment_picker.g.dart';

enum AttachmentSource { camera, gallery, pdf }

/// Выбор файла на устройстве. Отдельный интерфейс, чтобы в тестах не
/// обращаться к платформенным плагинам.
abstract interface class AttachmentPicker {
  /// Выбранный файл или `null`, если пользователь передумал.
  Future<AttachmentUpload?> pick(AttachmentSource source);
}

@Riverpod(keepAlive: true)
AttachmentPicker attachmentPicker(Ref ref) => const DeviceAttachmentPicker();

class DeviceAttachmentPicker implements AttachmentPicker {
  const DeviceAttachmentPicker();

  @override
  Future<AttachmentUpload?> pick(AttachmentSource source) async {
    switch (source) {
      case AttachmentSource.camera:
      case AttachmentSource.gallery:
        // Сжимаем фото: заключение читается и в 2560 px, а файл в разы меньше.
        final image = await ImagePicker().pickImage(
          source: source == AttachmentSource.camera
              ? ImageSource.camera
              : ImageSource.gallery,
          maxWidth: 2560,
          maxHeight: 2560,
          imageQuality: 85,
        );
        if (image == null) return null;
        return _upload(image.name, await image.readAsBytes());
      case AttachmentSource.pdf:
        final file = await FilePicker.pickFile(
          type: FileType.custom,
          allowedExtensions: const ['pdf'],
        );
        if (file == null) return null;
        return _upload(file.name, await file.readAsBytes());
    }
  }

  static AttachmentUpload _upload(String name, List<int> bytes) =>
      AttachmentUpload(
        fileName: name,
        bytes: bytes is Uint8List ? bytes : Uint8List.fromList(bytes),
        // Неподдерживаемый формат отсеет validateAttachment.
        mimeType: attachmentMimeType(name) ?? 'application/octet-stream',
      );
}
