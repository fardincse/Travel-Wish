import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void showSnackBarMessenger(
  BuildContext context, String message
){
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(
      message,
      style: TextStyle(
          fontSize: 14.sp,
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
        textAlign: TextAlign.center,
    ),
    backgroundColor: Colors.white,
    duration: Duration(seconds: 1),
      behavior: SnackBarBehavior.floating,
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
    
  );
}