import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:travel_wish/App_UI/Auth/Login/login.dart';
import 'package:travel_wish/Common_Widget/custom_ele_button.dart';
import 'package:travel_wish/Provider/WishlistProvider/wishlist_provider.dart';

class Profile extends StatelessWidget{
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121C21),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          onPressed: (){Navigator.pop(context);}, 
          icon: Icon(Icons.arrow_back, size: 30.sp, color: Colors.white,)
        ),
        title: Text(
          'Profile',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
            color: Colors.white
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30.h,),
            Center(
              child: CircleAvatar(
                radius: 64.r,
                backgroundImage: AssetImage('assets/images/profile.jpg'),
                backgroundColor: Colors.grey,
              ),
            ),
            SizedBox(height: 20.h,),
            Center(
              child: Text(
                'Fardin Ahammad',
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w700,
                  color: Colors.white
                ),
              ),
            ),
            Center(
              child: Text(
                'Travel Enthusiast\nJoined in 2021',
                style: TextStyle(
                  fontSize: 16.sp,
                  color: Color(0xFF91ADC9)
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 30.h,),
            Text(
              'My Wishlist',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
                color: Colors.white
              ),
            ),
            SizedBox(height: 10.h,),
            Row(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      height: 48,
                      width: 48,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Color(0xFF243647)
                      ),
                    ),
                    Icon(Icons.favorite_border, size: 30, color: Colors.white,)
                  ],
                ),
                SizedBox(width: 10.w,),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dream Destinations',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.white
                      ),
                    ),
                    Text(
                      '${context.read<WishlistProvider>().wishList.length} place',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Color(0xFF91ADC9)
                      ),
                    )
                  ],
                )
              ],
            ),
            SizedBox(height: 30.h,),
            Text(
              'Account',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
                color: Colors.white
              ),
            ),
            SizedBox(height: 10.h,),
            Row(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Color(0xFF243647)
                      ),
                    ),
                    Icon(Icons.settings_outlined, size: 25, color: Colors.white,)
                  ],
                ),
                SizedBox(width: 10.w,),
                Text(
                  'Change Password',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h,),
            Row(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Color(0xFF243647)
                      ),
                    ),
                    Icon(Icons.verified_user_outlined, size: 25, color: Colors.white,)
                  ],
                ),
                SizedBox(width: 10.w,),
                Text(
                  'Privacy Policy',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white
                  ),
                ),
              ],
            ),
            SizedBox(height: 150.h,),
            Button(
              buttonName: 'Log Out', 
              buttonColor: Color(0xFF243647),
              onPressed: (){
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Login()));
              }
              )
          ],
        ),
        ),
    );
  }
}