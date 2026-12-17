import 'package:freezed_annotation/freezed_annotation.dart';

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

    /// Вложения (пока только имена; файлы появятся вместе со Storage).
    @Default(<String>[]) List<String> attachments,
  }) = _Visit;

  /// «Терапевт, Н. Попеску» или просто специальность.
  String get title => doctor == null ? specialty : '$specialty, $doctor';
}

/// Данные визита до сохранения (без id).
@freezed
abstract class VisitDraft with _$VisitDraft {
  const factory VisitDraft({
    required DateTime date,
    String? ruleId,
    required String specialty,
    String? doctor,
    String? clinic,
    String? conclusion,
    @Default(<String>[]) List<String> attachments,
  }) = _VisitDraft;
}
