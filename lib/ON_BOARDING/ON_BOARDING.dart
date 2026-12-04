import 'package:flutter/material.dart';
import 'dart:io';

class OnBoarding extends StatelessWidget {
  const OnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Colors.white,
      appBar:AppBar(
        backgroundColor:Colors.white,
        title: Text('Sign In',style: TextStyle(color: Color(0xffFF5E00) , fontWeight: FontWeight.w400 , fontSize:24 ),),
        centerTitle: true,
        leading: Icon(Icons.arrow_back_ios_new , color: Color(0xffFF5E00),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 24),
            Image.asset('assets/images/SignIn.png' ,height: 232 , width: 260, ),
            SizedBox(height: 64,),
            Text(
              'Enter your Email and \n password to access your account',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w400,
                color: Color(0xff6D3805),
              ),
            ),
            SizedBox(height: 18),
            TextFormField(
              decoration: InputDecoration(
                filled: true,
                fillColor: Color(0xffF3F3F3),
                hintText: 'Email',
                hintStyle: TextStyle(color: Color(0xffAC8E71) , fontSize: 16, fontWeight: FontWeight.w400,),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
                ),
              ),
            SizedBox(height: 18),
            TextFormField(
              decoration: InputDecoration(
                filled: true,
                fillColor: Color(0xffF3F3F3),
                hintText: 'Password',
                hintStyle: TextStyle(color: Color(0xffAC8E71) , fontSize: 16, fontWeight: FontWeight.w400,),
                suffixIcon: Icon(Icons.remove_red_eye_outlined , color: Color(0xffAC8E71),),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.end ,
              children: [
                Text('Forgot Password', style: TextStyle(color: Color(0xffFF5E00) , fontWeight: FontWeight.w400 , fontSize: 14),)
              ],
            ),
            SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffFF5E00),
                foregroundColor: Color(0xffffffff),
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(1000),
                ),
              ),

              child: Text('Sign In', style: TextStyle(fontSize: 20 , fontWeight: FontWeight.bold),),
            ),
            SizedBox(height: 12,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Don’t have an account?', style: TextStyle(color: Color(0xff7F4E1D), fontSize: 16 , fontWeight: FontWeight.w400),),
                Text('Sign Up', style: TextStyle(color: Color(0xffFF5E00), fontSize: 16 , fontWeight: FontWeight.w500),),

              ],
            ),

          ],
        ),
      ),
    );
  }
}
