// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lead_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LeadRepository)
const leadRepositoryProvider = LeadRepositoryProvider._();

final class LeadRepositoryProvider
    extends $NotifierProvider<LeadRepository, void> {
  const LeadRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'leadRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$leadRepositoryHash();

  @$internal
  @override
  LeadRepository create() => LeadRepository();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$leadRepositoryHash() => r'6dca783361297ffa47c800288ac8ba5a04128d25';

abstract class _$LeadRepository extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  void runBuild() {
    build();
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    element.handleValue(ref, null);
  }
}
