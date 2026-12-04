import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled2/core/helpers/favorites_shell.dart';
import 'package:untitled2/favorites_provider/favorites_provider.dart';
import 'package:untitled2/favorites_provider/provider_favorites_screen.dart';
import 'package:untitled2/favorites_provider/provider_products_screen.dart';

/// Entry point of the Provider version.
/// The provider is created here, above both screens, so they share one state.
class FavoritesProviderApp extends StatelessWidget {
  const FavoritesProviderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => FavoritesProvider(),
      child: Builder(
        builder: (context) => FavoritesShell(
          productsScreen: const ProviderProductsScreen(),
          favoritesScreen: const ProviderFavoritesScreen(),
          // select: only rebuild the badge when the count changes
          favoritesCount: context.select<FavoritesProvider, int>((p) => p.count),
        ),
      ),
    );
  }
}
