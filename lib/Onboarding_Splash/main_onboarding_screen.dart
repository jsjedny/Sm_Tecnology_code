import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sm_tech/Onboarding_Splash/onboarding_screen_one.dart';
import 'package:sm_tech/Onboarding_Splash/onboarding_screen_two.dart';
import 'package:sm_tech/Style/style.dart';
import 'package:sm_tech/Widgets/custom_button.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class MainOnboardingScreen extends StatefulWidget {
  const MainOnboardingScreen({super.key});

  @override
  State<MainOnboardingScreen> createState() => _MainOnboardingScreenState();
}

class _MainOnboardingScreenState extends State<MainOnboardingScreen> {
  // controller
  PageController controller = PageController();
  int curInx = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: controller,
            onPageChanged: (index) {
              setState(() {
                curInx = index;
              });
            },
            children: [OnboardingScreenOne(), OnboardingScreenTwo()],
          ),
          Align(
            alignment: Alignment(0, 0.55),
            child: SmoothPageIndicator(
              controller: controller,
              count: 2,
              effect: WormEffect(
                dotHeight: 8.h,
                dotWidth: 8.w,
                dotColor: lightBlue,
                activeDotColor: blueColor,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Align(
              alignment: Alignment(0, 0.95),
              child: CustomButton(
                height: 56.sp,
                width: double.infinity,
                text: curInx == 0 ? "Next" : "Get Started",
                bgColor: blueColor,
                onTap: () {
                  if (curInx == 0) {
                    controller.nextPage(
                      duration: Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  } else {
                    Get.offAllNamed("/login");
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
