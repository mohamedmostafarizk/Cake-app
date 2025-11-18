// ignore_for_file: file_names, avoid_print, non_constant_identifier_names

import 'package:cakeapp/Features/Checkout/Presentation/views/widgets/Thankyou_body.dart';
import 'package:flutter/material.dart';

class ThankyouView extends StatelessWidget {
  const ThankyouView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(toolbarHeight: 30),
      body: Transform.translate(
        offset: const Offset(0, -10),
        child: ThankyouBody(),
      ),
    );
  }
}
