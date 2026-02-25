import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../bloc/auth_bloc/auth_bloc.dart';
import '../../bloc/product_bloc/products_bloc.dart';
import '../../bloc/cart_bloc/cart_bloc.dart';
import '../../bloc/favorites_bloc/favorites_bloc.dart';
import '../../data/repositories/product_repository.dart';
import '../../data/repositories/user_repository.dart';
import 'home/homepage.dart';
import 'cart/cart_page.dart';
import 'favorites/favorites_page.dart';
import 'product/add_product_bottom_sheet.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  static const _titles = ['Каталог', 'Корзина', 'Избранное'];

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return const Scaffold(
        body: Center(child: Text('Необходимо войти в аккаунт')),
      );
    }

    return MultiBlocProvider(
      providers: [
        BlocProvider<ProductsBloc>(
          create: (_) => ProductsBloc(ProductRepository())..add(LoadProducts()),
        ),
        BlocProvider<CartBloc>(
          create: (_) => CartBloc(repository: UserRepository(), userId: user.uid)..add(LoadCart()),
        ),
        BlocProvider<FavoritesBloc>(
          create: (_) => FavoritesBloc(repository: UserRepository(), userId: user.uid)..add(LoadFavorites()),
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: Text(_titles[_currentIndex]),
          actions: [
            if (_currentIndex == 0)
              IconButton(
                icon: const Icon(Icons.add),
                tooltip: 'Добавить товар',
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    builder: (context) => const AddProductBottomSheet(),
                  );
                },
              ),
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () {
                context.read<AuthBloc>().add(SignOutEvent());
                Navigator.of(context).pushReplacementNamed('/login');
              },
            ),
          ],
        ),
        body: IndexedStack(
          index: _currentIndex,
          children: const [
            _CatalogTab(),
            CartPage(),
            FavoritesPage(),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: (index) => setState(() => _currentIndex = index),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.grid_view_rounded),
              label: 'Каталог',
            ),
            NavigationDestination(
              icon: Icon(Icons.shopping_cart_outlined),
              selectedIcon: Icon(Icons.shopping_cart),
              label: 'Корзина',
            ),
            NavigationDestination(
              icon: Icon(Icons.favorite_border),
              selectedIcon: Icon(Icons.favorite),
              label: 'Избранное',
            ),
          ],
        ),
      ),
    );
  }
}

class _CatalogTab extends StatelessWidget {
  const _CatalogTab();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductsBloc, ProductsState>(
      builder: (context, state) {
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: switch (state) {
            ProductsLoading() => const Center(child: CircularProgressIndicator()),
            ProductsLoaded(:final products) => HomePageContent(products: products),
            ProductsError(:final message) => Center(child: Text(message)),
            _ => const SizedBox.shrink(),
          },
        );
      },
    );
  }
}
