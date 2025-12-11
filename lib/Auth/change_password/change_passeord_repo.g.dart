// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'change_passeord_repo.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(changePasswordRepository)
const changePasswordRepositoryProvider = ChangePasswordRepositoryProvider._();

final class ChangePasswordRepositoryProvider
    extends
        $FunctionalProvider<
          ChangePasswordRepository,
          ChangePasswordRepository,
          ChangePasswordRepository
        >
    with $Provider<ChangePasswordRepository> {
  const ChangePasswordRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'changePasswordRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$changePasswordRepositoryHash();

  @$internal
  @override
  $ProviderElement<ChangePasswordRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ChangePasswordRepository create(Ref ref) {
    return changePasswordRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChangePasswordRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ChangePasswordRepository>(value),
    );
  }
}

String _$changePasswordRepositoryHash() =>
    r'3117169a5fcd9800549e937afa84fb293524de1e';
