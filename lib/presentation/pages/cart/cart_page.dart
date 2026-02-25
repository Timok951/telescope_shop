import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../bloc/cart_bloc/cart_bloc.dart';
import '../../../bloc/product_bloc/products_bloc.dart';
import '../../../data/models/product.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartBloc, CartState>(
      builder: (context, cartState) {
        if (cartState is CartLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (cartState is CartError) {
          return Center(child: Text(cartState.message));
        }
        if (cartState is! CartLoaded) {
          return const SizedBox.shrink();
        }

        final items = cartState.items;
        if (items.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.shopping_cart_outlined, size: 64, color: Theme.of(context).colorScheme.outline),
                const SizedBox(height: 16),
                Text(
                  'Корзина пуста',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
          );
        }

        return BlocBuilder<ProductsBloc, ProductsState>(
          builder: (context, productsState) {
            if (productsState is! ProductsLoaded) {
              return const Center(child: CircularProgressIndicator());
            }
            final products = productsState.products;
            final productById = {for (final p in products) p.id: p};

            return ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                final product = productById[item.productId];
                if (product == null) return const SizedBox.shrink();
                return _CartTile(
                  product: product,
                  quantity: item.quantity,
                  onRemove: () => context.read<CartBloc>().add(RemoveFromCart(item.productId)),
                );
              },
            );
          },
        );
      },
    );
  }
}

class _CartTile extends StatelessWidget {
  final Product product;
  final int quantity;
  final VoidCallback onRemove;

  const _CartTile({
    required this.product,
    required this.quantity,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            product.imageUrl,
            width: 56,
            height: 56,
            fit: BoxFit.cover,
          ),
        ),
        title: Text(product.name),
        subtitle: Text('${product.price.toStringAsFixed(0)} ₽ × $quantity'),
        trailing: IconButton(
          icon: const Icon(Icons.remove_circle_outline),
          onPressed: onRemove,
        ),
      ),
    );
  }
}
