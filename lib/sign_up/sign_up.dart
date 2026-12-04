import 'package:flutter/material.dart';
import 'package:untitled2/home_nav/home_nav.dart';
class  SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Colors.white,
      appBar:AppBar(
        backgroundColor:Colors.white,
        title: Text('Sign Up',style: TextStyle(color: Color(0xffFF5E00) , fontWeight: FontWeight.w400 , fontSize:24 ),),
        centerTitle: true,
        leading:IconButton(onPressed:() {
          Navigator.pop(context);
        }
          , icon: Icon(Icons.arrow_back_ios_new , color: Color(0xffFF5E00),) ,),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 24),
            Image.asset('assets/images/SignUp.png' ,height: 232 , width: 232, ),
            SizedBox(height: 14,),
            Text(
              'Please enter your information to \n create an account.',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w400,
                color: Color(0xff6D3805),
              ),
            ),
            SizedBox(height: 32),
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
            SizedBox(height: 18),
            TextFormField(
              decoration: InputDecoration(
                filled: true,
                fillColor: Color(0xffF3F3F3),
                hintText: 'Confirm Password',
                hintStyle: TextStyle(color: Color(0xffAC8E71) , fontSize: 16, fontWeight: FontWeight.w400,),
                suffixIcon: Icon(Icons.remove_red_eye_outlined , color: Color(0xffAC8E71),),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=> HomeNav(),),
                    ((route) => false), );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffFF5E00),
                foregroundColor: Color(0xffffffff),
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(1000),
                ),
              ),

              child: Text('Sign Up', style: TextStyle(fontSize: 20 , fontWeight: FontWeight.bold),),
            ),


          ],
        ),
      ),

    );
  }
}
