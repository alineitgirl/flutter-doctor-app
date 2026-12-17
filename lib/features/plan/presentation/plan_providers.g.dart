// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(planRepository)
final planRepositoryProvider = PlanRepositoryProvider._();

final class PlanRepositoryProvider
    extends $FunctionalProvider<PlanRepository, PlanRepository, PlanRepository>
    with $Provider<PlanRepository> {
  PlanRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'planRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$planRepositoryHash();

  @$internal
  @override
  $ProviderElement<PlanRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PlanRepository create(Ref ref) {
    return planRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PlanRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PlanRepository>(value),
    );
  }
}

String _$planRepositoryHash() => r'3162b2b3b6f691e790420ecb05b714ec1780c1b3';

@ProviderFor(planOverview)
final planOverviewProvider = PlanOverviewProvider._();

final class PlanOverviewProvider
    extends
        $FunctionalProvider<
          AsyncValue<PlanOverview>,
          PlanOverview,
          FutureOr<PlanOverview>
        >
    with $FutureModifier<PlanOverview>, $FutureProvider<PlanOverview> {
  PlanOverviewProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'planOverviewProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$planOverviewHash();

  @$internal
  @override
  $FutureProviderElement<PlanOverview> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PlanOverview> create(Ref ref) {
    return planOverview(ref);
  }
}

String _$planOverviewHash() => r'83970c302efe9d822bda71439a74d46270152b80';

/// Выбранный фильтр на экране плана; `null` — «Все».

@ProviderFor(PlanFilter)
final planFilterProvider = PlanFilterProvider._();

/// Выбранный фильтр на экране плана; `null` — «Все».
final class PlanFilterProvider
    extends $NotifierProvider<PlanFilter, PlanStatus?> {
  /// Выбранный фильтр на экране плана; `null` — «Все».
  PlanFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'planFilterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$planFilterHash();

  @$internal
  @override
  PlanFilter create() => PlanFilter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PlanStatus? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PlanStatus?>(value),
    );
  }
}

String _$planFilterHash() => r'81f24fe90289cde48f6836da4d44b82f5897e7fa';

/// Выбранный фильтр на экране плана; `null` — «Все».

abstract class _$PlanFilter extends $Notifier<PlanStatus?> {
  PlanStatus? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PlanStatus?, PlanStatus?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PlanStatus?, PlanStatus?>,
              PlanStatus?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
