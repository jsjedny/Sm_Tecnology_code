import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sm_tech/Style/style.dart';
import 'package:sm_tech/Widgets/custom_button.dart';
import 'package:sm_tech/Widgets/custom_text.dart';
import 'package:sm_tech/Widgets/custom_textField.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final fromKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(
          top: 40.0,
          left: 16.0,
          right: 16.0,
          bottom: 16.0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconButton(
              onPressed: () {
                Get.back();
              },
              icon: Icon(Icons.arrow_back_ios),
            ),
            SizedBox(height: 10.h),
            SizedBox(
              height: 100,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomText(
                      text: "Forgot Password",
                      size: 24.sp,
                      color: blackColor,
                      fontFamily: "Inter",
                      fontWeight: FontWeight.w700,
                    ),
                    SizedBox(height: 10.h),
                    CustomText(
                      text:
                          "Enter your email, we will send a\nverification code to email",
                      size: 14.sp,
                      color: blackColor,
                      fontFamily: "Inter",
                      fontWeight: FontWeight.w400,
                      align: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 30.h),
            Form(
              key: fromKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: "Email Address",
                    size: 14.sp,
                    color: blackColor,
                    fontFamily: "Inter",
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: 10.h),
                  CustomTextfield(
                    hint: "pristia@gmail.com",
                    controller: emailController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Email requerd";
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 30.h),
            CustomButton(
              height: 56.h,
              width: double.infinity,
              text: "Continue",
              bgColor: blueColor,
              onTap: () {
                if (fromKey.currentState!.validate()) {
                  Get.toNamed("/varify");
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
