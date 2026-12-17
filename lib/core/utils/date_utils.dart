/// Дата без времени (UTC-полночь), чтобы сравнения не зависели от часов.
DateTime dateOnly(DateTime d) => DateTime.utc(d.year, d.month, d.day);

int _daysInMonth(int year, int month) => DateTime.utc(year, month + 1, 0).day;

/// Календарное прибавление месяцев с обрезкой дня: 31 янв + 1 = 28/29 фев.
DateTime addMonths(DateTime date, int months) {
  final total = date.year * 12 + (date.month - 1) + months;
  final year = total ~/ 12;
  final month = total % 12 + 1;
  final day = date.day.clamp(1, _daysInMonth(year, month));
  return DateTime.utc(year, month, day);
}

/// Число полных календарных месяцев от [from] до [to] (не меньше 0).
int fullMonthsBetween(DateTime from, DateTime to) {
  var months = (to.year - from.year) * 12 + (to.month - from.month);
  if (to.day < from.day) months--;
  return months < 0 ? 0 : months;
}

/// Целых дней между датами (по календарю, без учёта времени).
int daysBetween(DateTime from, DateTime to) =>
    dateOnly(to).difference(dateOnly(from)).inDays;
