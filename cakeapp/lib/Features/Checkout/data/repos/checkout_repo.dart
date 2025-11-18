import 'package:cakeapp/Features/Checkout/data/models/payment_intent_input/payment_intent_input_model.dart';
import 'package:cakeapp/core/errors/failures.dart';
import 'package:dartz/dartz.dart';

abstract class CheckoutRepo {
  Future<Either<Failure, void>> makePayment({
    required PaymentIntentInputModel paymentIntentInputModel,
  });
}
