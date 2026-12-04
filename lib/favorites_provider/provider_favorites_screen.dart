import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled2/core/helpers/favorites_body.dart';
import 'package:untitled2/favorites_provider/favorites_provider.dart';

class ProviderFavoritesScreen extends StatelessWidget {
  const ProviderFavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoritesProvider>();
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Favorites', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xffFF5E00))),
      ),
      body: FavoritesBody(
        favorites: favorites.favorites,
        onRemove: favorites.remove,
      ),
    );
  }
}
