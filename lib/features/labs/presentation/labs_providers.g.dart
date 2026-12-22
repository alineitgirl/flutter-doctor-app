// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'labs_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Пересоздаётся при смене пользователя, вместе с ним — данные в памяти.

@ProviderFor(labsRepository)
final labsRepositoryProvider = LabsRepositoryProvider._();

/// Пересоздаётся при смене пользователя, вместе с ним — данные в памяти.

final class LabsRepositoryProvider
    extends $FunctionalProvider<LabsRepository, LabsRepository, LabsRepository>
    with $Provider<LabsRepository> {
  /// Пересоздаётся при смене пользователя, вместе с ним — данные в памяти.
  LabsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'labsRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$labsRepositoryHash();

  @$internal
  @override
  $ProviderElement<LabsRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LabsRepository create(Ref ref) {
    return labsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LabsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LabsRepository>(value),
    );
  }
}

String _$labsRepositoryHash() => r'18692d569a2a36a309e276e6266380ef00ef261c';

@ProviderFor(LabsController)
final labsControllerProvider = LabsControllerProvider._();

final class LabsControllerProvider
    extends $AsyncNotifierProvider<LabsController, LabsState> {
  LabsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'labsControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$labsControllerHash();

  @$internal
  @override
  LabsController create() => LabsController();
}

String _$labsControllerHash() => r'00370cc11014e2ad790aa3e3ca82a311bae47d03';

abstract class _$LabsController extends $AsyncNotifier<LabsState> {
  FutureOr<LabsState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<LabsState>, LabsState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<LabsState>, LabsState>,
              AsyncValue<LabsState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(labsOverview)
final labsOverviewProvider = LabsOverviewProvider._();

final class LabsOverviewProvider
    extends
        $FunctionalProvider<
          AsyncValue<LabsOverview>,
          LabsOverview,
          FutureOr<LabsOverview>
        >
    with $FutureModifier<LabsOverview>, $FutureProvider<LabsOverview> {
  LabsOverviewProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'labsOverviewProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$labsOverviewHash();

  @$internal
  @override
  $FutureProviderElement<LabsOverview> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<LabsOverview> create(Ref ref) {
    return labsOverview(ref);
  }
}

String _$labsOverviewHash() => r'718bcd3030651a84150622c09a7c6cdd0b54920b';

/// Выбранный период графика на экране динамики.

@ProviderFor(SelectedLabPeriod)
final selectedLabPeriodProvider = SelectedLabPeriodProvider._();

/// Выбранный период графика на экране динамики.
final class SelectedLabPeriodProvider
    extends $NotifierProvider<SelectedLabPeriod, LabPeriod> {
  /// Выбранный период графика на экране динамики.
  SelectedLabPeriodProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedLabPeriodProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedLabPeriodHash();

  @$internal
  @override
  SelectedLabPeriod create() => SelectedLabPeriod();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LabPeriod value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LabPeriod>(value),
    );
  }
}

String _$selectedLabPeriodHash() => r'5e13028c2e51425653f9410c2eb14d2379f2bb69';

/// Выбранный период графика на экране динамики.

abstract class _$SelectedLabPeriod extends $Notifier<LabPeriod> {
  LabPeriod build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<LabPeriod, LabPeriod>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LabPeriod, LabPeriod>,
              LabPeriod,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// `null`, если показателя нет в справочнике.

@ProviderFor(indicatorDetails)
final indicatorDetailsProvider = IndicatorDetailsFamily._();

/// `null`, если показателя нет в справочнике.

final class IndicatorDetailsProvider
    extends
        $FunctionalProvider<
          AsyncValue<IndicatorDetails?>,
          IndicatorDetails?,
          FutureOr<IndicatorDetails?>
        >
    with
        $FutureModifier<IndicatorDetails?>,
        $FutureProvider<IndicatorDetails?> {
  /// `null`, если показателя нет в справочнике.
  IndicatorDetailsProvider._({
    required IndicatorDetailsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'indicatorDetailsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$indicatorDetailsHash();

  @override
  String toString() {
    return r'indicatorDetailsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<IndicatorDetails?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<IndicatorDetails?> create(Ref ref) {
    final argument = this.argument as String;
    return indicatorDetails(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is IndicatorDetailsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$indicatorDetailsHash() => r'ae1c826ec1564d9af8bec22b803da186938086c9';

/// `null`, если показателя нет в справочнике.

final class IndicatorDetailsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<IndicatorDetails?>, String> {
  IndicatorDetailsFamily._()
    : super(
        retry: null,
        name: r'indicatorDetailsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// `null`, если показателя нет в справочнике.

  IndicatorDetailsProvider call(String id) =>
      IndicatorDetailsProvider._(argument: id, from: this);

  @override
  String toString() => r'indicatorDetailsProvider';
}
