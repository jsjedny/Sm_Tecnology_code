import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:sm_tech/Style/style.dart';
import 'package:sm_tech/Widgets/custom_button.dart';
import 'package:sm_tech/Widgets/custom_text.dart';
import 'package:sm_tech/Widgets/custom_textField.dart';
import 'package:sm_tech/Widgets/svg_pic.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // init variable
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  bool onVisibale = true;
  bool isRemember = false;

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
            children: [
              SizedBox(
                height: 200.h,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPic(asstestName: "assets/images/bulb.svg"),
                      SizedBox(height: 10.h),
                      CustomText(
                        text: "Welcome Back!",
                        size: 32.sp,
                        color: blackColor,
                        fontFamily: "Inter",
                        fontWeight: FontWeight.w700,
                      ),
                      SizedBox(height: 10.h),
                      CustomText(
                        text: "Please login first to start your Theory Test.",
                        size: 14.sp,
                        color: blackColor,
                        fontFamily: "Inter",
                        fontWeight: FontWeight.w400,
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 10.h),

              Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: "Email Address",
                      size: 14.sp,
                      color: blackColor,
                      fontFamily: "Inter",
                      fontWeight: FontWeight.w600,
                      align: TextAlign.start,
                    ),
                    SizedBox(height: 10.h),
                    CustomTextfield(
                      hint: "pristia@gmail.com",
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Email requard";
                        }
                        return null;
                      },
                      controller: emailController,
                      obserText: false,
                      keybordType: TextInputType.emailAddress,
                    ),
                    SizedBox(height: 10.h),
                    CustomText(
                      text: "Password",
                      size: 14.sp,
                      color: blackColor,
                      fontFamily: "Inter",
                      fontWeight: FontWeight.w600,
                      align: TextAlign.start,
                    ),
                    SizedBox(height: 10.h),
                    CustomTextfield(
                      hint: "yourpassword",
                      controller: passwordController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Password requard";
                        }
                        return null;
                      },
                      obserText: onVisibale,
                      sufixIcon: onVisibale
                          ? Icons.visibility_off
                          : Icons.visibility,
                      onSuffixTap: () {
                        setState(() {
                          onVisibale = !onVisibale;
                        });
                      },
                      keybordType: TextInputType.emailAddress,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              SizedBox(
                width: MediaQuery.of(context).size.width,
                height: 20,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Checkbox(
                          value: isRemember,
                          onChanged: (bool? value) {
                            setState(() {
                              isRemember = value ?? false;
                            });
                          },
                        ),
                        CustomText(
                          text: "Remember Me",
                          size: 14.sp,
                          color: blackColor,
                          fontFamily: "Inter",
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
                    InkWell(
                      onTap: () {
                        Get.toNamed("/forget");
                      },
                      child: CustomText(
                        text: "Forgot Password",
                        size: 14.sp,
                        color: blackColor,
                        fontFamily: "Inter",
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 40.h),
              CustomButton(
                height: 56.sp,
                width: double.infinity,
                text: "Sign In",
                bgColor: blueColor,
                onTap: () {
                  if (formKey.currentState!.validate()) {
                    Get.offAllNamed("/homePage");
                  } else {
                    Fluttertoast.showToast(msg: "All Field are requerid!");
                  }
                },
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomText(
                    text: "New to Theory Test? ",
                    size: 14.sp,
                    color: blackColor,
                    fontFamily: "Inter",
                    fontWeight: FontWeight.w400,
                  ),
                  InkWell(
                    onTap: () {
                      Get.toNamed("/signup");
                    },
                    child: CustomText(
                      text: "Create Account",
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
