// ignore_for_file: deprecated_member_use, non_constant_identifier_names
import 'package:cakeapp/Core/utils/app_router.dart';
import 'package:cakeapp/Core/utils/styles2.dart';
import 'package:cakeapp/Core/widgets/CustomButton2.dart';
import 'package:cakeapp/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            'asset/images/cake_onboard_image.png',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          // Gradient overlay for better text contrast (optional)
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 300.h,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    const Color.fromARGB(255, 89, 61, 61),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 65,
            left: 0,
            right: 0,
            child: Center(
              child: CustomButton(
                onPressed: () {
                  GoRouter.of(context).go(AppRouter.homeView);
                  //GoRouter.of(context).go(AppRouter.loginView);
                },
                text: 'Get Started',
                width: 250,
                height: 65,
                color: Colors.deepOrange,
                textStyle: Styles.style24WhiteRegular,
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            child: Column(
              children: [
                SizedBox(height: 50.h),
                Text(S.of(context).welcome, style: Styles.style50Bold),
                Text(S.of(context).BuyCakes, style: Styles.style24Bold),
                SizedBox(height: 20.h),
                Text(
                  S.of(context).wemade,
                  textAlign: TextAlign.center, // Center the lines
                  style: Styles.style16Medium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
