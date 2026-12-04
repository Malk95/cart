import 'package:flutter/material.dart';
import 'package:untitled2/core/models/product.dart';

/// Product card (same look as DealsItem) with a heart button on the top-right.
/// Purely presentational: it doesn't know which state manager is used.
class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  final Product product;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
      ),
      child: Column(
        children: [
          Align(
            alignment: Alignment.topRight,
            child: GestureDetector(
              onTap: onFavoriteTap,
              child: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite ? Color(0xffFF5E00) : Color(0xff804F1E),
              ),
            ),
          ),
          Expanded(child: Image.asset(product.image)),
          SizedBox(height: 8),
          Text(
            product.name,
            style: TextStyle(color: Color(0xff6D3805), fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text(
            product.detail,
            style: TextStyle(color: Color(0xff804F1E), fontSize: 14, fontWeight: FontWeight.w400),
          ),
          SizedBox(height: 8),
          Text(
            product.priceText,
            style: TextStyle(color: Color(0xffF37A20), fontSize: 20, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
