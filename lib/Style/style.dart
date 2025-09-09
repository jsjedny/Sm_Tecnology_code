import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sm_tech/Widgets/custom_button.dart';
import 'package:sm_tech/Widgets/custom_text.dart';
import 'package:sm_tech/Widgets/svg_pic.dart';

const Color blackColor = Colors.black;
const Color blueColor = Colors.blue;
const Color whiteColor = Colors.white;
Color lightBlue = Colors.blue.withOpacity(0.3);

int getPasswordStrengthScore(String password) {
  if (password.isEmpty) return 0;
  int score = 0;

  if (password.length >= 6) score++;
  if (password.length >= 8) score++;
  if (password.contains(RegExp(r'[A-Z]'))) score++;
  if (password.contains(RegExp(r'[0-9]'))) score++;
  if (password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) score++;

  return score;
}

void success(
  String assetsName,
  String title,
  String subTitle,
  String btnText,
  VoidCallback ontap,
  double fontSize,
  String fontFamily,
  FontWeight fontw,
  bool exit,
) {
  Get.dialog(
    AlertDialog(
      content: Stack(
        children: [
          IntrinsicHeight(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 20.h),
                SvgPic(asstestName: assetsName),
                SizedBox(height: 20.h),
                CustomText(
                  text: title,
                  size: fontSize,
                  color: blackColor,
                  fontFamily: fontFamily,
                  fontWeight: FontWeight.w600,
                  align: TextAlign.center,
                ),
                SizedBox(height: 10.h),
                CustomText(
                  text: subTitle,
                  size: 14.sp,
                  color: blackColor,
                  fontFamily: "Inter",
                  fontWeight: FontWeight.w400,
                  align: TextAlign.center,
                ),
                SizedBox(height: 20.h),

                CustomButton(
                  height: 56.h,
                  width: double.infinity,
                  text: btnText,
                  bgColor: blueColor,
                  onTap: ontap,
                ),
              ],
            ),
          ),

          Positioned(
            top: 2,
            right: -10,
            child: Visibility(
              visible: exit,
              child: IconButton(
                onPressed: () {
                  Get.back();
                },
                icon: Icon(Icons.close),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
