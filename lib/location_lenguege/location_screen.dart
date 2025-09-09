import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sm_tech/Style/style.dart';
import 'package:sm_tech/Widgets/custom_button.dart';
import 'package:sm_tech/Widgets/custom_text.dart';
import 'package:sm_tech/Widgets/svg_pic.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPic(asstestName: "assets/images/maps.svg"),
              SizedBox(height: 30.h),
              CustomText(
                text: "Enable Location",
                size: 20.sp,
                color: blackColor,
                fontFamily: "Inter",
                fontWeight: FontWeight.w700,
              ),
              SizedBox(height: 10.h),
              CustomText(
                text:
                    "Kindly allow us to access your location to\nprovide you with suggestions for nearby\nsalons",
                size: 14.sp,
                color: blackColor,
                fontFamily: "Inter",
                fontWeight: FontWeight.w400,
                align: TextAlign.center,
              ),
              SizedBox(height: 30.h),
              CustomButton(
                height: 56.h,
                width: double.infinity,
                text: "Enable",
                bgColor: blueColor,
                onTap: () {},
              ),
              SizedBox(height: 20.h),
              InkWell(
                onTap: () {
                  Get.toNamed("lenguege");
                },
                child: CustomText(
                  text: "Skip, Not Now",
                  size: 16.sp,
                  color: blackColor,
                  fontFamily: "Inter",
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
