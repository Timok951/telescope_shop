import 'package:flutter/material.dart';
import '../../../data/models/product.dart';
import '../product/product_card.dart';

/// Сетка каталога товаров (используется во вкладке «Каталог» в [MainScreen]).
class HomePageContent extends StatelessWidget {
  final List<Product> products;

  const HomePageContent({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      key: const ValueKey('catalog_grid'),
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 0.7,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return ProductCard(product: product);
      },
    );
  }
}