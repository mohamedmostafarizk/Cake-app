// ignore_for_file: file_names

import 'package:cakeapp/Core/utils/app_router.dart';
import 'package:cakeapp/Features/home/presentation/widgets/DrawerItem.dart';
import 'package:cakeapp/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CustomEndDrawer extends StatelessWidget {
  const CustomEndDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: Localizations.localeOf(context).languageCode == 'ar'
            ? BorderRadius.only(
                topRight: Radius.circular(30),
                bottomRight: Radius.circular(30),
              )
            : BorderRadius.only(
                topLeft: Radius.circular(30),
                bottomLeft: Radius.circular(30),
              ),
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 👤 Drawer Header
              Row(
                children: [
                  CircleAvatar(
                    radius: 28.r,
                    backgroundColor: Colors.deepOrange.shade100,
                    child: const Icon(
                      Icons.person,
                      size: 30,
                      color: Colors.deepOrange,
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Text(
                    S.of(context).welcome,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 30.h),

              // 🏠 Home
              DrawerItem(
                icon: Icons.home,
                text: S.of(context).Home,
                onTap: () {
                  GoRouter.of(context).push(AppRouter.homeView);
                },
              ),

              // 🛒 Cart
              DrawerItem(
                icon: Icons.shopping_cart,
                text: S.of(context).Cart,
                onTap: () {
                  GoRouter.of(context).push(AppRouter.cartView);
                },
              ),

              // ❤️ Favourite
              DrawerItem(
                icon: Icons.favorite,
                text: S.of(context).Favourite,
                onTap: () {
                  GoRouter.of(context).push(AppRouter.favouriteView);
                },
              ),

              // ℹ️ About
              DrawerItem(
                icon: Icons.info,
                text: S.of(context).About,
                onTap: () {
                  Navigator.pushNamed(context, '/aboutView');
                },
              ),

              const Spacer(),

              // 🚪 Sign Out
              const Divider(),
              DrawerItem(
                icon: Icons.logout,
                text: "Sign Out",
                onTap: () {
                  // handle logout logic here
                  Navigator.pop(context);
                },
                color: Colors.redAccent,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
