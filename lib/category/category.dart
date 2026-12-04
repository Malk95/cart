import 'package:flutter/material.dart';
import 'package:untitled2/core/helpers/category_item.dart';

class Category extends StatelessWidget {
  Category({super.key});
  final List<String> categname = [ 'Fruit' , 'Pumpkin' ,'Meat' , 'Fish'
  ];
  final List<String> categimage = [ 'assets/images/Fruit.png' , 'assets/images/pumpkin.png' ,'assets/images/meay.png' , 'assets/images/Fish.png'
  ];
  final List<int> bgcolor = [0xffEDD0FF , 0xffFFD9BA, 0xffFACCCC , 0xffFBC1BD];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Categories',style: TextStyle(color: Colors.deepOrangeAccent , fontWeight: FontWeight.bold , fontSize: 32),),
        ),
      body:
      GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3),

          itemBuilder: (context , index) {
        return CategoryItem(categimage: categimage[index], categname: categname[index], bgcolor: bgcolor[index]);
    }
      ),
    );
  }
}
