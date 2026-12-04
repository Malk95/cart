import 'package:flutter/material.dart';
import 'package:untitled2/core/helpers/cart_item.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  List<String> cartImage = ['assets/images/PikPng 1.png', 'assets/images/purepng 1.png' , 'assets/images/PikPng 1.png' , 'assets/images/purepng 1.png'];
  List<String> cartName = ['Banana' , 'Apple' , 'Banana' , 'Apple' ];
  List<String> cartPrice = [r'$4.99/kg' , r'$3.99/kg' , r'$5.99/kg' , r'$2.99/kg' ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Cart' , style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold , color: Color(0xffFF5E00)) ,),
      ),
      body: ListView.builder(
          itemCount: cartName.length,
          itemBuilder: (context,index) {
        return CartItem(cartImage: cartImage[index], cartName: cartName[index], cartPrice: cartPrice[index], onDelete: (){
          setState(() {
            cartImage.removeAt(index);
            cartImage.removeAt(index);
            cartPrice.removeAt(index);
          });
        });
      }
      ),
    );
  }
}
