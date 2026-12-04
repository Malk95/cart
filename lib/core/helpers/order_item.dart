import 'package:flutter/material.dart';

class OrderItem extends StatelessWidget {
  const OrderItem({super.key , required this.orderDate , required this.orderNumber , required this.orderPrice , required this.orderStatus , required this.statusColor});
  final String orderNumber;
  final String orderStatus ;
  final int statusColor ;
  final String orderDate ;
  final String orderPrice ;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          backgroundColor: Color(0xffF37A20),
          child: Icon(Icons.shopping_cart , color: Colors.white,),
        ),
        SizedBox(width: 16,),
        Column(
          children: [
            Text(orderNumber , style: TextStyle(color: Color(0xff804F1E) , fontSize: 18  , fontWeight: FontWeight.bold,)),
            SizedBox(height: 6,),
            Text(orderStatus , style: TextStyle(color: Color(statusColor) , fontSize: 14  , fontWeight: FontWeight.w400,)),
            Text(orderDate , style: TextStyle(color: Color(0xff804F1E) , fontSize: 14  , fontWeight: FontWeight.w400,)),
          ],
        ),
        Spacer(),
        Text(orderPrice , style: TextStyle(color: Color(0xffF37A20) , fontSize: 20  , fontWeight: FontWeight.w700,)),


      ],
    );
  }
}
