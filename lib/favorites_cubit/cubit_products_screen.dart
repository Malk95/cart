import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled2/core/data/products_data.dart';
import 'package:untitled2/core/helpers/products_body.dart';
import 'package:untitled2/favorites_cubit/favorites_cubit.dart';
import 'package:untitled2/favorites_cubit/favorites_state.dart';

class CubitProductsScreen extends StatelessWidget {
  const CubitProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Products', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xffFF5E00))),
      ),
      body: BlocBuilder<FavoritesCubit, FavoritesState>(
        builder: (context, state) {
          return ProductsBody(
            products: products,
            isFavorite: state.isFavorite,
            onToggle: context.read<FavoritesCubit>().toggle,
          );
        },
      ),
    );
  }
}
