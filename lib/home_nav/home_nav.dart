import 'package:flutter/material.dart';
import 'package:untitled2/cart/cart.dart';
import 'package:untitled2/category/category.dart';
import 'package:untitled2/home/home.dart';
import 'package:untitled2/orders/orders.dart';
import 'package:untitled2/profile_screen.dart';

class HomeNav extends StatefulWidget {
  const HomeNav({super.key});

  @override
  State<HomeNav> createState() => _HomeNavState();
}

class _HomeNavState extends State<HomeNav> {
  int currentIndex = 0 ;
  List<Widget> screens = [
    Home() ,
    Category() ,
    Cart() ,
    Orders(),
    ProfileScreen()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (value) {
          setState(() {
            currentIndex = value ;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled) ,
          label: 'Home'
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search) ,
              label: 'Explore'
          ),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart) ,
              label: 'Cart'
          ),
          BottomNavigationBarItem(icon: Icon(Icons.favorite) ,
              label: 'Favorite'
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person_sharp) ,
              label: 'Account'
          )

        ],
        backgroundColor: Colors.white,
        selectedItemColor: Color(0xffFF5E00),
        unselectedItemColor: Color(0xff6D3805),
      ),
    );
  }
}
