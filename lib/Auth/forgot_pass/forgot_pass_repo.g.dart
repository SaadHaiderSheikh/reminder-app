// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forgot_pass_repo.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(verifyEmailRepository)
const verifyEmailRepositoryProvider = VerifyEmailRepositoryProvider._();

final class VerifyEmailRepositoryProvider
    extends
        $FunctionalProvider<
          VerifyEmailRepository,
          VerifyEmailRepository,
          VerifyEmailRepository
        >
    with $Provider<VerifyEmailRepository> {
  const VerifyEmailRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'verifyEmailRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$verifyEmailRepositoryHash();

  @$internal
  @override
  $ProviderElement<VerifyEmailRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  VerifyEmailRepository create(Ref ref) {
    return verifyEmailRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VerifyEmailRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VerifyEmailRepository>(value),
    );
  }
}

String _$verifyEmailRepositoryHash() =>
    r'4b34c77874a1697be4cfbd39a4e438d03afb0080';
