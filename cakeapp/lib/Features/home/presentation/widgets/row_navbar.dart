import 'package:cakeapp/Features/home/presentation/widgets/custom_container_in_navbar.dart';
import 'package:cakeapp/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RowNavbar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onCategorySelected;

  const RowNavbar({
    super.key,
    required this.selectedIndex,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: [
          _buildItem(0, Icons.cake, S.of(context).Cake),
          SizedBox(width: 18.w),
          _buildItem(1, Icons.donut_small_outlined, S.of(context).Donuts),
          SizedBox(width: 18.w),
          _buildItem(2, Icons.cookie, S.of(context).Cookies),
        ],
      ),
    );
  }

  Widget _buildItem(int index, IconData icon, String label) {
    return GestureDetector(
      onTap: () => onCategorySelected(index),
      child: CustomContainerInNavbar(
        icons: icon,
        text: label,
        isClick: selectedIndex == index,
      ),
    );
  }
}
