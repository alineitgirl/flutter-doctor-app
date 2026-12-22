import 'dart:typed_data';

import 'package:health_app/features/summary/domain/summary_link.dart';

/// Share sheet в памяти: запоминает последний отправленный файл.
class FakeSummarySharer implements SummarySharer {
  Uint8List? lastPdf;
  String? lastFileName;

  @override
  Future<void> sharePdf(Uint8List pdf, {required String fileName}) async {
    lastPdf = pdf;
    lastFileName = fileName;
  }
}

/// Хранилище сводок в памяти; [available] = false — как без Supabase.
class FakeSummaryLinkRepository implements SummaryLinkRepository {
  FakeSummaryLinkRepository({this.available = true});

  final bool available;
  Uint8List? stored;
  int revokeCalls = 0;

  @override
  Future<SummaryLink> create(Uint8List pdf, {required DateTime now}) async {
    if (!available) throw UnsupportedError('no storage');
    stored = pdf;
    return SummaryLink(
      url: Uri.parse('https://example.test/s/abc.pdf?token=t'),
      expiresAt: now.add(summaryLinkLifetime),
    );
  }

  @override
  Future<void> revoke() async {
    revokeCalls++;
    stored = null;
  }
}
