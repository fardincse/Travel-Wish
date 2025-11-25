import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:travel_wish/Common_Widget/custom_ele_button.dart';
import 'package:travel_wish/Common_Widget/custom_text_button.dart';
import 'package:travel_wish/Common_Widget/text_from_filed.dart';
import 'package:travel_wish/App_UI/Auth/Login/login.dart';
import 'set_new_password.dart';

class OTP extends StatefulWidget {
  const OTP({super.key});

  @override
  State<OTP> createState() => _OTPState();
}

class _OTPState extends State<OTP> {

  final TextEditingController _emailController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: Colors.white, size: 25.w),
        ),
        title: Text(
          'Forgot Password',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  SizedBox(height: 20),
                  Text(
                    'Enter OTP',
                    style: TextStyle(
                      fontSize: 24.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                  Text(
                    'Please check your inbox (and spam folder) for the one-time password sent to your registered email.',
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 10.h,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 50,
                        child: TextInputFiled(
                          controller: _emailController,
                          hintText: '',
                          keyBoardType: TextInputType.emailAddress,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                            LengthLimitingTextInputFormatter(1)
                            ],
                        ),
                      ),
                      SizedBox(width: 10.w,),
                      SizedBox(
                        width: 50,
                        child: TextInputFiled(
                          controller: _emailController,
                          hintText: '',
                          keyBoardType: TextInputType.emailAddress,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                            LengthLimitingTextInputFormatter(1)
                            ],
                        ),
                      ),
                      SizedBox(width: 10.w,),
                      SizedBox(
                        width: 50,
                        child: TextInputFiled(
                          controller: _emailController,
                          hintText: '',
                          keyBoardType: TextInputType.emailAddress,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                            LengthLimitingTextInputFormatter(1)
                            ],
                        ),
                      ),
                      SizedBox(width: 10.w,),
                      SizedBox(
                        width: 50,
                        child: TextInputFiled(
                          controller: _emailController,
                          hintText: '',
                          keyBoardType: TextInputType.emailAddress,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                            LengthLimitingTextInputFormatter(1)
                            ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h,),
                  CustomTextButton(buttonName: 'Resend OTP', onPressed: (){}, color: Color(0xFF2B6BED)),
                  SizedBox(height: 40.h,),
                  Button(
                    buttonName: 'Verify',
                    onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => NewPassword()));
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
        child: CustomTextButton(
          buttonName: 'Back to Login',
          color: Color(0xFF2B6BED),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Login()),
            );
          },
        ),
      ),
    );
  }
}
