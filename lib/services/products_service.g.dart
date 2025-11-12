// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'products_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(productsService)
const productsServiceProvider = ProductsServiceProvider._();

final class ProductsServiceProvider
    extends
        $FunctionalProvider<ProductsService, ProductsService, ProductsService>
    with $Provider<ProductsService> {
  const ProductsServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productsServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$productsServiceHash();

  @$internal
  @override
  $ProviderElement<ProductsService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ProductsService create(Ref ref) {
    return productsService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProductsService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProductsService>(value),
    );
  }
}

String _$productsServiceHash() => r'ca717baf7d2a1506129fd4173e2d5deefe8fe1c4';
