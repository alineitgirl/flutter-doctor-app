// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'visits_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Пересоздаётся при смене пользователя, вместе с ним — журнал в памяти.

@ProviderFor(visitsRepository)
final visitsRepositoryProvider = VisitsRepositoryProvider._();

/// Пересоздаётся при смене пользователя, вместе с ним — журнал в памяти.

final class VisitsRepositoryProvider
    extends
        $FunctionalProvider<
          VisitsRepository,
          VisitsRepository,
          VisitsRepository
        >
    with $Provider<VisitsRepository> {
  /// Пересоздаётся при смене пользователя, вместе с ним — журнал в памяти.
  VisitsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'visitsRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$visitsRepositoryHash();

  @$internal
  @override
  $ProviderElement<VisitsRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  VisitsRepository create(Ref ref) {
    return visitsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VisitsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VisitsRepository>(value),
    );
  }
}

String _$visitsRepositoryHash() => r'92d981b0a01efd92ee74730e294a04e737e6d609';

/// Журнал визитов, отсортированный от новых к старым.

@ProviderFor(VisitsController)
final visitsControllerProvider = VisitsControllerProvider._();

/// Журнал визитов, отсортированный от новых к старым.
final class VisitsControllerProvider
    extends $AsyncNotifierProvider<VisitsController, List<Visit>> {
  /// Журнал визитов, отсортированный от новых к старым.
  VisitsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'visitsControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$visitsControllerHash();

  @$internal
  @override
  VisitsController create() => VisitsController();
}

String _$visitsControllerHash() => r'b72acf3b47ba1bb9db8eecccb92ba4d9d41a8500';

/// Журнал визитов, отсортированный от новых к старым.

abstract class _$VisitsController extends $AsyncNotifier<List<Visit>> {
  FutureOr<List<Visit>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Visit>>, List<Visit>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Visit>>, List<Visit>>,
              AsyncValue<List<Visit>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Визит по id (для формы редактирования); `null`, если не найден.

@ProviderFor(visitById)
final visitByIdProvider = VisitByIdFamily._();

/// Визит по id (для формы редактирования); `null`, если не найден.

final class VisitByIdProvider
    extends $FunctionalProvider<AsyncValue<Visit?>, Visit?, FutureOr<Visit?>>
    with $FutureModifier<Visit?>, $FutureProvider<Visit?> {
  /// Визит по id (для формы редактирования); `null`, если не найден.
  VisitByIdProvider._({
    required VisitByIdFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'visitByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$visitByIdHash();

  @override
  String toString() {
    return r'visitByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Visit?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Visit?> create(Ref ref) {
    final argument = this.argument as String;
    return visitById(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is VisitByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$visitByIdHash() => r'b977bd4a779da24abb17aed46a56081d93bf9427';

/// Визит по id (для формы редактирования); `null`, если не найден.

final class VisitByIdFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Visit?>, String> {
  VisitByIdFamily._()
    : super(
        retry: null,
        name: r'visitByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Визит по id (для формы редактирования); `null`, если не найден.

  VisitByIdProvider call(String id) =>
      VisitByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'visitByIdProvider';
}
