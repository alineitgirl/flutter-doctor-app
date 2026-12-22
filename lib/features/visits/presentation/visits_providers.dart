import 'dart:typed_data';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/config/env.dart';
import '../../../core/supabase/supabase_providers.dart';
import '../../auth/presentation/auth_providers.dart';
import '../../../core/providers/clock_provider.dart';
import '../data/demo_visits_repository.dart';
import '../data/supabase_visits_repository.dart';
import '../domain/visit.dart';
import '../domain/visit_attachment.dart';
import '../domain/visits_calculator.dart';
import '../domain/visits_repository.dart';

part 'visits_providers.g.dart';

/// Пересоздаётся при смене пользователя, вместе с ним — журнал в памяти.
@Riverpod(keepAlive: true)
VisitsRepository visitsRepository(Ref ref) {
  ref.watch(currentUserIdProvider);
  return Env.hasSupabase
      ? SupabaseVisitsRepository(ref.watch(supabaseClientProvider))
      : DemoVisitsRepository(clock: ref.watch(clockProvider));
}

/// Журнал визитов, отсортированный от новых к старым.
@Riverpod(keepAlive: true)
class VisitsController extends _$VisitsController {
  VisitsRepository get _repo => ref.read(visitsRepositoryProvider);

  @override
  Future<List<Visit>> build() async =>
      sortedByDateDesc(await ref.watch(visitsRepositoryProvider).visits());

  /// Создаёт визит и загружает [files].
  ///
  /// Если визит сохранён, а часть файлов нет, журнал всё равно обновляется,
  /// а наружу уходит [AttachmentsNotSavedException].
  Future<Visit> add(
    VisitDraft draft, {
    List<AttachmentUpload> files = const [],
  }) async {
    final created = await _repo.add(draft);
    final (uploaded, failed) = await _upload(created.id, files);
    final visit = created.copyWith(
      attachments: [...created.attachments, ...uploaded],
    );
    final current = await future;
    state = AsyncData(sortedByDateDesc([...current, visit]));
    if (failed) throw const AttachmentsNotSavedException();
    return visit;
  }

  /// Сохраняет поля визита, удаляет [removed] и загружает [added].
  Future<void> save(
    Visit visit, {
    List<AttachmentUpload> added = const [],
    List<VisitAttachment> removed = const [],
  }) async {
    final saved = await _repo.update(visit);

    var failed = false;
    final deleted = <VisitAttachment>{};
    for (final a in removed) {
      try {
        await _repo.deleteAttachment(a);
        deleted.add(a);
      } catch (_) {
        failed = true;
      }
    }
    final (uploaded, uploadFailed) = await _upload(saved.id, added);

    final result = saved.copyWith(
      attachments: [
        for (final a in saved.attachments)
          if (!deleted.contains(a)) a,
        ...uploaded,
      ],
    );
    final current = await future;
    state = AsyncData(
      sortedByDateDesc([
        for (final v in current) v.id == result.id ? result : v,
      ]),
    );
    if (failed || uploadFailed) throw const AttachmentsNotSavedException();
  }

  Future<(List<VisitAttachment>, bool)> _upload(
    String visitId,
    List<AttachmentUpload> files,
  ) async {
    final uploaded = <VisitAttachment>[];
    var failed = false;
    for (final f in files) {
      try {
        uploaded.add(await _repo.addAttachment(visitId, f));
      } catch (_) {
        failed = true;
      }
    }
    return (uploaded, failed);
  }

  Future<void> delete(String id) async {
    await _repo.delete(id);
    final current = await future;
    state = AsyncData([
      for (final v in current)
        if (v.id != id) v,
    ]);
  }
}

/// Визит по id (для формы редактирования); `null`, если не найден.
@riverpod
Future<Visit?> visitById(Ref ref, String id) async {
  final visits = await ref.watch(visitsControllerProvider.future);
  for (final v in visits) {
    if (v.id == id) return v;
  }
  return null;
}

/// Содержимое файла для просмотра; освобождается, когда экран закрыт.
@riverpod
Future<Uint8List> attachmentBytes(Ref ref, VisitAttachment attachment) =>
    ref.watch(visitsRepositoryProvider).downloadAttachment(attachment);
