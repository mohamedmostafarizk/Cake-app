import 'package:flutter/material.dart';
import 'package:cakeapp/Features/Checkout/Presentation/views/widgets/card_info_after_payment.dart';
import 'package:cakeapp/Features/Checkout/Presentation/views/widgets/qrcode.dart';
import 'package:cakeapp/core/utils/styles.dart';
import 'package:cakeapp/core/widgets/Customwidgets.dart';

class PaymentDoneBody extends StatelessWidget {
  const PaymentDoneBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Color.fromARGB(255, 218, 218, 218),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 60),
        child: Column(
          children: [
            Text('Thank you!', style: Styles.style25),
            SizedBox(height: 2),
            Text('Your transaction was successful', style: Styles.style20),
            SizedBox(height: 42),
            customRow('Date', '01/24/2023', Styles.styleBold18),
            SizedBox(height: 20),
            customRow('Time', '10:15 AM', Styles.styleBold18),
            SizedBox(height: 20),
            customRow('To', 'Sam Louis', Styles.styleBold18),
            SizedBox(height: 30),
            Divider(color: Colors.grey),
            SizedBox(height: 24),
            customRow('Total', '\$50.97', Styles.style24),
            SizedBox(height: 30),
            CardInfoAfterPayment(),
            Spacer(),
            Qrcode(),
          ],
        ),
      ),
    );
  }
}
