// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meds_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Пересоздаётся при смене пользователя, вместе с ним — данные в памяти.

@ProviderFor(medsRepository)
final medsRepositoryProvider = MedsRepositoryProvider._();

/// Пересоздаётся при смене пользователя, вместе с ним — данные в памяти.

final class MedsRepositoryProvider
    extends $FunctionalProvider<MedsRepository, MedsRepository, MedsRepository>
    with $Provider<MedsRepository> {
  /// Пересоздаётся при смене пользователя, вместе с ним — данные в памяти.
  MedsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'medsRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$medsRepositoryHash();

  @$internal
  @override
  $ProviderElement<MedsRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MedsRepository create(Ref ref) {
    return medsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MedsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MedsRepository>(value),
    );
  }
}

String _$medsRepositoryHash() => r'a381fea9b03d11658b67ecb6c1fee87179e9b7e8';

/// Лекарства и отметки приёма; изменения сначала применяются локально.

@ProviderFor(MedsController)
final medsControllerProvider = MedsControllerProvider._();

/// Лекарства и отметки приёма; изменения сначала применяются локально.
final class MedsControllerProvider
    extends $AsyncNotifierProvider<MedsController, MedsState> {
  /// Лекарства и отметки приёма; изменения сначала применяются локально.
  MedsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'medsControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$medsControllerHash();

  @$internal
  @override
  MedsController create() => MedsController();
}

String _$medsControllerHash() => r'72aca342ee145cad0b637bdee4271363e3373c32';

/// Лекарства и отметки приёма; изменения сначала применяются локально.

abstract class _$MedsController extends $AsyncNotifier<MedsState> {
  FutureOr<MedsState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<MedsState>, MedsState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<MedsState>, MedsState>,
              AsyncValue<MedsState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// День, выбранный в полосе недели; по умолчанию сегодня.

@ProviderFor(SelectedMedsDay)
final selectedMedsDayProvider = SelectedMedsDayProvider._();

/// День, выбранный в полосе недели; по умолчанию сегодня.
final class SelectedMedsDayProvider
    extends $NotifierProvider<SelectedMedsDay, DateTime> {
  /// День, выбранный в полосе недели; по умолчанию сегодня.
  SelectedMedsDayProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedMedsDayProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedMedsDayHash();

  @$internal
  @override
  SelectedMedsDay create() => SelectedMedsDay();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime>(value),
    );
  }
}

String _$selectedMedsDayHash() => r'8e9a783cd90cb19251c2be591a05cc5307d41480';

/// День, выбранный в полосе недели; по умолчанию сегодня.

abstract class _$SelectedMedsDay extends $Notifier<DateTime> {
  DateTime build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DateTime, DateTime>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DateTime, DateTime>,
              DateTime,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Ближайшая непринятая доза — для карточки на Главной.

@ProviderFor(upcomingDose)
final upcomingDoseProvider = UpcomingDoseProvider._();

/// Ближайшая непринятая доза — для карточки на Главной.

final class UpcomingDoseProvider
    extends
        $FunctionalProvider<
          AsyncValue<DoseSlot?>,
          DoseSlot?,
          FutureOr<DoseSlot?>
        >
    with $FutureModifier<DoseSlot?>, $FutureProvider<DoseSlot?> {
  /// Ближайшая непринятая доза — для карточки на Главной.
  UpcomingDoseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'upcomingDoseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$upcomingDoseHash();

  @$internal
  @override
  $FutureProviderElement<DoseSlot?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<DoseSlot?> create(Ref ref) {
    return upcomingDose(ref);
  }
}

String _$upcomingDoseHash() => r'84c16850bb499c1af271e443da7cf1c179326d98';
