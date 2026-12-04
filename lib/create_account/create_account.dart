import 'package:flutter/material.dart';
import 'package:untitled2/core/helpers/custom_app_button.dart';
import 'package:untitled2/core/helpers/custom_appp_input_field.dart';
class CreateAccount extends StatelessWidget {
  const CreateAccount({super.key});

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
                Text('Create an account', style: TextStyle(color: Color(0xff1A1A1A), fontWeight: FontWeight.bold , fontSize:32 ),),
                Text('Let’s create your account.', style: TextStyle(color: Color(0xff808080), fontWeight: FontWeight.w400 , fontSize:16 ),),
                SizedBox(height: 24,),
                CustomApppInputField(LabelText: 'Full Name', HintText: 'Enter your full name'),
                SizedBox(height: 16,),
                CustomApppInputField(LabelText: 'User Name', HintText: 'Enter your Email address'),
                SizedBox(height: 16,),
                CustomApppInputField(LabelText: 'Password', HintText: 'Enter your password'),
                SizedBox(height: 16,),
                CustomApppInputField(LabelText: 'Confirm Password', HintText: 'Enter your password'),
                SizedBox(height: 40,),

              ],
            )
        )

    );
  }
}