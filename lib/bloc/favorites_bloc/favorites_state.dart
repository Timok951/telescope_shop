part of 'favorites_bloc.dart';

abstract class FavoritesState extends Equatable {
  @override
  List<Object?> get props => [];
}

class FavoritesLoading extends FavoritesState {}
class FavoritesLoaded extends FavoritesState {
  final List<String> productIds;
  FavoritesLoaded(this.productIds);

  @override
  List<Object?> get props => [productIds];
}
class FavoritesError extends FavoritesState {
  final String message;
  FavoritesError(this.message);

  @override
  List<Object?> get props => [message];
}