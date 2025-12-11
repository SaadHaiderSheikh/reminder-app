// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recent_activities_repo.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(recentActivityRepository)
const recentActivityRepositoryProvider = RecentActivityRepositoryProvider._();

final class RecentActivityRepositoryProvider
    extends
        $FunctionalProvider<
          RecentActivityRepository,
          RecentActivityRepository,
          RecentActivityRepository
        >
    with $Provider<RecentActivityRepository> {
  const RecentActivityRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recentActivityRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recentActivityRepositoryHash();

  @$internal
  @override
  $ProviderElement<RecentActivityRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  RecentActivityRepository create(Ref ref) {
    return recentActivityRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RecentActivityRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RecentActivityRepository>(value),
    );
  }
}

String _$recentActivityRepositoryHash() =>
    r'509359a1108c0788e0379287e793d7180e8c8c80';
