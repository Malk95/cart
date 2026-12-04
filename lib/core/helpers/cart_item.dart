import 'package:flutter/material.dart';

class CartItem extends StatefulWidget {
  const CartItem ({super.key , required this.cartImage , required this.cartName , required this.cartPrice , required this.onDelete});
  final String cartImage ;
  final String cartName ;
  final String cartPrice ;
  final VoidCallback onDelete;




  @override
  State<CartItem> createState() => _State();
}

class _State extends State<CartItem> {
  int countNumber = 0 ;
  @override
  Widget build(BuildContext context) {
  return Dismissible(key: ValueKey(widget.cartName),
      direction: DismissDirection.endToStart,
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: EdgeInsets.only(right: 20),
        child: Icon(Icons.delete , color: Colors.white,),
      ),
      onDismissed: ((direction) {
        widget.onDelete();
      }),



      child:
    Row(
      children: [
        Image.asset(widget.cartImage , width: 60, height: 60,),
        SizedBox(width: 24,),
        Column(
          children: [
            Text(widget.cartName , style: TextStyle(fontSize:18  , color: Color(0xff6D3805), fontWeight: FontWeight.bold),),
            SizedBox(height: 16,),
            Container(
              height: 32,
              width: 100,
              color: Color(0xffF4F4F4),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: () {
                      if (countNumber > 0 ) {
                       setState(() {
                         countNumber-- ;
                       });
                      }
                    },
                  child:
                  CircleAvatar(
                    backgroundColor: Color(0xffffffff),
                    child: Icon(Icons.minimize),
                  )),
                  SizedBox(width: 8,),
                  Text('$countNumber'),
                  SizedBox(width: 8,),

                  GestureDetector(
                      onTap: () {
                         setState(() {
                           countNumber++;
                         });

                      },
                      child:
                      CircleAvatar(
                        backgroundColor: Color(0xffffffff),
                        child: Icon(Icons.add),
                      )),

                ],
              ),
            )
          ],
        ),
        Spacer(),
        Text(widget.cartPrice, style: TextStyle(color: Color(0xff6D3805) , fontSize: 18, fontWeight: FontWeight.w400),)

      ],
    ));
  }
}
