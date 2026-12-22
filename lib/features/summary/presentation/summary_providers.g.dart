// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'summary_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Разделы сводки (переключатели на экране 12); по умолчанию как в макете.

@ProviderFor(SummaryOptionsController)
final summaryOptionsControllerProvider = SummaryOptionsControllerProvider._();

/// Разделы сводки (переключатели на экране 12); по умолчанию как в макете.
final class SummaryOptionsControllerProvider
    extends $NotifierProvider<SummaryOptionsController, SummaryOptions> {
  /// Разделы сводки (переключатели на экране 12); по умолчанию как в макете.
  SummaryOptionsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'summaryOptionsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$summaryOptionsControllerHash();

  @$internal
  @override
  SummaryOptionsController create() => SummaryOptionsController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SummaryOptions value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SummaryOptions>(value),
    );
  }
}

String _$summaryOptionsControllerHash() =>
    r'0385e0c3367f095a7b4ba32b44c04f177782adb2';

/// Разделы сводки (переключатели на экране 12); по умолчанию как в макете.

abstract class _$SummaryOptionsController extends $Notifier<SummaryOptions> {
  SummaryOptions build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SummaryOptions, SummaryOptions>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SummaryOptions, SummaryOptions>,
              SummaryOptions,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(doctorSummary)
final doctorSummaryProvider = DoctorSummaryProvider._();

final class DoctorSummaryProvider
    extends
        $FunctionalProvider<
          AsyncValue<DoctorSummary>,
          DoctorSummary,
          FutureOr<DoctorSummary>
        >
    with $FutureModifier<DoctorSummary>, $FutureProvider<DoctorSummary> {
  DoctorSummaryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'doctorSummaryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$doctorSummaryHash();

  @$internal
  @override
  $FutureProviderElement<DoctorSummary> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<DoctorSummary> create(Ref ref) {
    return doctorSummary(ref);
  }
}

String _$doctorSummaryHash() => r'7d4064afef67ccd5557b8c52c22a9afb7b505884';

/// Manrope из assets: работает офлайн и содержит кириллицу.

@ProviderFor(summaryFonts)
final summaryFontsProvider = SummaryFontsProvider._();

/// Manrope из assets: работает офлайн и содержит кириллицу.

final class SummaryFontsProvider
    extends
        $FunctionalProvider<
          AsyncValue<SummaryFonts>,
          SummaryFonts,
          FutureOr<SummaryFonts>
        >
    with $FutureModifier<SummaryFonts>, $FutureProvider<SummaryFonts> {
  /// Manrope из assets: работает офлайн и содержит кириллицу.
  SummaryFontsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'summaryFontsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$summaryFontsHash();

  @$internal
  @override
  $FutureProviderElement<SummaryFonts> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SummaryFonts> create(Ref ref) {
    return summaryFonts(ref);
  }
}

String _$summaryFontsHash() => r'fe6c26234e897abaf531c99771c4112ee5956d5d';

@ProviderFor(summaryLinkRepository)
final summaryLinkRepositoryProvider = SummaryLinkRepositoryProvider._();

final class SummaryLinkRepositoryProvider
    extends
        $FunctionalProvider<
          SummaryLinkRepository,
          SummaryLinkRepository,
          SummaryLinkRepository
        >
    with $Provider<SummaryLinkRepository> {
  SummaryLinkRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'summaryLinkRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$summaryLinkRepositoryHash();

  @$internal
  @override
  $ProviderElement<SummaryLinkRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SummaryLinkRepository create(Ref ref) {
    return summaryLinkRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SummaryLinkRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SummaryLinkRepository>(value),
    );
  }
}

String _$summaryLinkRepositoryHash() =>
    r'e70675780e0bdc0531fa085411b473052f13ebec';

@ProviderFor(summarySharer)
final summarySharerProvider = SummarySharerProvider._();

final class SummarySharerProvider
    extends $FunctionalProvider<SummarySharer, SummarySharer, SummarySharer>
    with $Provider<SummarySharer> {
  SummarySharerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'summarySharerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$summarySharerHash();

  @$internal
  @override
  $ProviderElement<SummarySharer> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SummarySharer create(Ref ref) {
    return summarySharer(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SummarySharer value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SummarySharer>(value),
    );
  }
}

String _$summarySharerHash() => r'766a52bab040d5bc8d296bda3368cbea5bb39e99';
