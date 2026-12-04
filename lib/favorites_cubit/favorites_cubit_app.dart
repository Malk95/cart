import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled2/core/helpers/favorites_shell.dart';
import 'package:untitled2/favorites_cubit/cubit_favorites_screen.dart';
import 'package:untitled2/favorites_cubit/cubit_products_screen.dart';
import 'package:untitled2/favorites_cubit/favorites_cubit.dart';
import 'package:untitled2/favorites_cubit/favorites_state.dart';

/// Entry point of the Cubit version.
/// The cubit is provided here, above both screens, so they share one state.
class FavoritesCubitApp extends StatelessWidget {
  const FavoritesCubitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => FavoritesCubit(),
      child: BlocBuilder<FavoritesCubit, FavoritesState>(
        buildWhen: (prev, curr) => prev.count != curr.count,
        builder: (context, state) => FavoritesShell(
          productsScreen: const CubitProductsScreen(),
          favoritesScreen: const CubitFavoritesScreen(),
          favoritesCount: state.count,
        ),
      ),
    );
  }
}
