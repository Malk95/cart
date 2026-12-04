import 'package:flutter/material.dart';

/// Bottom-nav shell with 2 tabs (Products / Favorites) styled like HomeNav.
/// The favorites count (badge) is passed in by the state-management layer.
class FavoritesShell extends StatefulWidget {
  const FavoritesShell({
    super.key,
    required this.productsScreen,
    required this.favoritesScreen,
    required this.favoritesCount,
  });

  final Widget productsScreen;
  final Widget favoritesScreen;
  final int favoritesCount;

  @override
  State<FavoritesShell> createState() => _FavoritesShellState();
}

class _FavoritesShellState extends State<FavoritesShell> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: [widget.productsScreen, widget.favoritesScreen],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Products'),
          BottomNavigationBarItem(
            icon: Badge(
              isLabelVisible: widget.favoritesCount > 0,
              label: Text('${widget.favoritesCount}'),
              backgroundColor: Color(0xffFF5E00),
              child: Icon(Icons.favorite),
            ),
            label: 'Favorite',
          ),
        ],
        backgroundColor: Colors.white,
        selectedItemColor: Color(0xffFF5E00),
        unselectedItemColor: Color(0xff6D3805),
      ),
    );
  }
}
