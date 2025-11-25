import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:travel_wish/Common_Widget/custom_ele_button.dart';
import 'package:travel_wish/App_UI/Auth/Login/login.dart';

class OnBording extends StatelessWidget{

  const OnBording({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121C21),
      body: Column(
        children: [
          Container(
            width: 390.w,
            height: 320.h,
            decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage('assets/images/image7.png',), fit: BoxFit.cover)
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Text(
                        'Discover Your Next Adventure',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 28.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white
                        ),
                      ),
                      Text(
                        'Explore curated destinations, save your favorites, and plan your dream trip with ease.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: Colors.white
                        ),
                      )
                    ],
                  ),
                  Button(
                    buttonName: 'Get Started', 
                    onPressed: (){
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Login()));
                    }
                    )
                ],
              ),
              ),
          )
        ],
      ),
    );
  }
}