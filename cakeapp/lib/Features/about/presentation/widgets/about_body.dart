import 'package:cakeapp/Core/utils/app_router.dart';
import 'package:cakeapp/Core/utils/styles2.dart';
import 'package:cakeapp/Features/auth/presentation/manager/cubit/auth_cubit.dart';
import 'package:cakeapp/core/widgets/CustomButton2.dart';
// import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class AboutBody extends StatefulWidget {
  const AboutBody({super.key});

  @override
  State<AboutBody> createState() => _AboutBodyState();
}

class _AboutBodyState extends State<AboutBody> {
  bool _isExpanded = false; // controls read more/less

  @override
  Widget build(BuildContext context) {
    const fullText =
        'Cake App is an all-in-one mobile application designed to bring sweetness to your fingertips by offering a wide selection of cakes, donuts, cookies, and other delightful desserts from top local bakeries. With a clean and user-friendly interface, the app allows users to easily browse through different categories, view high-quality images, and explore detailed descriptions of each item before placing an order. Whether you’re celebrating a birthday, anniversary, or simply craving something sweet, Cake App provides a smooth and enjoyable experience — from discovery to delivery. The app includes features like personalized recommendations based on user preferences, a secure checkout process, and the ability to mark your favorite desserts for quick access later. By combining modern design, seamless performance, and the love of sweets, Cake App makes it easier than ever to find and enjoy your perfect dessert anytime, anywhere.';

    final shortText = '${fullText.substring(0, 200)}...'; // short preview

    return Scaffold(
      appBar: AppBar(
        title: const Text('About Me'),
        automaticallyImplyLeading: false,
        centerTitle: true,
        elevation: 1,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Profile avatar
            CircleAvatar(
              radius: 60.r,
              backgroundColor: Colors.deepOrange.shade100,
              child: const Icon(
                Icons.person,
                size: 70,
                color: Colors.deepOrange,
              ),
            ),
            SizedBox(height: 16.h),

            // Name
            Text(
              'Mohamed Mostafa',
              // FirebaseAuth.instance.currentUser?.displayName ?? 'User',
              style: TextStyle(
                fontSize: 22.sp,
                fontWeight: FontWeight.bold,
                color: Colors.pinkAccent,
              ),
            ),
            SizedBox(height: 20.h),

            // Contact Information
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // FirebaseAuth.instance.currentUser != null
                    //     ? _infoRow(
                    //         Icons.email,
                    //         'Email',
                    //         '${FirebaseAuth.instance.currentUser!.displayName?.toLowerCase().replaceAll(' ', '')}@cakeapp.com',
                    //       )
                    //     : _infoRow(Icons.email, 'Email', 'Invalid'),
                    // SizedBox(height: 10.h),
                    // _infoRow(
                    //   Icons.phone,
                    //   'Phone',
                    //   FirebaseAuth.instance.currentUser?.email != null
                    //       ? FirebaseAuth.instance.currentUser!.email!
                    //             .split('@')
                    //             .first
                    //       : 'Invalid phone',
                    // ),
                    SizedBox(height: 10.h),
                    _infoRow(Icons.location_on, 'Location', 'Cairo, Egypt'),
                  ],
                ),
              ),
            ),

            SizedBox(height: 24.h),

            // Bio / About section
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'About App',
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.pinkAccent,
                ),
              ),
            ),
            SizedBox(height: 10.h),

            // About text with read more/less
            Text(
              _isExpanded ? fullText : shortText,
              textAlign: TextAlign.start,
              style: TextStyle(fontSize: 15.sp, height: 1.5),
            ),

            SizedBox(height: 5.h),

            GestureDetector(
              onTap: () {
                setState(() {
                  _isExpanded = !_isExpanded;
                });
              },
              child: Text(
                _isExpanded ? 'Read less' : 'Read more',
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.pinkAccent,
                ),
              ),
            ),
            SizedBox(height: 30.h),
            CustomButton(
              onPressed: () {
                // BlocProvider.of<AuthCubit>(context).signOut();
                // //print('signed out ya habiby');
                // GoRouter.of(context).go(AppRouter.loginView);
              },
              text: 'Sign Out',
              width: double.infinity,
              height: 50,
              color: const Color(0xff778CEB),
              textStyle: Styles.style20WhiteMedium,
            ),
            SizedBox(height: 30.h),
            Text(
              '© 2025 Mohamed Mostafa',
              style: TextStyle(fontSize: 13.sp, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  // Reusable info row widget
  Widget _infoRow(IconData icon, String title, String value) {
    return Row(
      children: [
        Icon(icon, color: Colors.deepOrange),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                value,
                style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
