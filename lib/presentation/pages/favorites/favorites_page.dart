import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../bloc/favorites_bloc/favorites_bloc.dart';
import '../../../bloc/product_bloc/products_bloc.dart';
import '../product/product_card.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesBloc, FavoritesState>(
      builder: (context, favState) {
        if (favState is FavoritesLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (favState is FavoritesError) {
          return Center(child: Text(favState.message));
        }
        if (favState is! FavoritesLoaded) {
          return const SizedBox.shrink();
        }

        final favoriteIds = favState.productIds.toSet();
        if (favoriteIds.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.favorite_border, size: 64, color: Theme.of(context).colorScheme.outline),
                const SizedBox(height: 16),
                Text(
                  'В избранном пусто',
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
            final products = productsState.products
                .where((p) => favoriteIds.contains(p.id))
                .toList();

            if (products.isEmpty) {
              return const Center(child: Text('Товары из избранного не найдены в каталоге'));
            }

            return GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 0.7,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                return ProductCard(product: products[index]);
              },
            );
          },
        );
      },
    );
  }
}
