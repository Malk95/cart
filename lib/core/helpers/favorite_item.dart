import 'package:flutter/material.dart';
import 'package:untitled2/core/models/product.dart';

/// A row in the Favorites list (same look as CartItem, swipe to remove).
class FavoriteItem extends StatelessWidget {
  const FavoriteItem({super.key, required this.product, required this.onRemove});

  final Product product;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(product.id),
      direction: DismissDirection.endToStart,
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: EdgeInsets.only(right: 20),
        child: Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (direction) => onRemove(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            Image.asset(product.image, width: 60, height: 60),
            SizedBox(width: 24),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: TextStyle(fontSize: 18, color: Color(0xff6D3805), fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    product.detail,
                    style: TextStyle(fontSize: 14, color: Color(0xff804F1E), fontWeight: FontWeight.w400),
                  ),
                ],
              ),
            ),
            Text(
              product.priceText,
              style: TextStyle(color: Color(0xffF37A20), fontSize: 18, fontWeight: FontWeight.w700),
            ),
            IconButton(
              onPressed: onRemove,
              icon: Icon(Icons.favorite, color: Color(0xffFF5E00)),
            ),
          ],
        ),
      ),
    );
  }
}
