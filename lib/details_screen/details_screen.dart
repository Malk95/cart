import 'package:flutter/material.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key, required this.fruitImage , required this.fruitPrice , required this.fruitName});
  final String fruitImage ;
  final String fruitName ;
  final String fruitPrice ;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Image.asset(fruitImage),
          SizedBox(height: 64,),
          Text(fruitName, style: TextStyle(color: Color(0xff6D3805) , fontSize: 24 , fontWeight: FontWeight.bold),),
          SizedBox(height: 8,),
          Text(fruitPrice, style: TextStyle(color: Color(0xff6D3805) , fontSize: 24 , fontWeight: FontWeight.w400),),
          SizedBox( height: 24,),

          Text('Golden Ripe Alphonsa mangoes delivered '
              'to your house in the most hygenic way ever... Best for eating'
              ' plain but can also be made into shakes and cakes.', style: TextStyle(color: Color(0xff6D3805) , fontSize: 16 , fontWeight: FontWeight.bold),),

        ],
      )
    );
  }
}
