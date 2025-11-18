import 'package:flutter/material.dart';
import 'package:cakeapp/core/utils/styles.dart';

class CardInfoAfterPayment extends StatelessWidget {
  const CardInfoAfterPayment({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 23, vertical: 16),
        child: Row(
          children: [
            Image.asset('asset/icons/mastercard_logo.png'),
            SizedBox(width: 23),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Credit Card', style: Styles.style18),
                Text('MasterCard **78', style: Styles.style18),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
