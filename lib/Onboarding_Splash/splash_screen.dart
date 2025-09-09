import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sm_tech/Style/style.dart';
import 'package:sm_tech/Widgets/custom_text.dart';
import 'package:sm_tech/Widgets/svg_pic.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  // nevigate another page
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      Get.offNamed("/mainOnboarding");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Align(
        alignment: Alignment(0, -0.2),
        child: Padding(
          padding: const EdgeInsets.all(9.5),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPic(asstestName: "assets/images/splash.svg"),
                  SizedBox(height: 10.h),
                  CustomText(
                    text: "Theory test in my language",
                    size: 24.sp,
                    color: blackColor,
                    fontFamily: "Figtree",
                    fontWeight: FontWeight.w700,
                  ),
                  SizedBox(height: 10.h),
                  CustomText(
                    text:
                        "I must write the real test will be in English\nlanguage and this app just helps you to\nunderstand the materials in your\nlanguage",
                    size: 14.sp,
                    color: blackColor,
                    fontFamily: "Inter",
                    fontWeight: FontWeight.w400,
                    align: TextAlign.center,
                  ),
                ],
              ),

              SvgPic(asstestName: "assets/images/loading.svg").animate().rotate(
                begin: 0,
                end: 2 * 3.14159,
                duration: Duration(seconds: 8),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
