// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recent_activities_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RecentActivityController)
const recentActivityControllerProvider = RecentActivityControllerProvider._();

final class RecentActivityControllerProvider
    extends
        $AsyncNotifierProvider<
          RecentActivityController,
          List<RecentActivityModel>
        > {
  const RecentActivityControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recentActivityControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recentActivityControllerHash();

  @$internal
  @override
  RecentActivityController create() => RecentActivityController();
}

String _$recentActivityControllerHash() =>
    r'da590aa9c7754498258fbda52890699270a2045d';

abstract class _$RecentActivityController
    extends $AsyncNotifier<List<RecentActivityModel>> {
  FutureOr<List<RecentActivityModel>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<RecentActivityModel>>,
              List<RecentActivityModel>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<RecentActivityModel>>,
                List<RecentActivityModel>
              >,
              AsyncValue<List<RecentActivityModel>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
