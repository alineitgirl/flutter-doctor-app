import 'package:health_app/features/reminders/domain/reminder.dart';

/// Планировщик уведомлений в памяти: хранит то, что запланировано сейчас.
class FakeNotificationScheduler implements NotificationScheduler {
  FakeNotificationScheduler({this.grantPermission = true});

  /// Что ответит системный диалог разрешения.
  bool grantPermission;
  bool _permitted = false;
  int permissionRequests = 0;
  int cancelAllCalls = 0;

  List<ScheduledNotification> scheduled = const [];

  @override
  Future<void> initialize({
    required void Function(String payload) onOpen,
  }) async {}

  @override
  Future<bool> requestPermission() async {
    permissionRequests++;
    _permitted = grantPermission;
    return _permitted;
  }

  @override
  Future<bool> isPermitted() async => _permitted;

  @override
  Future<void> replaceAll(List<ScheduledNotification> notifications) async {
    scheduled = List.unmodifiable(notifications);
  }

  @override
  Future<void> cancelAll() async {
    cancelAllCalls++;
    scheduled = const [];
  }
}
