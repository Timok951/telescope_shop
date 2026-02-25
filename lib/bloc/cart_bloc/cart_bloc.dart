import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/cart_item.dart';
import '../../data/repositories/user_repository.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final UserRepository repository;
  final String userId;

  CartBloc({required this.repository, required this.userId}) : super(CartLoading()) {
    on<LoadCart>((event, emit) async {
      emit(CartLoading());
      try {
        final items = await repository.fetchCart(userId);
        emit(CartLoaded(items));
      } catch (e) {
        emit(CartError("Ошибка загрузки корзины"));
      }
    });

    on<AddToCart>((event, emit) async {
      try {
        await repository.addToCart(userId, event.item);
        add(LoadCart());
      } catch (e) {
        emit(CartError("Ошибка добавления в корзину"));
      }
    });

    on<RemoveFromCart>((event, emit) async {
      try {
        await repository.removeFromCart(userId, event.productId);
        add(LoadCart());
      } catch (e) {
        emit(CartError("Ошибка удаления из корзины"));
      }
    });
  }
}