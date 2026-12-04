import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled2/core/data/products_data.dart';
import 'package:untitled2/core/helpers/products_body.dart';
import 'package:untitled2/favorites_provider/favorites_provider.dart';

class ProviderProductsScreen extends StatelessWidget {
  const ProviderProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // watch: rebuilds this screen whenever favorites change
    final favorites = context.watch<FavoritesProvider>();
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Products', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xffFF5E00))),
      ),
      body: ProductsBody(
        products: products,
        isFavorite: favorites.isFavorite,
        onToggle: favorites.toggle,
      ),
    );
  }
}
