import 'package:flutter/material.dart';
import 'dart:io';

class CustomAppButton extends StatelessWidget {
const CustomAppButton({super.key,
  required this.ButtonText ,
  required this.onPressed

});
final String ButtonText ;
final void Function() onPressed ;

@override
Widget build(BuildContext context) {
return   ElevatedButton(
  onPressed: onPressed ,
  style: ElevatedButton.styleFrom(
    backgroundColor: Color(0xffFF5E00),
    foregroundColor: Color(0xffffffff),
    minimumSize: Size(double.infinity, 50),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(1000),
    ),
  ),

  child: Text(ButtonText, style: TextStyle(fontSize: 20 , fontWeight: FontWeight.bold),),
);
}
}