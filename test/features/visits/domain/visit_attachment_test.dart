import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/features/visits/domain/visit_attachment.dart';

AttachmentUpload _file(String name, int size) => AttachmentUpload(
  fileName: name,
  bytes: Uint8List(size),
  mimeType: attachmentMimeType(name) ?? 'application/octet-stream',
);

void main() {
  test('mime type and kind by extension', () {
    expect(attachmentMimeType('scan.JPG'), 'image/jpeg');
    expect(attachmentMimeType('photo.heic'), 'image/heic');
    expect(attachmentMimeType('report.pdf'), 'application/pdf');
    expect(attachmentMimeType('notes.docx'), isNull);
    expect(attachmentMimeType('no-extension'), isNull);
    expect(attachmentKind('report.PDF'), AttachmentKind.pdf);
    expect(attachmentKind('scan.png'), AttachmentKind.image);
  });

  test('validation', () {
    expect(validateAttachment(_file('a.jpg', 1000), currentCount: 0), isNull);
    expect(
      validateAttachment(_file('a.docx', 1000), currentCount: 0),
      AttachmentProblem.unsupported,
    );
    expect(
      validateAttachment(
        _file('a.pdf', maxAttachmentBytes + 1),
        currentCount: 0,
      ),
      AttachmentProblem.tooLarge,
    );
    expect(
      validateAttachment(
        _file('a.pdf', maxAttachmentBytes),
        currentCount: maxAttachmentsPerVisit - 1,
      ),
      isNull,
    );
    expect(
      validateAttachment(
        _file('a.pdf', 10),
        currentCount: maxAttachmentsPerVisit,
      ),
      AttachmentProblem.tooMany,
    );
  });
}
