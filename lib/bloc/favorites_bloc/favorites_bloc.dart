import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/repositories/user_repository.dart';

part 'favorites_event.dart';
part 'favorites_state.dart';

class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  final UserRepository repository;
  final String userId;

  FavoritesBloc({required this.repository, required this.userId}) : super(FavoritesLoading()) {
    on<LoadFavorites>((event, emit) async {
      emit(FavoritesLoading());
      try {
        final list = await repository.fetchFavorites(userId);
        emit(FavoritesLoaded(list));
      } catch (e) {
        emit(FavoritesError("Ошибка загрузки избранного"));
      }
    });

    on<AddToFavorites>((event, emit) async {
      try {
        await repository.addToFavorites(userId, event.productId);
        add(LoadFavorites());
      } catch (e) {
        emit(FavoritesError("Ошибка добавления в избранное"));
      }
    });

    on<RemoveFromFavorites>((event, emit) async {
      try {
        await repository.removeFromFavorites(userId, event.productId);
        add(LoadFavorites());
      } catch (e) {
        emit(FavoritesError("Ошибка удаления из избранного"));
      }
    });
  }
}