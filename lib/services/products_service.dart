import 'package:fleetoo_lcs/models/product.dart';
import 'package:fleetoo_lcs/repo/products/i_products_repo.dart';
import 'package:fleetoo_lcs/repo/products/impl/products_repo_impl.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'products_service.g.dart';

final class ProductsService {
  final IProductsRepo _productsRepo;

  ProductsService(this._productsRepo);

  Future<List<Product>> fetchAllProducts({int page = 0, int limit = 10}) async {
    return await _productsRepo.fetchAllProducts(page: page, limit: limit);
  }
}

@riverpod
ProductsService productsService(Ref ref) {
  return ProductsService(ref.watch(productsRepoProvider));
}
