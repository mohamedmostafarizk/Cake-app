import 'package:cakeapp/Features/Checkout/data/models/payment_intent_input/payment_intent_input_model.dart';
import 'package:cakeapp/Features/Checkout/data/repos/checkout_repo.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'stripe_payment_state.dart';

class StripePaymentCubit extends Cubit<StripePaymentState> {
  final CheckoutRepo checkoutRepo;

  StripePaymentCubit({required this.checkoutRepo})
    : super(StripePaymentInitial());

  Future makePayment({
    required PaymentIntentInputModel paymentIntentInputModel,
  }) async {
    emit(StripePaymentLoading());

    var data = await checkoutRepo.makePayment(
      paymentIntentInputModel: paymentIntentInputModel,
    );

    data.fold(
      (failure) {
        emit(StripePaymentFailure(failure.errMessage));
      },
      (success) {
        emit(StripePaymentSuccess());
      },
    );
  }
}
