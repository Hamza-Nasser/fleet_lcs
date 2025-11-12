import 'package:fleetoo_lcs/models/product.dart';

abstract class IProductsRepo {
  Future<List<Product>> fetchAllProducts({int page = 0, int limit = 10});
}