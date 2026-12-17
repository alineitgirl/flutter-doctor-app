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

String _$planRepositoryHash() => r'952376b32602b2f418bb236a5714e1fc90edc798';

/// Справочник правил плана (специальности в форме визита).

@ProviderFor(planRules)
final planRulesProvider = PlanRulesProvider._();

/// Справочник правил плана (специальности в форме визита).

final class PlanRulesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CheckupRule>>,
          List<CheckupRule>,
          FutureOr<List<CheckupRule>>
        >
    with
        $FutureModifier<List<CheckupRule>>,
        $FutureProvider<List<CheckupRule>> {
  /// Справочник правил плана (специальности в форме визита).
  PlanRulesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'planRulesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$planRulesHash();

  @$internal
  @override
  $FutureProviderElement<List<CheckupRule>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<CheckupRule>> create(Ref ref) {
    return planRules(ref);
  }
}

String _$planRulesHash() => r'0105a5338e4628b6bac9a4d67b983ecefbd04e87';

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

String _$planOverviewHash() => r'0e5fa7e4501d7bea9e29dd5e56117215af5495fa';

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
