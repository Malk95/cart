import 'package:flutter/material.dart';
class DealsItem extends StatelessWidget {
  const DealsItem ({super.key , required this.dealImage , required this.dealDetail , required this.dealPrice , required this.dealName});
  final String dealImage;
  final String dealName;
  final String dealDetail ;
  final String dealPrice ;


  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: 200,
      padding: EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white
      ),
      child: Column(
        children: [
          Expanded(child: Image.asset(dealImage)),
          Text(dealDetail),
         Row( mainAxisAlignment: MainAxisAlignment.spaceBetween,
             children: [ Text(dealPrice), CircleAvatar(backgroundColor: Colors.green, child: Icon(Icons.add , color: Colors.white,),)]),

        ],
      ),
    );
  }
}
