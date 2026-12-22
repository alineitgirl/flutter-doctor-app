import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/features/visits/data/visit_mapper.dart';
import 'package:health_app/features/visits/domain/visit.dart';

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
        {'file_name': 'a.pdf'},
        {'file_name': 'b.jpg'},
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
        attachments: const ['a.pdf', 'b.jpg'],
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

  test('draft to row has no id, user or attachments', () {
    final row = visitDraftToRow(
      VisitDraft(
        date: DateTime.utc(2026, 12, 17),
        ruleId: 'ophthalmologist',
        specialty: 'Окулист',
        conclusion: 'Норма',
        attachments: const ['x.jpg'],
      ),
    );

    expect(row, {
      'date': '2026-12-17',
      'rule_id': 'ophthalmologist',
      'specialty': 'Окулист',
      'doctor': null,
      'clinic': null,
      'conclusion': 'Норма',
    });
  });
}
