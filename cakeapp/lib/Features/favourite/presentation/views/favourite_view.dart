import 'package:cakeapp/Features/cart/presentation/widgets/cartView_body.dart';
import 'package:cakeapp/Features/favourite/presentation/widgets/favouriteView_body.dart';
import 'package:cakeapp/Features/home/presentation/widgets/home_body.dart';
import 'package:cakeapp/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FavouriteView extends StatefulWidget {
  const FavouriteView({super.key});

  @override
  State<FavouriteView> createState() => _FavouriteViewState();
}

class _FavouriteViewState extends State<FavouriteView> {
  int _selectedIndex = 2;

  // Pages for bottom nav bar
  final List<Widget> _pages = const [
    HomeBody(),
    CartviewBody(),
    FavouriteviewBody(),
    // AboutView(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF9F9F9),
      //endDrawer: const CustomEndDrawer(),

      // ✅ Change the body depending on the selected index
      body: SafeArea(child: _pages[_selectedIndex]),

      // ✅ Bottom Navigation Bar
      bottomNavigationBar: SizedBox(
        height: 100.h,
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: Colors.deepOrange,
          unselectedItemColor: Colors.grey,
          selectedFontSize: 14.sp,
          unselectedFontSize: 14.sp,
          showUnselectedLabels: true,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home, size: 30),
              label: S.of(context).Home,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart, size: 30),
              label: S.of(context).Cart,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite, size: 30),
              label: S.of(context).Favourite,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.info, size: 30),
              label: S.of(context).About,
            ),
          ],
        ),
      ),
    );
  }
}
