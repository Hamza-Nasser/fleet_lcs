import 'package:fleetoo_lcs/presentation/providers/products_state.dart';
import 'package:fleetoo_lcs/services/products_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'products_provider.g.dart';

@riverpod
class Products extends _$Products {
  @override
  ProductsState build() {
    return ProductsState();
  }

  Future<void> fetchProducts({int page = 0}) async {
    state = state.copyWith(status: ProductsStatus.loading);
    try {
      final products = await ref
          .read(productsServiceProvider)
          .fetchAllProducts(page: page);
      state = state.copyWith(status: ProductsStatus.loaded, products: products);
    } catch (e) {
      state = state.copyWith(
        status: ProductsStatus.error,
        errorMessage: e.toString(),
      );
    }
  }
}
