import 'package:cakeapp/Core/utils/styles2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomContainerInNavbar extends StatelessWidget {
  final IconData icons;
  final String text;
  final bool isClick;

  const CustomContainerInNavbar({
    super.key,
    required this.icons,
    required this.text,
    required this.isClick,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40.h,
      decoration: BoxDecoration(
        color: isClick ? Colors.deepOrange : Color.fromARGB(255, 243, 243, 243),
        borderRadius: BorderRadius.circular(16.r),
      ),
      alignment: Alignment.center,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Row(
          children: [
            Icon(icons),
            SizedBox(width: 5.w),
            Text(text, style: Styles.style18Regular),
          ],
        ),
      ),
    );
  }
}
