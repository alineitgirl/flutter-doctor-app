import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/app/routes.dart';
import 'package:health_app/core/providers/clock_provider.dart';
import 'package:health_app/features/visits/data/demo_visits_repository.dart';
import 'package:health_app/features/visits/domain/visit.dart';
import 'package:health_app/features/visits/domain/visit_attachment.dart';
import 'package:health_app/features/visits/presentation/attachment_picker.dart';
import 'package:health_app/features/visits/presentation/visits_providers.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/pump_app.dart';

/// PNG 1×1, чтобы просмотрщик мог декодировать картинку.
final _png = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNkYAAAAAYAAjCB0C8AAAAASUVORK5CYII=',
);

class _FakePicker implements AttachmentPicker {
  _FakePicker(this.file);

  final AttachmentUpload? file;
  final sources = <AttachmentSource>[];

  @override
  Future<AttachmentUpload?> pick(AttachmentSource source) async {
    sources.add(source);
    return file;
  }
}

AttachmentUpload _upload(String name, [Uint8List? bytes]) => AttachmentUpload(
  fileName: name,
  bytes: bytes ?? _png,
  mimeType: attachmentMimeType(name) ?? 'application/octet-stream',
);

Future<ProviderContainer> _pumpForm(
  WidgetTester tester,
  String location,
  _FakePicker picker,
) => pumpAppAt(
  tester,
  location,
  overrides: [attachmentPickerProvider.overrideWithValue(picker)],
);

Future<void> _attach(WidgetTester tester, String option) async {
  final button = find.text('Прикрепить заключение или снимок');
  await tester.ensureVisible(button);
  await tester.pumpAndSettle();
  await tester.tap(button);
  await tester.pumpAndSettle();
  await tester.tap(find.text(option));
  await tester.pumpAndSettle();
}

Visit _visitBy(ProviderContainer c, String doctor) => c
    .read(visitsControllerProvider)
    .requireValue
    .firstWhere((v) => v.doctor == doctor);

void main() {
  testWidgets('photo is attached to a new visit and uploaded on save', (
    tester,
  ) async {
    final picker = _FakePicker(_upload('zaklyuchenie.jpg'));
    final container = await _pumpForm(tester, AppRoutes.newVisit, picker);

    await tester.tap(find.byKey(const Key('visit-specialty')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Окулист').last);
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('visit-doctor')), 'Е. Мунтяну');

    await _attach(tester, 'Выбрать фото');
    expect(picker.sources, [AttachmentSource.gallery]);
    expect(find.text('zaklyuchenie.jpg'), findsOneWidget);
    expect(find.textContaining('Загрузится при сохранении'), findsOneWidget);

    // Новый файл можно посмотреть до загрузки.
    await tester.tap(find.text('zaklyuchenie.jpg'));
    await tester.pumpAndSettle();
    expect(find.byType(InteractiveViewer), findsOneWidget);
    await tester.tap(find.byType(CloseButton));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('visit-save')));
    await tester.pumpAndSettle();

    final visit = _visitBy(container, 'Е. Мунтяну');
    expect(visit.attachments.map((a) => a.fileName), ['zaklyuchenie.jpg']);
    final bytes = await container.read(
      attachmentBytesProvider(visit.attachments.single).future,
    );
    expect(bytes, _png);
  });

  testWidgets('removed attachment is deleted on save', (tester) async {
    final container = await _pumpForm(
      tester,
      AppRoutes.editVisit('demo-therapist'),
      _FakePicker(null),
    );

    final remove = find.byTooltip('Убрать файл napravlenie.pdf');
    await tester.ensureVisible(remove);
    await tester.pumpAndSettle();
    await tester.tap(remove);
    await tester.pumpAndSettle();
    expect(find.text('napravlenie.pdf'), findsNothing);

    await tester.tap(find.byKey(const Key('visit-save')));
    await tester.pumpAndSettle();

    expect(
      _visitBy(container, 'Н. Попеску').attachments.map((a) => a.fileName),
      ['zaklyuchenie.jpg'],
    );
  });

  testWidgets('unsupported file is rejected', (tester) async {
    await _pumpForm(
      tester,
      AppRoutes.newVisit,
      _FakePicker(_upload('notes.docx')),
    );

    await _attach(tester, 'Выбрать PDF');

    expect(
      find.text('Можно прикрепить фото (JPG, PNG, HEIC) или PDF'),
      findsOneWidget,
    );
    expect(find.text('notes.docx'), findsNothing);
  });

  testWidgets('stored attachment without a file shows a message', (
    tester,
  ) async {
    await _pumpForm(
      tester,
      AppRoutes.editVisit('demo-dentist'),
      _FakePicker(null),
    );

    final tile = find.text('snimok.jpg');
    await tester.ensureVisible(tile);
    await tester.pumpAndSettle();
    await tester.tap(tile);
    await tester.pumpAndSettle();

    expect(find.text('Файл не найден в хранилище'), findsOneWidget);
  });

  test('failed upload keeps the visit and reports it', () async {
    final container = ProviderContainer(
      overrides: [
        clockProvider.overrideWithValue(() => testNow),
        visitsRepositoryProvider.overrideWithValue(
          _FailingUploads(clock: () => testNow),
        ),
      ],
    );
    addTearDown(container.dispose);
    await container.read(visitsControllerProvider.future);

    await expectLater(
      container
          .read(visitsControllerProvider.notifier)
          .add(
            VisitDraft(
              date: DateTime.utc(2026, 12, 17),
              specialty: 'Невролог',
              doctor: 'Тест',
            ),
            files: [_upload('a.jpg')],
          ),
      throwsA(isA<AttachmentsNotSavedException>()),
    );

    final saved = _visitBy(container, 'Тест');
    expect(saved.attachments, isEmpty);
  });
}

class _FailingUploads extends DemoVisitsRepository {
  _FailingUploads({required super.clock});

  @override
  Future<VisitAttachment> addAttachment(
    String visitId,
    AttachmentUpload file,
  ) async => throw Exception('upload failed');
}
