import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sm_tech/Style/style.dart';
import 'package:sm_tech/Widgets/custom_button.dart';
import 'package:sm_tech/Widgets/custom_text.dart';
import 'package:sm_tech/Widgets/custom_textField.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  TextEditingController passwordController = TextEditingController();
  TextEditingController conPasswordController = TextEditingController();

  final fromKey = GlobalKey<FormState>();

  bool isNotVisible = true;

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
              height: 120,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomText(
                      text: "Reset Password",
                      size: 24.sp,
                      color: blackColor,
                      fontFamily: "Inter",
                      fontWeight: FontWeight.w700,
                    ),
                    SizedBox(height: 10.h),
                    CustomText(
                      text:
                          "Your password must be at least 8 characters\nlong and include a combination of letters,\nnumbers",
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
            SizedBox(height: 20.h),
            Center(
              child: Form(
                key: fromKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: "New Password",
                      size: 14.sp,
                      color: blackColor,
                      fontFamily: "Inter",
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: 10.h),
                    CustomTextfield(
                      hint: "yourpassword",
                      controller: passwordController,
                      obserText: isNotVisible,
                      sufixIcon: isNotVisible
                          ? Icons.visibility_off
                          : Icons.visibility,
                      onSuffixTap: () {
                        setState(() {
                          isNotVisible = !isNotVisible;
                        });
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Password requerd";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20.h),
                    CustomText(
                      text: "Confirm New Password",
                      size: 14.sp,
                      color: blackColor,
                      fontFamily: "Inter",
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: 10.h),
                    CustomTextfield(
                      hint: "yourpassword",
                      controller: conPasswordController,
                      obserText: isNotVisible,
                      sufixIcon: isNotVisible
                          ? Icons.visibility_off
                          : Icons.visibility,
                      onSuffixTap: () {
                        setState(() {
                          isNotVisible = !isNotVisible;
                        });
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Password requerd";
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 30.h),
            CustomButton(
              height: 56.h,
              width: double.infinity,
              text: "Submit",
              bgColor: blueColor,
              onTap: () {
                if (fromKey.currentState!.validate()) {
                  success(
                    "assets/images/varify.svg",
                    "Success",
                    "Your password is succesfully\ncreated",
                    "Continue",
                    () {
                      Get.offAllNamed("/login");
                    },
                    20.sp,
                    "Inter",
                    FontWeight.w700,
                    false,
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
