import 'package:flutter/material.dart';

class Splash extends StatelessWidget {
  const Splash({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff001F3F),
      body: Column(
        children: [
          SizedBox(height: 300,),
          Row(
            children: [
              Image.asset('assets/images/Mask group.png'),
              Image.asset('assets/images/Group 24.png'),
            ],
          )
        ],
      ),

    );
  }
}
