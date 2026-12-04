import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled2/core/models/product.dart';
import 'package:untitled2/favorites_cubit/favorites_state.dart';

/// Shared state for the Products and Favorites screens (Cubit version).
class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit() : super(const FavoritesState());

  void toggle(Product product) {
    if (state.isFavorite(product)) {
      remove(product);
    } else {
      emit(FavoritesState(favorites: [...state.favorites, product]));
    }
  }

  void remove(Product product) {
    emit(FavoritesState(
      favorites: state.favorites.where((p) => p != product).toList(),
    ));
  }
}
