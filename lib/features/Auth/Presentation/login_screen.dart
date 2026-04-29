import 'package:flutter/material.dart';
import 'package:nti_task_3/utils/AppAssets/app_images.dart';
import 'package:nti_task_3/utils/AppRoutes/app_routes.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(top: 120, left: 60, child: Image.asset(AppImages.logo)),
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
            bottom: 70,
            child: Container(
              width: 415,
              height: 480,
              decoration: BoxDecoration(
                color: Color(0xff1380A5),
                borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
              ),
              child: Column(
                children: [
                  SizedBox(height: 20),
                  Text(
                    "أهلا بك نحن سعداء بعودتك",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "من فضلك قم بتسجيل الدخول",
                    style: TextStyle(
                      color: Color(0xffEEEEEE),
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 27),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: TextField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(
                          Icons.person_pin_outlined,
                          size: 30,
                          color: Color(0xff1380A5),
                        ),
                        hintText: "رقم الهاتف",
                        hintStyle: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff000000).withValues(alpha: 0.4),
                        ),
                        fillColor: Colors.white,
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(7),
                          borderSide: BorderSide(color: Colors.white, width: 1),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: TextField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(
                          Icons.shopping_bag_outlined,
                          size: 30,
                          color: Color(0xff1380A5),
                        ),
                        suffixIcon: Icon(
                          Icons.remove_red_eye_outlined,
                          size: 30,
                          color: Color(0xff1380A5),
                        ),
                        hintText: "كلمة المرور",
                        hintStyle: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff000000).withValues(alpha: 0.4),
                        ),
                        fillColor: Colors.white,
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(7),
                          borderSide: BorderSide(color: Colors.white, width: 1),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 18),
                  Align(
                    alignment: AlignmentGeometry.centerRight,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 40),
                      child: Text(
                        "هل نسيت كلمة المرور ؟",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 35),
                  Container(
                    width: 230,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Color(0xffEEEEEE),
                      borderRadius: BorderRadius.circular(7),
                      boxShadow: [
                        BoxShadow(
                          offset: Offset(0, 4),
                          blurRadius: 4,
                          color: Color(0xff000000).withValues(alpha: 25),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        "تسجيل الدخول",
                        style: TextStyle(
                          color: Color(0xff1380A5),
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  Align(
                    alignment: AlignmentGeometry.bottomCenter,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pushReplacementNamed(
                            context,
                            AppRoutes.signup,
                          ),
                          child: Text(
                            "إنشاء حساب",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        SizedBox(width: 5),
                        Text(
                          "ليس لديك حساب ؟",
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ],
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
