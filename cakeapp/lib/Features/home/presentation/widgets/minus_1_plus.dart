import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Minus1Plus extends StatelessWidget {
  final Color cColor;
  final Color iColor;
  final IconData iconData;

  const Minus1Plus({
    super.key,
    required this.cColor,
    required this.iColor,
    required this.iconData,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 30.w,
      height: 30.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32.r),
        color: cColor,
      ),
      child: IconButton(
        onPressed: () {},
        icon: Icon(iconData, color: iColor),
        padding: EdgeInsets.zero, // remove default padding
        constraints: const BoxConstraints(), // remove default min size
      ),
    );
  }
}
