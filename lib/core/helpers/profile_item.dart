import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ProfileItem extends StatelessWidget {
  const ProfileItem({super.key , required this.startIcon , required this.textTitle ,this.endIcon});
  final IconData startIcon ;
  final Widget ? endIcon ;
  final String textTitle ;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(startIcon , color: Color(0xff804F1E),),
      title: Text(textTitle , style: TextStyle(color: Color(0xff804F1E) , fontWeight: FontWeight.bold , fontSize: 18 ),),
      trailing: endIcon ?? 
      Icon(Icons.arrow_forward_ios , color: Color(0xff804F1E),)
      ,
    );
  }
}
