// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:cakeapp/Features/Checkout/Presentation/views/widgets/PaymentMethodItem.dart';

class Payment_Method_Listview extends StatefulWidget {
  final void Function({required int index}) isPaypal;

  const Payment_Method_Listview({super.key, required this.isPaypal});

  @override
  State<Payment_Method_Listview> createState() =>
      _Payment_Method_ListviewState();
}

class _Payment_Method_ListviewState extends State<Payment_Method_Listview> {
  int activeIndex = 0;

  final List<String> images = const [
    'asset/images/creditcard1.svg',
    'asset/images/paypal.svg',
    'asset/images/apple_pay.svg',
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 62,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: images.length,
        itemBuilder: (BuildContext context, int index) {
          return Padding(
            padding: const EdgeInsets.only(left: 20),
            child: InkWell(
              onTap: () {
                setState(() {
                  activeIndex = index;
                  widget.isPaypal(index: index);
                });
              },
              child: PaymentMethodItem(
                isActive: activeIndex == index,
                image: images[index],
              ),
            ),
          );
        },
      ),
    );
  }
}
