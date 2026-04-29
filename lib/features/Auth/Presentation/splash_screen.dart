import 'package:flutter/material.dart';
import 'package:nti_task_3/utils/AppAssets/app_images.dart';
import 'package:nti_task_3/utils/AppRoutes/app_routes.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            top: 70,
            child: SizedBox(
              width: 430,
              child: Image.asset(
                AppImages.childrenBackground,
                fit: BoxFit.fill,
              ),
            ),
          ),
          Positioned(top: 60, left: 60, child: Image.asset(AppImages.logo)),
          Positioned(
            top: 210,
            left: 100,
            child: Text(
              "دعمٌ وتمكينٌ لمستقبلٍ \nأفضل لفئاتنا الخاصة",
              style: TextStyle(
                fontSize: 29,
                fontWeight: FontWeight.w300,
                color: Color(0xffE33C64),
              ),
            ),
          ),
          Positioned(
            bottom: -30,
            child: SizedBox(
              width: 580,

              child: Image.asset(AppImages.childOne, fit: BoxFit.fill),
            ),
          ),
          Positioned(
            bottom: 40,
            left: 40,
            child: GestureDetector(
              onTap: () => Navigator.pushReplacementNamed(
                context,
                AppRoutes.loginAndReg,
              ),
              child: Container(
                width: 330,
                height: 56,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Color(0xffE33C64),
                ),
                child: Center(
                  child: Text(
                    "دعنا نبدء",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 25,
                    ),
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
