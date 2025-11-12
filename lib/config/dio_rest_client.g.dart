// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dio_rest_client.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(DioRestClient)
const dioRestClientProvider = DioRestClientProvider._();

final class DioRestClientProvider
    extends $NotifierProvider<DioRestClient, Dio?> {
  const DioRestClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dioRestClientProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dioRestClientHash();

  @$internal
  @override
  DioRestClient create() => DioRestClient();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio?>(value),
    );
  }
}

String _$dioRestClientHash() => r'5372086b3d606455fa688889be518840f8d2a23a';

abstract class _$DioRestClient extends $Notifier<Dio?> {
  Dio? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<Dio?, Dio?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Dio?, Dio?>,
              Dio?,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
