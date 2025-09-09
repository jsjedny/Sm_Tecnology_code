import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sm_tech/Onboarding_Splash/main_onboarding_screen.dart';
import 'package:sm_tech/Onboarding_Splash/splash_screen.dart';
import 'package:sm_tech/SignIn_Signup/forget_password_screen.dart';
import 'package:sm_tech/SignIn_Signup/login_screen.dart';
import 'package:sm_tech/SignIn_Signup/reset_password_screen.dart';
import 'package:sm_tech/SignIn_Signup/signup_screen.dart';
import 'package:sm_tech/SignIn_Signup/varify_code_screen.dart';
import 'package:sm_tech/homePage/homePage_screen.dart';
import 'package:sm_tech/location_lenguege/lenguege_screen.dart';
import 'package:sm_tech/location_lenguege/location_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      splitScreenMode: true,
      minTextAdapt: true,
      designSize: Size(375, 812),
      builder: (_, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          initialRoute: "/splash",
          getPages: [
            GetPage(name: "/splash", page: () => SplashScreen()),
            GetPage(
              name: "/mainOnboarding",
              page: () => MainOnboardingScreen(),
            ),
            GetPage(name: "/login", page: () => LoginScreen()),
            GetPage(name: "/signup", page: () => SignupScreen()),
            GetPage(name: "/forget", page: () => ForgetPasswordScreen()),
            GetPage(name: "/varify", page: () => VarifyCodeScreen()),
            GetPage(name: "/restPass", page: () => ResetPasswordScreen()),
            GetPage(name: "/location", page: () => LocationScreen()),
            GetPage(name: "/lenguege", page: () => LenguegeScreen()),
            GetPage(name: "/homePage", page: () => HomepageScreen()),
          ],
        );
      },
    );
  }
}
