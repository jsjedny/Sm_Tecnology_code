import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:sm_tech/Style/style.dart';
import 'package:sm_tech/Widgets/custom_button.dart';
import 'package:sm_tech/Widgets/custom_text.dart';
import 'package:sm_tech/Widgets/svg_pic.dart';

class LenguegeScreen extends StatefulWidget {
  const LenguegeScreen({super.key});

  @override
  State<LenguegeScreen> createState() => _LenguegeScreenState();
}

class _LenguegeScreenState extends State<LenguegeScreen> {
  List<Map<String, String>> countres = [
    {"name": "English (US)", "flag": "assets/images/flags/us.svg"},
    {"name": "Indonesia", "flag": "assets/images/flags/indo.svg"},
    {"name": "Afghanistan", "flag": "assets/images/flags/afga.svg"},
    {"name": "Algeria", "flag": "assets/images/flags/al.svg"},
    {"name": "Malaysia", "flag": "assets/images/flags/malasya.svg"},
    {"name": "Arabic", "flag": "assets/images/flags/uaa.svg"},
    {"name": "Bangladesh", "flag": "assets/images/flags/bd.svg"},
  ];

  int selectedInx = 0;
  String selectedLen = "English (US)";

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
            SizedBox(height: 20.h),
            CustomText(
              text: "What is Your Mother Language",
              size: 20.sp,
              color: blackColor,
              fontFamily: "Inter",
              fontWeight: FontWeight.w700,
            ),
            SizedBox(height: 10.h),
            CustomText(
              text:
                  "Discover what is a podcast description and\npodcast summary.",
              size: 14.sp,
              color: blackColor,
              fontFamily: "Inter",
              fontWeight: FontWeight.w400,
            ),

            SizedBox(
              height: MediaQuery.of(context).size.height / 1.6,
              child: ListView.builder(
                itemCount: countres.length,
                itemBuilder: (context, index) {
                  final data = countres[index];
                  return ListTile(
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 15,
                      horizontal: 5,
                    ),
                    leading: SizedBox(
                      height: 30.h,
                      width: 30.w,
                      child: SvgPic(asstestName: data["flag"]!),
                    ),
                    title: CustomText(
                      text: data["name"]!,
                      size: 16.sp,
                      color: blackColor,
                      fontFamily: "Inter",
                      fontWeight: FontWeight.w600,
                    ),
                    trailing: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          selectedInx = index;
                          selectedLen = data["name"]!;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            selectedInx == index ? 32.r : 10.r,
                          ),
                        ),
                        elevation: 0.0,
                        backgroundColor: selectedInx == index
                            ? blueColor
                            : whiteColor,
                        foregroundColor: selectedInx == index
                            ? whiteColor
                            : Colors.black.withOpacity(0.5),
                      ),
                      child: Text(
                        selectedInx == index ? "✓ Selected" : "Select",
                        style: TextStyle(
                          fontFamily: "Inter",
                          fontWeight: FontWeight.w500,
                          fontSize: 12.sp,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 20.h),
            CustomButton(
              height: 56.h,
              width: double.infinity,
              text: "Continue",
              bgColor: blueColor,
              onTap: () {
                Get.offAllNamed("/login");
                Fluttertoast.showToast(
                  msg: "Selected language is : $selectedLen",
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
