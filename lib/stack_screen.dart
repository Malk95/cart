import 'package:flutter/material.dart';

class StackScreen extends StatelessWidget {
  const StackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Center(
            child:
            Stack(
              children: [
                CircleAvatar(
                  radius: 55,
                  backgroundColor: Colors.grey,
                  child: Icon(Icons.person),
                ),
                Positioned(
                    bottom: 8,
                    right: 0,
                    child: CircleAvatar(
                      backgroundColor: Colors.green,
                      child: Icon(Icons.check),
                    ))
              ],
            ),
          )
        ],
      ),
    );
  }
}
