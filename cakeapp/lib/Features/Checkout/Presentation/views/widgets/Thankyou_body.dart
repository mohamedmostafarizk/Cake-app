// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:cakeapp/Features/Checkout/Presentation/views/widgets/payment_done_body.dart';
import 'package:cakeapp/core/widgets/Customwidgets.dart';

class ThankyouBody extends StatelessWidget {
  const ThankyouBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 55),
      child: SafeArea(
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            PaymentDoneBody(),
            customDashBoard(context),
            Positioned(
              right: -20,
              bottom: MediaQuery.of(context).size.height * .2,
              child: CircleAvatar(backgroundColor: Colors.white),
            ),
            Positioned(
              left: -20,
              bottom: MediaQuery.of(context).size.height * .2,
              child: CircleAvatar(backgroundColor: Colors.white),
            ),
            Positioned(
              top: -40,
              right: 0,
              left: 0,
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Color.fromARGB(255, 218, 218, 218),
                child: CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.green,
                  child: Icon(Icons.check, size: 50, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
