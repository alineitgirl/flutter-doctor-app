/// Преобразования типов PostgreSQL ⇄ Dart для строк PostgREST.
library;

/// `date` («2026-12-17») → UTC-полночь, как `dateOnly`.
DateTime parsePgDate(Object? value) {
  final d = DateTime.parse(value! as String);
  return DateTime.utc(d.year, d.month, d.day);
}

/// Дата без времени → «2026-12-17».
String formatPgDate(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}-'
    '${date.month.toString().padLeft(2, '0')}-'
    '${date.day.toString().padLeft(2, '0')}';

/// `numeric` приходит числом JSON (иногда строкой).
double parsePgNumeric(Object? value) => switch (value) {
  final num n => n.toDouble(),
  final String s => double.parse(s),
  _ => throw FormatException('Not a numeric: ${value.runtimeType}'),
};

double? parsePgNumericOrNull(Object? value) =>
    value == null ? null : parsePgNumeric(value);
