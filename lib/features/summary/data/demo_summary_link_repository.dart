import 'dart:typed_data';

import '../domain/summary_link.dart';

/// Без Supabase загрузить сводку некуда: ссылка недоступна.
class DemoSummaryLinkRepository implements SummaryLinkRepository {
  const DemoSummaryLinkRepository();

  @override
  Future<SummaryLink> create(Uint8List pdf, {required DateTime now}) =>
      Future.error(UnsupportedError('Storage is not configured'));

  @override
  Future<void> revoke() async {}
}
