import 'package:fleetoo_lcs/models/product.dart';

enum ProductsStatus { initial, loading, loaded, error }

final class ProductsState {
  ProductsStatus status;
  String? errorMessage;
  List<Product> products;

  ProductsState({
    this.status = ProductsStatus.initial,
    this.errorMessage,
    this.products = const [],
  });

  ProductsState copyWith({
    ProductsStatus? status,
    String? errorMessage,
    List<Product>? products,
  }) {
    return ProductsState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      products: products ?? this.products,
    );
  }
}
