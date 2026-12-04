import 'package:flutter/material.dart';
import 'package:untitled2/core/helpers/custom_app_button.dart';
import 'package:untitled2/favorites_cubit/favorites_cubit_app.dart';
import 'package:untitled2/favorites_provider/favorites_provider_app.dart';

/// Week 9 - Favorites / Wishlist: pick which state-management version to open.
class FavoritesLauncher extends StatelessWidget {
  const FavoritesLauncher({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: Text('Favorites / Wishlist', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xffFF5E00))),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomAppButton(
              ButtonText: 'Provider',
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const FavoritesProviderApp()),
              ),
            ),
            SizedBox(height: 16),
            CustomAppButton(
              ButtonText: 'Cubit',
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const FavoritesCubitApp()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
