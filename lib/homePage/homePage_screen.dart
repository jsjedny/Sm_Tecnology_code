import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sm_tech/Style/style.dart';
import 'package:sm_tech/Widgets/custom_text.dart';

class HomepageScreen extends StatelessWidget {
  const HomepageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CustomText(
          text: "Welcome to HomePage",
          size: 15.sp,
          color: blackColor,
          fontFamily: "Inter",
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}
