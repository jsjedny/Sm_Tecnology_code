import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sm_tech/Style/style.dart';
import 'package:sm_tech/Widgets/custom_text.dart';
import 'package:sm_tech/Widgets/svg_pic.dart';

class OnboardingScreenTwo extends StatefulWidget {
  const OnboardingScreenTwo({super.key});

  @override
  State<OnboardingScreenTwo> createState() => _OnboardingScreenTwoState();
}

class _OnboardingScreenTwoState extends State<OnboardingScreenTwo> {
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
              SvgPic(asstestName: "assets/images/onboarding2.svg"),
              SizedBox(height: 30.h),
              CustomText(
                align: TextAlign.center,
                text: "Explore your new skill\ntoday",
                size: 24.sp,
                color: blackColor,
                fontFamily: "Inter",
                fontWeight: FontWeight.w700,
              ),
              SizedBox(height: 10.h),
              CustomText(
                align: TextAlign.center,
                text:
                    "Our platform is designed to help you explore\nnew skills. Let’s learn & grow with Eduline!",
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
