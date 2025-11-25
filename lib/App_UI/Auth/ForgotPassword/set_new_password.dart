import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:travel_wish/Common_Widget/custom_ele_button.dart';
import 'package:travel_wish/Common_Widget/text_from_filed.dart';
import 'package:travel_wish/App_UI/Auth/Login/login.dart';

class NewPassword extends StatefulWidget {
  const NewPassword({super.key});

  @override
  State<NewPassword> createState() => _NewPasswordState();
}

class _NewPasswordState extends State<NewPassword> {

  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _rePasswordController = TextEditingController();
  bool _obscureText = true;
  bool _cobsecureText = true;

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
          'New Password',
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
                    'Create New Password',
                    style: TextStyle(
                      fontSize: 24.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                  Text(
                    'Your new password must be at least 8 characters long and include a mix of letters, numbers, and symbols.',
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 10.h,),
                  TextInputFiled(
                      controller: _passwordController,
                      keyBoardType: TextInputType.text,
                      hintText: 'New password',
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r'[a-zA-Z0-9@$#&._%-]'),
                        ),
                        LengthLimitingTextInputFormatter(32),
                      ],
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _obscureText = !_obscureText;
                          });
                        },
                        icon: Icon(
                          _obscureText
                              ? Icons.visibility_off
                              : Icons.visibility,
                          size: 20,
                          color: Colors.grey[800],
                        ),
                      ),
                      obText: _obscureText,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please Enter a Password';
                        }
                        if (value.length < 8) {
                          return 'Password must be at least 8 characters';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20.h),
                    TextInputFiled(
                      controller: _rePasswordController,
                      keyBoardType: TextInputType.text,
                      hintText: 'Confirm new password',
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r'[a-zA-Z0-9@$#&._%-]'),
                        ),
                        LengthLimitingTextInputFormatter(32),
                      ],
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _cobsecureText = !_cobsecureText;
                          });
                        },
                        icon: Icon(
                          _cobsecureText
                              ? Icons.visibility_off
                              : Icons.visibility,
                          size: 20,
                          color: Colors.grey[800],
                        ),
                      ),
                      obText: _cobsecureText,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please comflim your password';
                        } else if (value != _passwordController.text) {
                          return 'Password didn\'t match,';
                        }
                        return null;
                      },
                    ),
                  SizedBox(height: 30.h,),
                  Button(
                    buttonName: 'Save',
                    onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => Login()));
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
