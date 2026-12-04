import 'package:flutter/material.dart';
import 'package:untitled2/core/helpers/custom_app_button.dart';
import 'package:untitled2/log_in/log_in.dart';
import 'package:untitled2/sign_up/sign_up.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(height: 56,),
          Image.asset('assets/images/Group 7091.png', height: 200, width: 200,),
          CustomAppButton(ButtonText: 'Sign Up', onPressed:() {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => SignUp(),)
            );
          }),
          SizedBox(height: 16,),

          CustomAppButton(ButtonText: 'Sign In', onPressed:() {
            Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => LogIn(),)
            );
          }),

        ],
      ),
    );
  }
}
