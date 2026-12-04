import 'package:flutter/material.dart';
import 'package:untitled2/core/helpers/favorite_item.dart';
import 'package:untitled2/core/models/product.dart';

/// Favorites list with an empty state.
class FavoritesBody extends StatelessWidget {
  const FavoritesBody({super.key, required this.favorites, required this.onRemove});

  final List<Product> favorites;
  final void Function(Product product) onRemove;

  @override
  Widget build(BuildContext context) {
    if (favorites.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.favorite_border, size: 64, color: Color(0xff804F1E)),
            SizedBox(height: 12),
            Text(
              'No Favorites yet',
              style: TextStyle(color: Color(0xff804F1E), fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      );
    }
    return ListView.builder(
      itemCount: favorites.length,
      itemBuilder: (context, index) {
        final product = favorites[index];
        return FavoriteItem(product: product, onRemove: () => onRemove(product));
      },
    );
  }
}
