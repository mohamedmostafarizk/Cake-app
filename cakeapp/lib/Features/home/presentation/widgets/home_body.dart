import 'package:cakeapp/Core/utils/styles2.dart';
import 'package:cakeapp/Features/home/presentation/widgets/category_grid_section.dart';
import 'package:cakeapp/Features/home/presentation/widgets/searchbarmethod.dart';
import 'package:cakeapp/generated/l10n.dart';
// import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 25.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 25.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Mohamed',
                      // '${S.of(context).Hi}, ${FirebaseAuth.instance.currentUser?.displayName?.split(' ').first ?? 'User'}',
                      style: Styles.style24BlackRegular,
                    ),
                    Text(
                      S.of(context).findandgetyourcakes,
                      style: Styles.style16Medium,
                    ),
                  ],
                ),
                Builder(
                  builder: (context) => GestureDetector(
                    onTap: () => Scaffold.of(context).openEndDrawer(),
                    child: Image.asset(
                      Localizations.localeOf(context).languageCode == 'ar'
                          ? 'asset/icons/menu_ar.png' // 🔹 Arabic version
                          : 'asset/icons/menu.png', // 🔹 English version
                      width: 40.w,
                      height: 40.h,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30.h),
            const Searchbarmethod(),
            SizedBox(height: 20.h),
            Text('Browse By Category', style: Styles.style18Regular),
            SizedBox(height: 12.h),
            const CategoryGridSection(), // 👈 new widget that handles navbar + grid
          ],
        ),
      ),
    );
  }
}
