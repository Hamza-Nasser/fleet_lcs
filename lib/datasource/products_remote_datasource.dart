import 'package:fleetoo_lcs/config/dio_rest_client.dart';
import 'package:fleetoo_lcs/config/environment.dart';
import 'package:fleetoo_lcs/models/product.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'products_remote_datasource.g.dart';

final class ProductsRemoteDataSource {
  final DioRestClient _dio;

  ProductsRemoteDataSource(this._dio);

  Future<List<Product>> fetchAllProducts({int page = 0, int limit = 10}) async {
    final response = await _dio.get(
      Environment.productsEndpoint,
      queryParameters: {'page': page, 'limit': limit},
    );
    return (response as List).map((item) => Product.fromJson(item)).toList();
  }
}

@riverpod
ProductsRemoteDataSource productsRds(Ref ref) {
  return ProductsRemoteDataSource(DioRestClient());
}
