import 'package:flutter/material.dart';
import 'dart:io';
class CustomApppInputField extends StatelessWidget {
  const CustomApppInputField ({super.key,
  required this.LabelText ,
  required this.HintText  ,
  });
  final String LabelText ;
  final String HintText ;


  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        hintText: HintText,
        labelText: LabelText,
        hintStyle: TextStyle(color: Color(0xff999999),fontSize: 16,fontWeight: FontWeight.w400),
        labelStyle: TextStyle(color: Color(0xff1A1A1A) , fontSize: 16 , fontWeight: FontWeight.w500),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Color(0xffE6E6E6)),
        )

      ),
    );
  }
}
