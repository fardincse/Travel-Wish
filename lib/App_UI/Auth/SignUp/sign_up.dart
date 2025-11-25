import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/services.dart';
import 'package:travel_wish/Common_Widget/custom_ele_button.dart';
import 'package:travel_wish/Common_Widget/custom_text_button.dart';
import 'package:travel_wish/Common_Widget/text_from_filed.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _rePasswordController = TextEditingController();
  bool _obscureText = true;
  bool _cobsecureText = true;
  bool _isCheck = false;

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
          'Sign Up',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(height: 30),
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Name',
                      style: TextStyle(fontSize: 16.sp, color: Colors.white),
                    ),
                    SizedBox(height: 5.h),
                    TextInputFiled(
                      controller: _nameController,
                      keyBoardType: TextInputType.text,
                      hintText: 'Enter your name',
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z ]')),
                        LengthLimitingTextInputFormatter(30),
                      ],
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please Enter a UserName';
                        } else if (value.length < 4) {
                          return 'Please enter a valid name';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 10),
                    Text(
                      'E-mail',
                      style: TextStyle(fontSize: 16.sp, color: Colors.white),
                    ),
                    SizedBox(height: 5.h),
                    TextInputFiled(
                      controller: _emailController,
                      keyBoardType: TextInputType.emailAddress,
                      hintText: 'Enter your E-mail',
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
                    SizedBox(height: 10),
                    Text(
                      'Password',
                      style: TextStyle(fontSize: 16.sp, color: Colors.white),
                    ),
                    SizedBox(height: 5.h),
                    TextInputFiled(
                      controller: _passwordController,
                      keyBoardType: TextInputType.text,
                      hintText: 'Enter a strong password',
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
                          return 'Please Emter a Password';
                        }
                        if (value.length < 8) {
                          return 'Password must be at least 8 characters';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Confirm password',
                      style: TextStyle(fontSize: 16.sp, color: Colors.white),
                    ),
                    SizedBox(height: 5.h),
                    TextInputFiled(
                      controller: _rePasswordController,
                      keyBoardType: TextInputType.text,
                      hintText: 'Confirm your password',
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
                    SizedBox(height: 20.h),
                    Row(
                      children: [
                        Checkbox(
                          value: _isCheck,
                          onChanged: (value) {
                            setState(() {
                              _isCheck = value!;
                            });
                          },
                        ),
                        Text(
                          'I agree to the Terms & Conditions',
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: Color(0xFF9EA6BA),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h),
                    Button(
                      buttonName: 'Sign Up',
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {}
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Alredy have an account?',
                    style: TextStyle(fontSize: 14.sp, color: Color(0xFF9EA6BA)),
                  ),
                  CustomTextButton(
                    buttonName: 'Login',
                    color: Color.fromARGB(255, 68, 113, 229),
                    onPressed: () {
                      Navigator.pop(context);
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
