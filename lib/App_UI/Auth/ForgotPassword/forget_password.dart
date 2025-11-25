import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:travel_wish/Common_Widget/custom_ele_button.dart';
import 'package:travel_wish/Common_Widget/custom_text_button.dart';
import 'package:travel_wish/Common_Widget/text_from_filed.dart';
import 'package:travel_wish/App_UI/Auth/Login/login.dart';
import 'package:travel_wish/App_UI/Auth/ForgotPassword/otp.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {

  final TextEditingController _emailController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121C21),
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
                    'Password Reset',
                    style: TextStyle(
                      fontSize: 24.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                  Text(
                    'Enter the email linked to your account. We\'ll send instructions to reset your password.',
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 10.h,),
                  TextInputFiled(
                    controller: _emailController,
                    hintText: 'E-mail',
                    keyBoardType: TextInputType.emailAddress,
                    inputFormatters: [LengthLimitingTextInputFormatter(50)],
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please Enter Your E-mail address';
                      }
                      String pattern =
                          r'^[a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$';
                      RegExp regex = RegExp(pattern);
                        
                      if (!regex.hasMatch(value)) {
                        return 'Enter a valid email';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20.h,),
                  Button(
                    buttonName: 'Send Reset Link',
                    onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => OTP()));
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
