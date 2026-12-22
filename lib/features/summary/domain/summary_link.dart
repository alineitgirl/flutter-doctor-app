import 'dart:typed_data';

/// Временная ссылка на загруженную сводку (для QR).
class SummaryLink {
  const SummaryLink({required this.url, required this.expiresAt});

  final Uri url;
  final DateTime expiresAt;
}

/// Срок действия ссылки на сводку.
const summaryLinkLifetime = Duration(hours: 24);

/// Публикация PDF-сводки по временной ссылке.
abstract interface class SummaryLinkRepository {
  /// Загружает [pdf] вместо прежней сводки и возвращает подписанную ссылку.
  /// Бросает [UnsupportedError], если хранилище не подключено.
  Future<SummaryLink> create(Uint8List pdf, {required DateTime now});

  /// Удаляет загруженную сводку: ссылка перестаёт работать.
  Future<void> revoke();
}

/// Отправка файла через системный share sheet.
abstract interface class SummarySharer {
  Future<void> sharePdf(Uint8List pdf, {required String fileName});
}
