import 'package:fleetoo_lcs/presentation/product_details/product_details_screen.dart';
import 'package:fleetoo_lcs/presentation/providers/products_provider.dart';
import 'package:fleetoo_lcs/presentation/providers/products_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ListProductsScreen extends StatelessWidget {
  const ListProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: ProductsList(),
    );
  }
}

class ProductsList extends ConsumerWidget {
  const ProductsList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsState = ref.watch(productsProvider);

    if (productsState.status == ProductsStatus.initial) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(productsProvider.notifier).fetchProducts(page: 0);
      });
    }

    if (productsState.status == ProductsStatus.loaded) {
      return ListView.builder(
        itemCount: productsState.products.length,
        itemBuilder: (context, index) {
          final product = productsState.products[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductDetailsScreen(product: product),
                ),
              );
            },
            child: ListTile(
              title: Text(product.name ?? 'No Name'),
              leading: Image.network(
                product.images != null && product.images!.isNotEmpty
                    ? product.images!.first
                    : 'https://via.placeholder.com/150',
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              ),
              subtitle: Text('\$${product.price}'),
            ),
          );
        },
      );
    }

    if (productsState.status == ProductsStatus.loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (productsState.status == ProductsStatus.error) {
      return Center(child: Text('Error: ${productsState.errorMessage}'));
    }
    return const SizedBox.shrink();
  }
}
