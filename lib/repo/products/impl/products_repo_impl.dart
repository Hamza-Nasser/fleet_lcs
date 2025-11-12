import 'package:fleetoo_lcs/application/network_info.dart';
import 'package:fleetoo_lcs/datasource/products_remote_datasource.dart';
import 'package:fleetoo_lcs/models/product.dart';
import 'package:fleetoo_lcs/repo/products/i_products_repo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'products_repo_impl.g.dart';

final class ProductsRepoImpl implements IProductsRepo {
  final NetworkInfo _networkInfo;
  final ProductsRemoteDataSource _rds;

  ProductsRepoImpl(this._networkInfo, this._rds);

  @override
  Future<List<Product>> fetchAllProducts({int page = 0, int limit = 10}) async {
    if (_networkInfo.isConnected) {
      return await _rds.fetchAllProducts(page: page, limit: limit);
    } else {
      throw Exception('No internet connection');
    }
  }
}

@riverpod
IProductsRepo productsRepo(Ref ref) {
  return ProductsRepoImpl(ref.watch(networkInfoProvider), ref.watch(productsRdsProvider));
}
