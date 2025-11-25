import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FilterButton extends StatelessWidget{

  final String buttonName;
  final VoidCallback onPressed;

  const FilterButton({super.key, required this.buttonName, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed, 
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xFF243647),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 6.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(8.r)
        )
      ),
      child: Text(
        buttonName,
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w700,
          color: Colors.white
        ),
      )
      );
  }
}