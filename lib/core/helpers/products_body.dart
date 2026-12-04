import 'package:flutter/material.dart';
import 'package:untitled2/core/helpers/product_card.dart';
import 'package:untitled2/core/models/product.dart';

/// Grid of products. Receives the data + callbacks, so the same widget
/// is used by both the Provider and the Cubit versions.
class ProductsBody extends StatelessWidget {
  const ProductsBody({
    super.key,
    required this.products,
    required this.isFavorite,
    required this.onToggle,
  });

  final List<Product> products;
  final bool Function(Product product) isFavorite;
  final void Function(Product product) onToggle;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.all(16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.75,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return ProductCard(
          product: product,
          isFavorite: isFavorite(product),
          onFavoriteTap: () => onToggle(product),
        );
      },
    );
  }
}
