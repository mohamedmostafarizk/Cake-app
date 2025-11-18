// ignore_for_file: must_be_immutable, file_names, avoid_print

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cakeapp/Features/Checkout/Presentation/manager/cubit/stripe_payment_cubit.dart';
import 'package:cakeapp/Features/Checkout/Presentation/views/Thankyou_view.dart';
import 'package:cakeapp/Features/Checkout/data/models/payment_intent_input/payment_intent_input_model.dart';
import 'package:cakeapp/core/functions/exceutePaypalPayment.dart';
import 'package:cakeapp/core/functions/get_transctions.dart';
import 'package:cakeapp/core/widgets/CustomButton.dart';

class CustomButtonBlocconsumer extends StatelessWidget {
  final int isActiveIndex;
  const CustomButtonBlocconsumer({super.key, required this.isActiveIndex});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<StripePaymentCubit, StripePaymentState>(
      listener: (context, state) {
        if (state is StripePaymentFailure) {
          Navigator.pop(context);
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errorMessage)));
        }

        if (state is StripePaymentSuccess) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const ThankyouView()),
          );
        }
      },
      builder: (context, state) {
        return Custombutton(
          isLoading: state is StripePaymentLoading ? true : false,
          text: 'Pay Now',
          onPressed: () {
            if (isActiveIndex == 0) {
              PaymentIntentInputModel paymentIntentInputModel =
                  PaymentIntentInputModel(
                    amount: '100',
                    currency: 'USD',
                    cusomerId: 'cus_TGPWbBIRXREeY0',
                  );

              BlocProvider.of<StripePaymentCubit>(
                context,
              ).makePayment(paymentIntentInputModel: paymentIntentInputModel);
            } else if (isActiveIndex == 1) {
              var transctionsData = getTransctionsData();
              exceutePaypalPayment(context, transctionsData);
            } else {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Apple Pay is not supported yet')),
              );
            }
          },
        );
      },
    );
  }
}
