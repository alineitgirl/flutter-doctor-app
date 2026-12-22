import '../../meds/domain/dose_time.dart';

/// Этап напоминания об осмотре относительно срока.
enum CheckupStage {
  /// За месяц до срока (статус «скоро»).
  soon,

  /// В день срока.
  due,

  /// После срока, раз в неделю.
  overdue,
}

/// О чём напоминание. Тексты собирает presentation с учётом языка.
sealed class ReminderSubject {
  const ReminderSubject();
}

final class DoseReminder extends ReminderSubject {
  const DoseReminder({
    required this.medicationId,
    required this.medicationName,
    required this.dosage,
    required this.time,
  });

  final String medicationId;
  final String medicationName;
  final String dosage;
  final DoseTime time;
}

final class CheckupReminder extends ReminderSubject {
  const CheckupReminder({
    required this.ruleId,
    required this.ruleTitle,
    required this.stage,
  });

  final String ruleId;
  final String ruleTitle;
  final CheckupStage stage;
}

/// Напоминание в момент [at] (местное время устройства).
class Reminder {
  const Reminder({required this.id, required this.at, required this.subject});

  /// Стабильный id уведомления: одно и то же событие всегда получает один
  /// id, поэтому повторное планирование заменяет, а не дублирует.
  final int id;
  final DateTime at;
  final ReminderSubject subject;
}

/// Готовое к показу уведомление.
class ScheduledNotification {
  const ScheduledNotification({
    required this.id,
    required this.at,
    required this.title,
    required this.body,
    required this.payload,
  });

  final int id;
  final DateTime at;
  final String title;
  final String body;

  /// Маршрут, который откроется по нажатию.
  final String payload;
}

/// Планирование локальных уведомлений; реализация — в data.
abstract interface class NotificationScheduler {
  /// Готовит плагин; [onOpen] вызывается с payload нажатого уведомления,
  /// в том числе если приложение было запущено этим нажатием.
  Future<void> initialize({required void Function(String payload) onOpen});

  /// Системное разрешение на уведомления (Android 13+). `true`, если дано.
  Future<bool> requestPermission();

  /// Разрешены ли уведомления в настройках телефона.
  Future<bool> isPermitted();

  /// Отменяет все запланированные и планирует [notifications].
  Future<void> replaceAll(List<ScheduledNotification> notifications);

  Future<void> cancelAll();
}
