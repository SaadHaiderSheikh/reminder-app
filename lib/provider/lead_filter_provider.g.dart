// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lead_filter_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LeadFilterController)
const leadFilterControllerProvider = LeadFilterControllerProvider._();

final class LeadFilterControllerProvider
    extends $NotifierProvider<LeadFilterController, Map<String, dynamic>> {
  const LeadFilterControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'leadFilterControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$leadFilterControllerHash();

  @$internal
  @override
  LeadFilterController create() => LeadFilterController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<String, dynamic> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<String, dynamic>>(value),
    );
  }
}

String _$leadFilterControllerHash() =>
    r'f3c347e3703569d5ab238d68452060ff53d65905';

abstract class _$LeadFilterController extends $Notifier<Map<String, dynamic>> {
  Map<String, dynamic> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<Map<String, dynamic>, Map<String, dynamic>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Map<String, dynamic>, Map<String, dynamic>>,
              Map<String, dynamic>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
