import 'dart:typed_data';

import '../../../core/errors/failure.dart';
import '../../../core/utils/date_utils.dart';
import '../domain/visit.dart';
import '../domain/visit_attachment.dart';
import '../domain/visits_repository.dart';

/// Демо-журнал до подключения Supabase; изменения живут в памяти.
///
/// Даты считаются от текущего дня так, чтобы план выглядел как на макете:
/// окулист просрочен, стоматолог «скоро», остальные 9 пунктов в порядке.
class DemoVisitsRepository implements VisitsRepository {
  DemoVisitsRepository({required this.clock}) {
    final today = dateOnly(clock());
    DateTime monthsAgo(int m) => addMonths(today, -m);

    Visit v(
      String ruleId,
      String specialty,
      DateTime date, {
      String? doctor,
      String? clinic,
      String? conclusion,
      List<String> attachments = const [],
    }) => Visit(
      id: 'demo-$ruleId',
      date: date,
      ruleId: ruleId,
      specialty: specialty,
      doctor: doctor,
      clinic: clinic,
      conclusion: conclusion,
      attachments: [
        for (final name in attachments)
          VisitAttachment(
            id: 'demo-$ruleId-$name',
            fileName: name,
            storagePath: 'demo/demo-$ruleId/$name',
          ),
      ],
    );

    _visits.addAll([
      v(
        'therapist',
        'Терапевт',
        monthsAgo(8),
        doctor: 'Н. Попеску',
        clinic: 'Поликлиника №2',
        conclusion: 'Общий осмотр, направление на анализ крови. Повторный визит через год.',
        attachments: const ['napravlenie.pdf', 'zaklyuchenie.jpg'],
      ),
      v(
        'ophthalmologist',
        'Окулист',
        monthsAgo(14),
        doctor: 'Е. Мунтяну',
        clinic: 'Офтальмологический центр',
        conclusion: 'Зрение стабильно, контроль через год.',
      ),
      v(
        'dentist',
        'Стоматолог',
        monthsAgo(6).add(const Duration(days: 14)),
        doctor: 'А. Чебан',
        clinic: 'Dental Plus',
        conclusion: 'Профессиональная чистка, контроль через 6 месяцев.',
        attachments: const ['snimok.jpg'],
      ),
      v(
        'blood_test',
        'Анализ крови',
        monthsAgo(9),
        clinic: 'Лаборатория Synevo',
      ),
      v(
        'dermatologist',
        'Дерматолог',
        monthsAgo(4),
        doctor: 'И. Руссу',
        clinic: 'Клиника «Медлайф»',
        conclusion: 'Осмотр родинок, изменений нет.',
      ),
      v('ecg', 'ЭКГ', monthsAgo(5), clinic: 'Поликлиника №2'),
      v('fluorography', 'Флюорография', monthsAgo(3), clinic: 'Поликлиника №2'),
      v('gynecologist', 'Гинеколог', monthsAgo(6), clinic: 'Клиника «Медлайф»'),
      v(
        'urine_test',
        'Анализ мочи',
        monthsAgo(9),
        clinic: 'Лаборатория Synevo',
      ),
      v('glucose', 'Глюкоза крови', monthsAgo(7), clinic: 'Лаборатория Synevo'),
      v('blood_pressure', 'Давление', monthsAgo(2), conclusion: '120/80'),
      // Визит вне плана: на статусы не влияет.
      Visit(
        id: 'demo-neurologist',
        date: monthsAgo(5),
        specialty: 'Невролог',
        doctor: 'В. Боршевски',
        clinic: 'Поликлиника №2',
        conclusion: 'Головные боли напряжения, рекомендован режим сна.',
      ),
    ]);
  }

  final DateTime Function() clock;
  final List<Visit> _visits = [];

  /// Содержимое файлов, загруженных в этом сеансе. У демо-вложений файлов
  /// нет — как у записей из seed без объектов в Storage.
  final Map<String, Uint8List> _files = {};
  int _nextId = 1;

  @override
  Future<List<Visit>> visits() async => List.unmodifiable(_visits);

  @override
  Future<Visit> add(VisitDraft draft) async {
    final visit = Visit(
      id: 'visit-${_nextId++}',
      date: dateOnly(draft.date),
      ruleId: draft.ruleId,
      specialty: draft.specialty,
      doctor: draft.doctor,
      clinic: draft.clinic,
      conclusion: draft.conclusion,
      remindNext: draft.remindNext,
    );
    _visits.add(visit);
    return visit;
  }

  @override
  Future<Visit> update(Visit visit) async {
    final i = _visits.indexWhere((v) => v.id == visit.id);
    if (i < 0) throw StateError('Visit ${visit.id} not found');
    // Как в Supabase: вложения меняются только своими методами.
    final saved = visit.copyWith(
      date: dateOnly(visit.date),
      attachments: _visits[i].attachments,
    );
    _visits[i] = saved;
    return saved;
  }

  @override
  Future<void> delete(String id) async {
    for (final v in _visits.where((v) => v.id == id)) {
      for (final a in v.attachments) {
        _files.remove(a.id);
      }
    }
    _visits.removeWhere((v) => v.id == id);
  }

  void _updateAttachments(
    String visitId,
    List<VisitAttachment> Function(List<VisitAttachment>) change,
  ) {
    final i = _visits.indexWhere((v) => v.id == visitId);
    if (i < 0) throw StateError('Visit $visitId not found');
    _visits[i] = _visits[i].copyWith(
      attachments: change(_visits[i].attachments),
    );
  }

  @override
  Future<VisitAttachment> addAttachment(
    String visitId,
    AttachmentUpload file,
  ) async {
    final attachment = VisitAttachment(
      id: 'file-${_nextId++}',
      fileName: file.fileName,
      storagePath: 'demo/$visitId/${file.fileName}',
    );
    _updateAttachments(visitId, (list) => [...list, attachment]);
    _files[attachment.id] = file.bytes;
    return attachment;
  }

  @override
  Future<void> deleteAttachment(VisitAttachment attachment) async {
    for (final v in _visits) {
      if (v.attachments.contains(attachment)) {
        _updateAttachments(v.id, (list) => [...list]..remove(attachment));
      }
    }
    _files.remove(attachment.id);
  }

  @override
  Future<Uint8List> downloadAttachment(VisitAttachment attachment) async =>
      _files[attachment.id] ?? (throw const NotFoundFailure());
}
