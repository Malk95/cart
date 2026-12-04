import 'package:flutter/material.dart';
import 'package:untitled2/cart/cart.dart';
import 'package:untitled2/category/category.dart';
import 'package:untitled2/create_account/create_account.dart';
import 'package:untitled2/favorites_launcher.dart';
import 'package:untitled2/home/home.dart';
import 'package:untitled2/home_nav/home_nav.dart';
import 'package:untitled2/log_in/log_in.dart';
import 'package:untitled2/orders/orders.dart';
import 'package:untitled2/profile_screen.dart';
import 'package:untitled2/sign_up/sign_up.dart';
import 'package:untitled2/splash/splash.dart';
import 'package:untitled2/stack_screen.dart';
import 'package:untitled2/test_screen.dart';
import 'package:untitled2/welcome_screen/welcome_screen.dart';

import 'ON_BOARDING/ON_BOARDING.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      // Week 9: Favorites / Wishlist (Provider + Cubit)
      home: const FavoritesLauncher(),
      // home: StackScreen(),

    );
  }
}


