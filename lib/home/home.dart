import 'package:flutter/material.dart';
import 'package:untitled2/core/helpers/category_item.dart';
import 'package:untitled2/core/helpers/deals_item.dart';
import 'package:untitled2/details_screen/details_screen.dart';
class Home extends StatelessWidget {
   Home({super.key});

  @override

    final List<String> categname = [ 'Fruit' , 'Pumpkin' ,'Meat' , 'Fish'
    ];
  final List<String> categimage = [ 'assets/images/Fruit.png' , 'assets/images/pumpkin.png' ,'assets/images/meay.png' , 'assets/images/Fish.png'
  ];
  final List<int> bgcolor = [0xffEDD0FF , 0xffFFD9BA, 0xffFACCCC , 0xffFBC1BD];
final List<String> dealName = ['apple', 'banana' , 'apple', 'banana' ];
   final List<String> dealImage = ['assets/images/pumpkin.png', 'assets/images/pumpkin.png' , 'assets/images/pumpkin.png', 'assets/images/pumpkin.png' ];

   final List<String> dealDetail = ['1kg , priceg', '1kg , priceg' , '1kg , priceg', '1kg , priceg' ];
   final List<String> dealPrice = [r'$5.99', r'$3.99' , r'$4.99', '1kg , priceg' ];



  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: Navigator.of(context).pop, icon: Icon(Icons.arrow_back_ios_new),
      )),
      body: Column(
        children: [
          Image.asset('assets/images/complimentary-dish 1.png'),
          SizedBox(height: 16),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween ,
          children: [ Text('Categories'),
            Text('see all'),
            
            ],),
          SizedBox(height: 8,),
          
          SizedBox(
            height: 150,
            child: ListView.builder(
              itemCount: bgcolor.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context,index) {
                return Padding(
                  padding: const EdgeInsetsGeometry.all(8.0),
                  child: CategoryItem(categimage: categimage[index], categname: categname[index], bgcolor: bgcolor[index]),

                );

              }

            ),
          ),
          SizedBox(height: 16,),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween ,
            children: [ Text('Popular Deals'),
              Text('see all'),

            ],),
          SizedBox(height: 8,),

          SizedBox(
            height: 200
            ,
            child: ListView.builder(
                itemCount: dealPrice.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context,index) {
                  return Padding(
                    padding: const EdgeInsetsGeometry.all(8.0),
                    child: GestureDetector(
                        onTap:(){ Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => 
                            DetailsScreen(fruitImage: dealImage[index], fruitPrice: dealPrice[index], fruitName: dealName[index]),)
                        );},
                        child: DealsItem(dealImage: dealImage[index], dealDetail: dealDetail[index], dealPrice: dealPrice[index], dealName: dealName[index])),

                  );

                }

            ),
          )
        ],

    )
    );
  }
}
