import 'package:flutter/material.dart';
import 'package:cakeapp/core/utils/styles.dart';

class Qrcode extends StatelessWidget {
  const Qrcode({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset('asset/icons/encr_logo.png'),
        Spacer(),
        Container(
          width: 113,
          height: 58,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.green, width: 2),
            color: Colors.transparent, // 👈 inside transparent
          ),
          alignment: Alignment.center, // 👈 center the text
          child: Text(
            'PAID',
            style: Styles.style24.copyWith(
              color: Colors.green, // text color same as border
            ),
          ),
        ),
      ],
    );
  }
}
