import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/features/visits/domain/visit.dart';
import 'package:health_app/features/visits/domain/visit_attachment.dart';
import 'package:health_app/features/visits/domain/visits_calculator.dart';

Visit _visit(
  String id,
  DateTime date, {
  String? ruleId,
  List<String> attachments = const [],
}) => Visit(
  id: id,
  date: date,
  ruleId: ruleId,
  specialty: 'Врач',
  attachments: [
    for (final name in attachments)
      VisitAttachment(id: name, fileName: name, storagePath: 'u/$id/$name'),
  ],
);

void main() {
  final today = DateTime.utc(2026, 12, 17);

  group('lastVisitsByRule', () {
    test(
      'takes the latest visit per rule and skips visits outside the plan',
      () {
        final records = lastVisitsByRule([
          _visit('a', DateTime.utc(2025, 3, 1), ruleId: 'dentist'),
          _visit('b', DateTime.utc(2026, 6, 1), ruleId: 'dentist'),
          _visit('c', DateTime.utc(2026, 1, 1), ruleId: 'dentist'),
          _visit('d', DateTime.utc(2026, 2, 1), ruleId: 'therapist'),
          _visit('e', DateTime.utc(2026, 12, 1)),
        ]);

        final byRule = {for (final r in records) r.ruleId: r.lastDoneAt};
        expect(byRule, {
          'dentist': DateTime.utc(2026, 6, 1),
          'therapist': DateTime.utc(2026, 2, 1),
        });
      },
    );

    test('empty journal gives no records', () {
      expect(lastVisitsByRule(const []), isEmpty);
    });
  });

  test('sortedByDateDesc puts newest first and breaks ties by id', () {
    final sorted = sortedByDateDesc([
      _visit('b', DateTime.utc(2026, 5, 1)),
      _visit('c', DateTime.utc(2026, 1, 1)),
      _visit('a', DateTime.utc(2026, 5, 1)),
      _visit('d', DateTime.utc(2026, 9, 1)),
    ]);

    expect(sorted.map((v) => v.id), ['d', 'a', 'b', 'c']);
  });

  group('visitStats', () {
    test('counts visits within the last 365 days', () {
      final stats = visitStats([
        _visit('today', today),
        _visit('364', today.subtract(const Duration(days: 364))),
        _visit('365', today.subtract(const Duration(days: 365))),
      ], today);

      expect(stats.lastYear, 2);
    });

    test('counts visits with documents regardless of age', () {
      final stats = visitStats([
        _visit('a', today, attachments: const ['a.pdf', 'b.jpg']),
        _visit('b', DateTime.utc(2020, 1, 1), attachments: const ['c.pdf']),
        _visit('c', today),
      ], today);

      expect(stats.withDocuments, 2);
    });
  });

  test('title joins specialty and doctor', () {
    expect(
      Visit(
        id: '1',
        date: today,
        specialty: 'Терапевт',
        doctor: 'Н. Попеску',
      ).title,
      'Терапевт, Н. Попеску',
    );
    expect(_visit('2', today).title, 'Врач');
  });
}
