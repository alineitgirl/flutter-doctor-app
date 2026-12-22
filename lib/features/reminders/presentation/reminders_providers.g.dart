// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reminders_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(notificationScheduler)
final notificationSchedulerProvider = NotificationSchedulerProvider._();

final class NotificationSchedulerProvider
    extends
        $FunctionalProvider<
          NotificationScheduler,
          NotificationScheduler,
          NotificationScheduler
        >
    with $Provider<NotificationScheduler> {
  NotificationSchedulerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationSchedulerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationSchedulerHash();

  @$internal
  @override
  $ProviderElement<NotificationScheduler> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NotificationScheduler create(Ref ref) {
    return notificationScheduler(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NotificationScheduler value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NotificationScheduler>(value),
    );
  }
}

String _$notificationSchedulerHash() =>
    r'de007fc18c02839704c85953d1e9d0ad8acc651c';

/// Разрешены ли уведомления в настройках телефона (для подписи в профиле).

@ProviderFor(notificationsPermitted)
final notificationsPermittedProvider = NotificationsPermittedProvider._();

/// Разрешены ли уведомления в настройках телефона (для подписи в профиле).

final class NotificationsPermittedProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, FutureOr<bool>>
    with $FutureModifier<bool>, $FutureProvider<bool> {
  /// Разрешены ли уведомления в настройках телефона (для подписи в профиле).
  NotificationsPermittedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationsPermittedProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationsPermittedHash();

  @$internal
  @override
  $FutureProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<bool> create(Ref ref) {
    return notificationsPermitted(ref);
  }
}

String _$notificationsPermittedHash() =>
    r'e5dd374ea36f5e6978b8c6958fc2b43da8a00a52';

/// Держит запланированные уведомления в соответствии с данными.
///
/// Пересчитывается при изменении лекарств, отметок, визитов, плана, языка
/// и настройки «Уведомления». Без входа или с выключенной настройкой все
/// уведомления снимаются — на общем телефоне не придут чужие.

@ProviderFor(remindersSync)
final remindersSyncProvider = RemindersSyncProvider._();

/// Держит запланированные уведомления в соответствии с данными.
///
/// Пересчитывается при изменении лекарств, отметок, визитов, плана, языка
/// и настройки «Уведомления». Без входа или с выключенной настройкой все
/// уведомления снимаются — на общем телефоне не придут чужие.

final class RemindersSyncProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  /// Держит запланированные уведомления в соответствии с данными.
  ///
  /// Пересчитывается при изменении лекарств, отметок, визитов, плана, языка
  /// и настройки «Уведомления». Без входа или с выключенной настройкой все
  /// уведомления снимаются — на общем телефоне не придут чужие.
  RemindersSyncProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'remindersSyncProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$remindersSyncHash();

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    return remindersSync(ref);
  }
}

String _$remindersSyncHash() => r'1e241947d3b8a009f6dae3ffc61c59c227555941';
