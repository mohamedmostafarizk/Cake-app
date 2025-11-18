// ignore_for_file: file_names

import 'package:cakeapp/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
  final void Function()? onPressed;
  final String text;
  final double width, height;
  final Color color;
  final TextStyle textStyle;

  const CustomButton({
    super.key,
    required this.onPressed,
    required this.text,
    required this.width,
    required this.height,
    required this.color,
    required this.textStyle,
  });

  String _localizedText(BuildContext context, String key) {
    switch (key) {
      case 'Get Started':
        return S.of(context).startbutton;
      case 'Add to Cart':
        return S.of(context).AddtoCart;
      case 'Pruchase':
        return S.of(context).Pruchase;
      default:
        return key;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width.w,
      height: height.h,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30.r),
          ),
          padding: EdgeInsets.zero, // prevent it from growing too large
        ),
        onPressed: onPressed,
        child: Text(_localizedText(context, text), style: textStyle),
      ),
    );
  }
}
