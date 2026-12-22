import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../domain/reminder.dart';

/// Локальные уведомления через flutter_local_notifications. Работают без
/// сети; после перезагрузки телефона их восстанавливает boot receiver.
class LocalNotificationScheduler implements NotificationScheduler {
  LocalNotificationScheduler({
    required this.channelName,
    required this.channelDescription,
  });

  /// Название и описание канала в системных настройках (на языке
  /// приложения в момент создания канала).
  final String channelName;
  final String channelDescription;

  static const _channelId = 'reminders';

  final _plugin = FlutterLocalNotificationsPlugin();
  Future<void>? _initialized;

  /// Операции выполняются по очереди: иначе cancelAll одного пересчёта
  /// мог бы снять уведомления, только что поставленные другим.
  Future<void> _queue = Future.value();

  AndroidFlutterLocalNotificationsPlugin? get _android => _plugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >();

  @override
  Future<void> initialize({required void Function(String payload) onOpen}) =>
      _initialized ??= _init(onOpen);

  Future<void> _init(void Function(String payload) onOpen) async {
    tz_data.initializeTimeZones();
    try {
      final local = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(local.identifier));
    } on Exception {
      // Неизвестный пояс: остаётся UTC, время приёма может сместиться.
    }

    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('ic_stat_reminder'),
      ),
      onDidReceiveNotificationResponse: (response) {
        final payload = response.payload;
        if (payload != null) onOpen(payload);
      },
    );

    // Приложение запущено нажатием на уведомление.
    final launch = await _plugin.getNotificationAppLaunchDetails();
    final payload = launch?.notificationResponse?.payload;
    if (launch?.didNotificationLaunchApp == true && payload != null) {
      onOpen(payload);
    }
  }

  @override
  Future<bool> requestPermission() async =>
      await _android?.requestNotificationsPermission() ?? true;

  @override
  Future<bool> isPermitted() async =>
      await _android?.areNotificationsEnabled() ?? true;

  @override
  Future<void> cancelAll() => _enqueue(_plugin.cancelAll);

  @override
  Future<void> replaceAll(List<ScheduledNotification> notifications) =>
      _enqueue(() async {
        await _plugin.cancelAll();
        if (notifications.isEmpty) return;

        // Точное время, только если система разрешила; иначе Android может
        // сдвинуть уведомление на несколько минут.
        final mode = await _android?.canScheduleExactNotifications() == true
            ? AndroidScheduleMode.exactAllowWhileIdle
            : AndroidScheduleMode.inexactAllowWhileIdle;

        final details = NotificationDetails(
          android: AndroidNotificationDetails(
            _channelId,
            channelName,
            channelDescription: channelDescription,
            importance: Importance.high,
            priority: Priority.high,
            category: AndroidNotificationCategory.reminder,
            // На экране блокировки содержимое скрыто: названия лекарств и
            // врачей — медицинские данные.
            visibility: NotificationVisibility.private,
          ),
        );

        for (final n in notifications) {
          await _plugin.zonedSchedule(
            id: n.id,
            scheduledDate: tz.TZDateTime(
              tz.local,
              n.at.year,
              n.at.month,
              n.at.day,
              n.at.hour,
              n.at.minute,
            ),
            notificationDetails: details,
            androidScheduleMode: mode,
            title: n.title,
            body: n.body,
            payload: n.payload,
          );
        }
      });

  Future<void> _enqueue(Future<void> Function() task) {
    final next = _queue.then((_) => task());
    // Ошибка одной операции не должна блокировать следующие.
    _queue = next.catchError((Object _) {});
    return next;
  }
}
