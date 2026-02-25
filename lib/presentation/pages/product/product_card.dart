import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../bloc/cart_bloc/cart_bloc.dart';
import '../../../bloc/favorites_bloc/favorites_bloc.dart';
import '../../../data/models/cart_item.dart';
import '../../../data/models/product.dart';
import '../../../services/notification_service.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Hero(
              tag: product.id,
              child: Image.network(
                product.imageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text("\$${product.price.toStringAsFixed(2)}"),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      final cartBloc = context.read<CartBloc>();
                      cartBloc.add(AddToCart(CartItem(productId: product.id, quantity: 1)));

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Товар добавлен в корзину")),
                      );

                      NotificationService().showSimpleNotification(
                        title: "See — Магазин телескопов",
                        body: "Товар добавлен в корзину",
                      );
                    },
                    child: const Text("В корзину"),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.favorite_border),
                  onPressed: () {
                    final favoritesBloc = context.read<FavoritesBloc>();
                    favoritesBloc.add(AddToFavorites(product.id));

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Добавлено в избранное")),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}