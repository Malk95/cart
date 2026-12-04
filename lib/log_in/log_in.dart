import 'package:flutter/material.dart';
import 'package:untitled2/core/helpers/custom_app_button.dart';
import 'package:untitled2/core/helpers/custom_appp_input_field.dart';
import 'package:untitled2/home/home.dart';
class LogIn extends StatelessWidget {
  const LogIn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: 
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 56,),
            Text('Login to your account', style: TextStyle(color: Color(0xff1A1A1A), fontWeight: FontWeight.bold , fontSize:32 ),),
            Text('It’s great to see you again.', style: TextStyle(color: Color(0xff808080), fontWeight: FontWeight.w400 , fontSize:16 ),),
            SizedBox(height: 24,),
            CustomApppInputField(LabelText: 'User Name', HintText: 'Enter your Email address'),
            SizedBox(height: 16,),
            CustomApppInputField(LabelText: 'Password', HintText: 'Enter your password'),
            SizedBox(height: 56,),
            CustomAppButton(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (context) => Home(),));
                },
                ButtonText: 'Sign In'),

          ],
        )
      ) 
      
    );
  }
}
