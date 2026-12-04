import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled2/core/helpers/favorites_body.dart';
import 'package:untitled2/favorites_cubit/favorites_cubit.dart';
import 'package:untitled2/favorites_cubit/favorites_state.dart';

class CubitFavoritesScreen extends StatelessWidget {
  const CubitFavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Favorites', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xffFF5E00))),
      ),
      body: BlocBuilder<FavoritesCubit, FavoritesState>(
        builder: (context, state) {
          return FavoritesBody(
            favorites: state.favorites,
            onRemove: context.read<FavoritesCubit>().remove,
          );
        },
      ),
    );
  }
}
