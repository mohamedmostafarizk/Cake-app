// ignore_for_file: file_names

import 'package:cakeapp/Features/Checkout/Presentation/manager/cubit/stripe_payment_cubit.dart';
import 'package:cakeapp/Features/Checkout/Presentation/views/widgets/CustomButtonSheetBody.dart';
import 'package:cakeapp/Features/Checkout/data/repos/checkout_imp_repo.dart';
import 'package:cakeapp/core/utils/styles.dart';
import 'package:cakeapp/core/widgets/CustomButton.dart';
import 'package:cakeapp/core/widgets/Customwidgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MycartView extends StatelessWidget {
  const MycartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
          child: Column(
            children: [
              customAppBar(title: 'My Cart', w1: 20, width: 97),
              SizedBox(height: 10),
              Expanded(child: Image.asset('asset/images/Group6.png')),
              SizedBox(height: 25),
              customRow('Order Subtotal', '\$42.97', Styles.style18),
              SizedBox(height: 3),
              customRow('Discount', '\$0', Styles.style18),
              SizedBox(height: 3),
              customRow('Shipping', '\$8', Styles.style18),
              Divider(thickness: 2, indent: 35, endIndent: 35, height: 32),
              customRow('Total', '\$50.97', Styles.style24),
              SizedBox(height: 16),
              Custombutton(
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (context) => BlocProvider(
                      create: (context) =>
                          StripePaymentCubit(checkoutRepo: CheckoutRepoImpl()),
                      child: CustomButtonSheetBody(),
                    ),
                  );
                },
                text: 'Complete Payment',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
