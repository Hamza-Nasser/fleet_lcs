// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'products_repo_impl.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(productsRepo)
const productsRepoProvider = ProductsRepoProvider._();

final class ProductsRepoProvider
    extends $FunctionalProvider<IProductsRepo, IProductsRepo, IProductsRepo>
    with $Provider<IProductsRepo> {
  const ProductsRepoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productsRepoProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$productsRepoHash();

  @$internal
  @override
  $ProviderElement<IProductsRepo> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  IProductsRepo create(Ref ref) {
    return productsRepo(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IProductsRepo value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IProductsRepo>(value),
    );
  }
}

String _$productsRepoHash() => r'fd8931ad7a839fb9f49ef9ce8d7d76ea73dd93b1';
