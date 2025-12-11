// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forgot_pass_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ForgetPasswordController)
const forgetPasswordControllerProvider = ForgetPasswordControllerProvider._();

final class ForgetPasswordControllerProvider
    extends $NotifierProvider<ForgetPasswordController, bool> {
  const ForgetPasswordControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'forgetPasswordControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$forgetPasswordControllerHash();

  @$internal
  @override
  ForgetPasswordController create() => ForgetPasswordController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$forgetPasswordControllerHash() =>
    r'd401c6622b30bc001c683ddb97f1664701acffd2';

abstract class _$ForgetPasswordController extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
