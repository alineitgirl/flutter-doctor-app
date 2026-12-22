import 'package:freezed_annotation/freezed_annotation.dart';

import 'visit_attachment.dart';

part 'visit.freezed.dart';

/// Визит к врачу или обследование.
@freezed
abstract class Visit with _$Visit {
  const Visit._();

  const factory Visit({
    required String id,

    /// Дата визита (только дата, UTC).
    required DateTime date,

    /// Правило плана, к которому относится визит; `null` — вне плана.
    String? ruleId,

    /// Название специальности на момент визита («Терапевт»).
    required String specialty,
    String? doctor,
    String? clinic,
    String? conclusion,

    @Default(<VisitAttachment>[]) List<VisitAttachment> attachments,

    /// Напоминать о следующем осмотре по правилу плана (макет 10).
    @Default(true) bool remindNext,
  }) = _Visit;

  /// «Терапевт, Н. Попеску» или просто специальность.
  String get title => doctor == null ? specialty : '$specialty, $doctor';
}

/// Данные визита до сохранения (без id). Файлы загружаются отдельно.
@freezed
abstract class VisitDraft with _$VisitDraft {
  const factory VisitDraft({
    required DateTime date,
    String? ruleId,
    required String specialty,
    String? doctor,
    String? clinic,
    String? conclusion,
    @Default(true) bool remindNext,
  }) = _VisitDraft;
}
