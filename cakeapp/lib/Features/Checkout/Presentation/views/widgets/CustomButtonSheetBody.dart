// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:cakeapp/Features/Checkout/Presentation/views/widgets/Custom_button_blocConsumer.dart';
import 'package:cakeapp/Features/Checkout/Presentation/views/widgets/custom_payment_methods_cards.dart';

class CustomButtonSheetBody extends StatefulWidget {
  const CustomButtonSheetBody({super.key});

  @override
  State<CustomButtonSheetBody> createState() => _CustomButtonSheetBodyState();
}

class _CustomButtonSheetBodyState extends State<CustomButtonSheetBody> {
  int isActiveIndex = 0;

  void isPaypal({required int index}) {
    isActiveIndex = index;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Payment_Method_Listview(isPaypal: isPaypal),
          SizedBox(height: 30),
          CustomButtonBlocconsumer(isActiveIndex: isActiveIndex),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
