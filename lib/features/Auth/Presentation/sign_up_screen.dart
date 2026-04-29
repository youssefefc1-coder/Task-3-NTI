import 'package:flutter/material.dart';
import 'package:nti_task_3/utils/AppAssets/app_images.dart';
import 'package:nti_task_3/utils/AppRoutes/app_routes.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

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
              height: 500,
              decoration: BoxDecoration(
                color: Color(0xff1380A5),
                borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(40),
                child: Column(
                  children: [
                    TextField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(
                          Icons.person_pin_outlined,
                          size: 30,
                          color: Color(0xff552883),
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
                    SizedBox(height: 15),
                    TextField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(
                          Icons.email_outlined,
                          size: 30,
                          color: Color(0xff552883),
                        ),

                        hintText: "البريد الإلكتروني",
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
                    SizedBox(height: 15),
                    TextField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(
                          Icons.phone_in_talk_outlined,
                          size: 30,
                          color: Color(0xff552883),
                        ),

                        hintText: "رقم الموبايل مع رمز الدولة بدون (+)",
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
                    SizedBox(height: 15),
                    TextField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(
                          Icons.shopping_bag_outlined,
                          size: 30,
                          color: Color(0xff552883),
                        ),
                        suffixIcon: Icon(
                          Icons.remove_red_eye_outlined,
                          size: 30,
                          color: Color(0xff552883),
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

                    SizedBox(height: 5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          "الشروط و الأحكام",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Color(0xfFFFFFFF),
                          ),
                        ),
                        SizedBox(width: 5),
                        Text(
                          "أوافق على",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Color(0xffFFBF9D),
                          ),
                        ),
                        Checkbox(
                          fillColor: WidgetStateProperty.all(Color(0xffFFFFFF)),
                          side: BorderSide(color: Colors.black, width: 0.5),
                          value: false,
                          onChanged: (val) {},
                        ),
                      ],
                    ),

                    SizedBox(height: 15),

                    GestureDetector(
                      onTap: () => Navigator.pushReplacementNamed(
                        context,
                        AppRoutes.verifyAuth,
                      ),
                      child: Container(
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
                            "إنشاء حساب",
                            style: TextStyle(
                              color: Color(0xff552883),
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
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
                              AppRoutes.login,
                            ),
                            child: Text(
                              "تسجيل دخول",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          SizedBox(width: 5),
                          Text(
                            "لديك حساب ؟  ",
                            style: TextStyle(
                              color: Color(0xffFFBF9D),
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
