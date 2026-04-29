import 'package:flutter/material.dart';
import 'package:nti_task_3/features/Auth/Presentation/login_and_reg_screen.dart';
import 'package:nti_task_3/features/Auth/Presentation/otp_verify_screen.dart';
import 'package:nti_task_3/features/Auth/Presentation/sign_up_screen.dart';
import 'package:nti_task_3/features/auth/Presentation/login_screen.dart';
import 'package:nti_task_3/features/auth/Presentation/splash_screen.dart';
import 'package:nti_task_3/utils/AppRoutes/app_routes.dart';

void main() async {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      routes: {
        AppRoutes.loginAndReg: (context) => LoginAndRegScreen(),
        AppRoutes.splash: (context) => SplashScreen(),
        AppRoutes.login: (context) => LoginScreen(),
        AppRoutes.signup: (context) => SignUpScreen(),
        AppRoutes.verifyAuth: (context) => VerifyScreen(),
      },
      initialRoute: AppRoutes.splash,
    );
  }
}
