import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/route_manager.dart';
import 'package:sm_tech/Style/style.dart';
import 'package:sm_tech/Widgets/custom_button.dart';
import 'package:sm_tech/Widgets/custom_text.dart';
import 'package:sm_tech/Widgets/custom_textField.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  // init controller
  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  bool isNotVisible = true;
  String passwordValue = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            top: 60.0,
            left: 16.0,
            right: 16.0,
            bottom: 16.0,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 50.h,
                width: 50.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.black.withOpacity(0.5)),
                ),
                child: IconButton(
                  padding: EdgeInsets.only(left: 7.0),
                  onPressed: () {
                    Get.toNamed("/login");
                  },
                  icon: Icon(Icons.arrow_back_ios, size: 20.sp),
                ),
              ),
              SizedBox(height: 20.h),
              CustomText(
                text: "Welcome to Eduline",
                size: 24.sp,
                color: blackColor,
                fontFamily: "Inter",
                fontWeight: FontWeight.w700,
              ),
              SizedBox(height: 10.h),
              CustomText(
                text:
                    "Let’s join to Eduline learning ecosystem & meet\nour professional mentor. It’s Free!",
                size: 14.sp,
                color: blackColor,
                fontFamily: "Inter",
                fontWeight: FontWeight.w400,
              ),
              SizedBox(height: 40.h),
              Form(
                key: _formKey,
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
                      keybordType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Email requerd";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20.h),
                    CustomText(
                      text: "Full Name",
                      size: 14.sp,
                      color: blackColor,
                      fontFamily: "Inter",
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: 10.h),
                    CustomTextfield(
                      hint: "Pristia Candra",
                      controller: nameController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Name requerd";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20.h),
                    CustomText(
                      text: "Password",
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
                      onchange: (value) {
                        setState(() {
                          passwordValue = value;
                        });
                      },
                    ),
                  ],
                ),
              ),

              SizedBox(height: 10.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    height: 6.h,
                    width: MediaQuery.of(context).size.width / 1.5,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: getPasswordStrengthScore(passwordValue) / 5,
                      child: Container(
                        decoration: BoxDecoration(
                          color: getPasswordStrengthScore(passwordValue) <= 2
                              ? Colors.red
                              : getPasswordStrengthScore(passwordValue) == 3
                              ? Colors.orange
                              : Colors.green,
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 5.h),
                  CustomText(
                    text: passwordValue.isEmpty
                        ? ""
                        : getPasswordStrengthScore(passwordValue) <= 2
                        ? "Weak"
                        : getPasswordStrengthScore(passwordValue) == 3
                        ? "Medium"
                        : "Strong",
                    size: 12.sp,
                    color: getPasswordStrengthScore(passwordValue) <= 2
                        ? Colors.red
                        : getPasswordStrengthScore(passwordValue) == 3
                        ? Colors.orange
                        : Colors.blue,
                    fontFamily: "Inter",
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              CustomText(
                text: passwordValue.isEmpty
                    ? ""
                    : getPasswordStrengthScore(passwordValue) == 4
                    ? "At least 8 characters with a combination of letters and numbers"
                    : "",
                size: 12.sp,
                color: Colors.green,
                fontFamily: "Inter",
                fontWeight: FontWeight.w400,
              ),

              SizedBox(height: 20.h),
              CustomButton(
                height: 56.h,
                width: double.infinity,
                text: "Sign Up",
                bgColor: blueColor,
                onTap: () {
                  if (_formKey.currentState!.validate()) {
                    success(
                      "assets/images/success.svg",
                      "Successfully Registered",
                      "Your account has been registered\nsuccessfully, now let’s enjoy our features!",
                      "Continue",
                      () {
                        Get.toNamed("/location");
                      },
                      20.sp,
                      "Poppins",
                      FontWeight.w600,
                      true,
                    );
                  } else {
                    Fluttertoast.showToast(msg: "Fill up All Filed");
                  }
                },
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomText(
                    text: "Already have an account? ",
                    size: 14.sp,
                    color: blackColor,
                    fontFamily: "Inter",
                    fontWeight: FontWeight.w400,
                  ),
                  InkWell(
                    onTap: () {
                      Get.toNamed("/login");
                    },
                    child: CustomText(
                      text: "Sign In",
                      size: 14.sp,
                      color: blueColor,
                      fontFamily: "Inter",
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
