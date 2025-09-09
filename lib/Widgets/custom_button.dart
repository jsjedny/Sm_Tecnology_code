import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sm_tech/Style/style.dart';

class CustomButton extends StatelessWidget {
  final double height;
  final double width;
  final String text;
  final Color bgColor;
  final VoidCallback onTap;

  const CustomButton({
    super.key,
    required this.height,
    required this.width,
    required this.text,
    required this.bgColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,

      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(32.r),
          ),
          backgroundColor: bgColor,
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 16.sp,
            fontFamily: "Inter",
            fontWeight: FontWeight.w700,
            color: whiteColor,
          ),
        ),
      ),
    );
  }
}
