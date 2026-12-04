import 'package:flutter/foundation.dart';
import 'package:untitled2/core/models/product.dart';

/// Shared state for the Products and Favorites screens (Provider version).
class FavoritesProvider extends ChangeNotifier {
  final List<Product> _favorites = [];

  List<Product> get favorites => List.unmodifiable(_favorites);

  int get count => _favorites.length;

  bool isFavorite(Product product) => _favorites.contains(product);

  void toggle(Product product) {
    if (isFavorite(product)) {
      _favorites.remove(product);
    } else {
      _favorites.add(product);
    }
    notifyListeners();
  }

  void remove(Product product) {
    if (_favorites.remove(product)) {
      notifyListeners();
    }
  }
}
