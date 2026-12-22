import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/features/visits/data/visit_mapper.dart';
import 'package:health_app/features/visits/domain/visit.dart';
import 'package:health_app/features/visits/domain/visit_attachment.dart';

void main() {
  test('visit from row with attachments', () {
    final visit = visitFromRow({
      'id': 'v1',
      'date': '2026-04-17',
      'rule_id': 'therapist',
      'specialty': 'Терапевт',
      'doctor': 'Н. Попеску',
      'clinic': 'Поликлиника №2',
      'conclusion': null,
      'visit_attachments': [
        {
          'id': 'f1',
          'file_name': 'Заключение.pdf',
          'storage_path': 'u/v1/f1.pdf',
        },
        {'id': 'f2', 'file_name': 'b.jpg', 'storage_path': 'u/v1/f2.jpg'},
      ],
    });

    expect(
      visit,
      Visit(
        id: 'v1',
        date: DateTime.utc(2026, 4, 17),
        ruleId: 'therapist',
        specialty: 'Терапевт',
        doctor: 'Н. Попеску',
        clinic: 'Поликлиника №2',
        attachments: const [
          VisitAttachment(
            id: 'f1',
            fileName: 'Заключение.pdf',
            storagePath: 'u/v1/f1.pdf',
          ),
          VisitAttachment(
            id: 'f2',
            fileName: 'b.jpg',
            storagePath: 'u/v1/f2.jpg',
          ),
        ],
      ),
    );
  });

  test('visit outside the plan without attachments', () {
    final visit = visitFromRow({
      'id': 'v2',
      'date': '2026-01-05',
      'rule_id': null,
      'specialty': 'Невролог',
      'doctor': null,
      'clinic': null,
      'conclusion': null,
      'visit_attachments': <Object>[],
    });

    expect(visit.ruleId, isNull);
    expect(visit.attachments, isEmpty);
  });

  test('remind_next is read and written back', () {
    Map<String, Object?> row({Object? remind}) => {
      'id': 'v3',
      'date': '2026-01-05',
      'rule_id': 'dentist',
      'specialty': 'Стоматолог',
      'doctor': null,
      'clinic': null,
      'conclusion': null,
      'remind_next': ?remind,
      'visit_attachments': <Object>[],
    };

    final muted = visitFromRow(row(remind: false));
    expect(muted.remindNext, isFalse);
    expect(visitUpdateToRow(muted)['remind_next'], isFalse);
    // Строка без столбца (старая схема) — напоминания включены.
    expect(visitFromRow(row()).remindNext, isTrue);
  });

  test('storage path starts with the owner and the visit', () {
    expect(
      attachmentStoragePath(
        userId: 'u1',
        visitId: 'v1',
        attachmentId: 'a1',
        fileName: 'Снимок зуба.JPG',
      ),
      'u1/v1/a1.jpg',
    );
  });

  test('draft to row has no id, user or attachments', () {
    final row = visitDraftToRow(
      VisitDraft(
        date: DateTime.utc(2026, 12, 17),
        ruleId: 'ophthalmologist',
        specialty: 'Окулист',
        conclusion: 'Норма',
      ),
    );

    expect(row, {
      'date': '2026-12-17',
      'rule_id': 'ophthalmologist',
      'specialty': 'Окулист',
      'doctor': null,
      'clinic': null,
      'conclusion': 'Норма',
      'remind_next': true,
    });
  });
}
