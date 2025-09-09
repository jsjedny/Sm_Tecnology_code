import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sm_tech/Style/style.dart';
import 'package:sm_tech/Widgets/custom_text.dart';

import 'package:sm_tech/Widgets/svg_pic.dart';

class OnboardingScreenOne extends StatelessWidget {
  const OnboardingScreenOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(
          top: 80.0,
          left: 10.0,
          right: 10.0,
          bottom: 10.0,
        ),
        child: Center(
          child: Column(
            children: [
              SvgPic(asstestName: "assets/images/onboarding.svg"),
              SizedBox(height: 30.h),
              CustomText(
                align: TextAlign.center,
                text: "Best online courses\nin the world",
                size: 24.sp,
                color: blackColor,
                fontFamily: "Inter",
                fontWeight: FontWeight.w700,
              ),
              SizedBox(height: 10.h),
              CustomText(
                align: TextAlign.center,
                text:
                    "Now you can learn anywhere, anytime, even if\nthere is no internet access!",
                size: 14.sp,
                color: blackColor,
                fontFamily: "Inter",
                fontWeight: FontWeight.w400,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
