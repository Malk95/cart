import 'package:flutter/material.dart';
class CategoryItem  extends StatelessWidget {
  const CategoryItem ({super.key, required this.categimage, required this.categname , required this.bgcolor});
  final String categimage ;
  final String categname ;
  final int bgcolor ;
  @override
  Widget build(BuildContext context) {
    return  Column(
      children: [
        CircleAvatar(
          radius: 50,
          backgroundColor: Color(bgcolor),
          child: Image.asset('$categimage'),
        ),
        SizedBox(height: 12,),
        Text('$categname'),

      ],
    );
  }
}