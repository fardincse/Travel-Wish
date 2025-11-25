import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:travel_wish/Common_Widget/custom_ele_button.dart';
import 'package:travel_wish/Common_Widget/custom_text_button.dart';
import 'package:travel_wish/Common_Widget/text_from_filed.dart';
import 'package:travel_wish/App_UI/Auth/SignUp/sign_up.dart';
import 'package:travel_wish/App_UI/Auth/ForgotPassword/forget_password.dart';
import 'package:travel_wish/App_UI/Home/home.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();

  bool _obscureText = true;

  TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121C21),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          'Login',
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
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    SizedBox(height: 20),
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
                    SizedBox(height: 20),
                    TextInputFiled(
                      controller: _passwordController,
                      keyBoardType: TextInputType.text,
                      hintText: 'Password',
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r'[a-zA-Z0-9@._%-]'),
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
                          return 'Please Enter your Password';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20.h,),
                    CustomTextButton(buttonName: 'Forgot Password?', onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => ForgetPassword()));
                    }, color: Color(0xFF2B6BED)),
                    SizedBox(height: 50.h),
                    Button(
                      buttonName: 'Sign in',
                      onPressed: (){
                        if (_formKey.currentState!.validate()) {
                          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Home()));
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Don\'t have an account?',
              style: TextStyle(
                fontSize: 14.sp,
                color: Color(0xFF9EA6BA),
              ),
            ),
            CustomTextButton(
              buttonName: 'Register',
              color: Color(0xFF2B6BED),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Signup()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
