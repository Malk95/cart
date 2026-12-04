
import 'package:flutter/material.dart';
import 'package:untitled2/core/helpers/profile_item.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool switchDefaultValue = true ;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar( centerTitle: true,
        title: Text('Profile' , style: TextStyle(color: Color(0xffFF5E00) , fontSize: 24 , fontWeight: FontWeight.bold),),),
      body: Column(
        children: [
          ProfileItem(startIcon: Icons.person_sharp, textTitle: 'Edit profile'),
          ProfileItem(startIcon: Icons.key, textTitle: 'Change Password'),
          ProfileItem(startIcon: Icons.credit_card, textTitle: 'My Cards'),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 20 , vertical: 12 ),
            child: Text('App Settings' , style: TextStyle(color: Color(0xffFF5E00) , fontSize: 24 , fontWeight: FontWeight.bold),),

          ),
          SwitchListTile(value: switchDefaultValue,
              activeTrackColor: Color(0xffFF5E00),
              onChanged: (value) {
              setState(() {
                switchDefaultValue = value ;
              });
              },
              secondary: Icon(Icons.notifications , color: Color(0xff804F1E),),
            title: Text('data' , style: TextStyle(color: Color(0xff804F1E) , fontWeight: FontWeight.bold , fontSize: 18 ),),

          ),

          ProfileItem(startIcon: Icons.language, textTitle: 'Language' ,
          endIcon: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('English' , style: TextStyle(color: Color(0xff804F1E) , fontWeight: FontWeight.w400 , fontSize: 16),),
              SizedBox(width: 12,),
              Icon(Icons.arrow_forward_ios , color: Color(0xff804F1E),),
            ],
          ),
          ),
          ProfileItem(startIcon: Icons.logout, textTitle: 'Log out' , endIcon: SizedBox(),),
        ],
      )
    );
  }
}
