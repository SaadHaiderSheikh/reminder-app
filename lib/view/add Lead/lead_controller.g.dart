// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lead_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LeadController)
const leadControllerProvider = LeadControllerProvider._();

final class LeadControllerProvider
    extends $NotifierProvider<LeadController, AsyncValue<List<CreadLead>>> {
  const LeadControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'leadControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$leadControllerHash();

  @$internal
  @override
  LeadController create() => LeadController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<List<CreadLead>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<List<CreadLead>>>(value),
    );
  }
}

String _$leadControllerHash() => r'82eebf7dee33f3c4642a20b1b2ad0d759b1591ab';

abstract class _$LeadController extends $Notifier<AsyncValue<List<CreadLead>>> {
  AsyncValue<List<CreadLead>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<AsyncValue<List<CreadLead>>, AsyncValue<List<CreadLead>>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<CreadLead>>,
                AsyncValue<List<CreadLead>>
              >,
              AsyncValue<List<CreadLead>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
