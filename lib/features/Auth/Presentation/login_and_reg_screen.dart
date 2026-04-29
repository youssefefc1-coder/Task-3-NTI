import 'package:flutter/material.dart';
import 'package:nti_task_3/utils/AppAssets/app_images.dart';
import 'package:nti_task_3/utils/AppRoutes/app_routes.dart';

class LoginAndRegScreen extends StatelessWidget {
  const LoginAndRegScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(top: 80, left: 60, child: Image.asset(AppImages.logo)),
          Positioned(
            top: 90,
            child: SizedBox(
              width: 430,
              height: 400,
              child: Image.asset(
                AppImages.childrenBackground,
                fit: BoxFit.fill,
              ),
            ),
          ),
          Positioned(
            top: 180,
            right: 0,
            child: SizedBox(
              width: 220,
              height: 380,
              child: Image.asset(AppImages.childTwo, fit: BoxFit.fill),
            ),
          ),
          Positioned(
            top: 160,
            child: SizedBox(
              width: 380,
              height: 400,
              child: Image.asset(AppImages.childOne, fit: BoxFit.fill),
            ),
          ),
          Positioned(
            bottom: 70,
            child: Container(
              width: 415,
              height: 320,
              decoration: BoxDecoration(
                color: Color(0xff1380A5),
                borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
              ),
              child: Column(
                children: [
                  SizedBox(height: 12),
                  Text(
                    "أهلا بك في مؤسسة المسار",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 14),
                  Text(
                    "للفئات الخاصه",
                    style: TextStyle(
                      color: Color(0xffEEEEEE),
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 30),
                  GestureDetector(
                    onTap: () => Navigator.pushReplacementNamed(
                      context,
                      AppRoutes.login,
                    ),
                    child: Container(
                      width: 220,
                      height: 45,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Center(
                        child: Text(
                          "تسجيل الدخول",
                          style: TextStyle(
                            color: Color(0xff1380A5),
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  GestureDetector(
                    onTap: () => Navigator.pushReplacementNamed(
                      context,
                      AppRoutes.signup,
                    ),
                    child: Container(
                      width: 220,
                      height: 45,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Center(
                        child: Text(
                          "إنشاء حساب",
                          style: TextStyle(
                            color: Color(0xff1380A5),
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Align(
            alignment: AlignmentGeometry.bottomCenter,
            child: Container(
              width: double.infinity,
              height: 95,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.home, color: Color(0xff1380A5), size: 30),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.notifications_outlined,
                      color: Colors.grey,
                      size: 30,
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.calendar_month_outlined,
                      color: Colors.grey,
                      size: 30,
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.person_outlined,
                      color: Colors.grey,
                      size: 30,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
