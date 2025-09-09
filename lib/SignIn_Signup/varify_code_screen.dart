import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:sm_tech/Style/style.dart';

import 'package:sm_tech/Widgets/custom_text.dart';

class VarifyCodeScreen extends StatefulWidget {
  const VarifyCodeScreen({super.key});

  @override
  State<VarifyCodeScreen> createState() => _VarifyCodeScreenState();
}

class _VarifyCodeScreenState extends State<VarifyCodeScreen> {
  int _secondsRemaining = 30;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    _secondsRemaining = 30;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() {
          _secondsRemaining--;
        });
      } else {
        _timer?.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    return Scaffold(
      body: Stack(
        children: [
          Padding(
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
                          text: "Verify Code",
                          size: 24.sp,
                          color: blackColor,
                          fontFamily: "Inter",
                          fontWeight: FontWeight.w700,
                        ),
                        SizedBox(height: 10.h),
                        CustomText(
                          text:
                              "Please enter the code we just sent to\nemail pristia@gmail.com",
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
                  child: Pinput(
                    length: 4,
                    obscureText: true,
                    obscuringCharacter: "●",
                    defaultPinTheme: PinTheme(
                      width: 60.w,
                      height: 60.h,
                      textStyle: TextStyle(fontSize: 15.sp),

                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.black.withOpacity(0.5),
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    onCompleted: (value) {
                      if (value.isNotEmpty) {
                        Get.toNamed("/restPass");
                      }
                    },
                  ),
                ),
                SizedBox(height: 10.h),
              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: keyboardHeight > 0 ? keyboardHeight / 6 : 20,
            child: Center(
              child: _secondsRemaining > 0
                  ? CustomText(
                      text: "Resend code in 00:$_secondsRemaining s",
                      size: 14.sp,
                      color: blackColor,
                      fontFamily: "Inter",
                      fontWeight: FontWeight.w400,
                    )
                  : TextButton(
                      onPressed: () {
                        startTimer();
                      },
                      child: Text(
                        "Resend Code",
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontFamily: "Inter",
                          fontWeight: FontWeight.w600,
                          color: blueColor,
                        ),
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
