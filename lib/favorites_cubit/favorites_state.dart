import 'package:untitled2/core/models/product.dart';

/// Immutable state: a new instance is emitted on every change.
class FavoritesState {
  const FavoritesState({this.favorites = const []});

  final List<Product> favorites;

  int get count => favorites.length;

  bool isFavorite(Product product) => favorites.contains(product);
}
