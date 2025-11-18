import 'package:cakeapp/Core/utils/app_router.dart';
import 'package:cakeapp/Features/cart/presentation/widgets/cartView_body.dart';
import 'package:cakeapp/Features/favourite/presentation/widgets/favouriteView_body.dart';
import 'package:cakeapp/Features/home/presentation/widgets/home_body.dart';
import 'package:cakeapp/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CartView extends StatefulWidget {
  const CartView({super.key});

  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> {
  int _selectedIndex = 1;

  /// Determine selected index based on current route path
  // void _syncIndexWithRoute(BuildContext context) {
  //   final location = GoRouter.of(context).location;
  //   if (location.startsWith(AppRouter.homeView)) {
  //     _selectedIndex = 0;
  //   } else if (location.startsWith(AppRouter.cartView)) {
  //     _selectedIndex = 1;
  //   } else if (location.startsWith(AppRouter.favouriteView)) {
  //     _selectedIndex = 2;
  //   } else if (location.startsWith(AppRouter.aboutView)) {
  //     _selectedIndex = 3;
  //   }
  // }

  void _onItemTapped(int index, BuildContext context) {
    setState(() {
      _selectedIndex = index;
    });

    switch (index) {
      case 0:
        GoRouter.of(context).push(AppRouter.homeView);
        break;
      case 1:
        GoRouter.of(context).push(AppRouter.cartView);
        break;
      case 2:
        GoRouter.of(context).push(AppRouter.favouriteView);
        break;
      // case 3:
      //   GoRouter.of(context).go(AppRouter.aboutView);
      //   break;
    }
  }

  @override
  Widget build(BuildContext context) {
    //_syncIndexWithRoute(context); // Keep index synced when route changes

    return Scaffold(
      backgroundColor: const Color(0xffF9F9F9),

      /// Body is controlled by the route (GoRouter builder)
      body: SafeArea(
        child: IndexedStack(
          index: _selectedIndex,
          children: const [HomeBody(), CartviewBody(), FavouriteviewBody()],
        ),
      ),

      /// Bottom Navigation Bar
      bottomNavigationBar: SizedBox(
        height: 100.h,
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) => _onItemTapped(index, context),
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: Colors.deepOrange,
          unselectedItemColor: Colors.grey,
          selectedFontSize: 14.sp,
          unselectedFontSize: 14.sp,
          showUnselectedLabels: true,
          items: [
            BottomNavigationBarItem(
              icon: const Icon(Icons.home, size: 30),
              label: S.of(context).Home,
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.shopping_cart, size: 30),
              label: S.of(context).Cart,
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.favorite, size: 30),
              label: S.of(context).Favourite,
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.info, size: 30),
              label: S.of(context).About,
            ),
          ],
        ),
      ),
    );
  }
}
