// ignore_for_file: avoid_print, file_names

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_paypal_payment/flutter_paypal_payment.dart';
import 'package:cakeapp/Features/Checkout/Presentation/views/Mycart_view.dart';
import 'package:cakeapp/Features/Checkout/Presentation/views/Thankyou_view.dart';
import 'package:cakeapp/Features/Checkout/data/models/amount_model/amount_model.dart';
import 'package:cakeapp/Features/Checkout/data/models/item_list_model/item_list_model.dart';
import 'package:cakeapp/core/Api_keys.dart';

void exceutePaypalPayment(
  BuildContext context,
  ({AmountModel amount, ItemListModel itemList}) transctionsData,
) {
  Navigator.of(context).push(
    MaterialPageRoute(
      builder: (BuildContext context) => PaypalCheckoutView(
        sandboxMode: true,
        clientId: ApiKeys.clientID,
        secretKey: ApiKeys.paypalSecretKey,
        transactions: [
          {
            "amount": transctionsData.amount.toJson(),
            "description": "The payment transaction description.",
            "item_list": transctionsData.itemList.toJson(),
          },
        ],
        note: "Contact us for any questions on your order.",
        onSuccess: (Map params) async {
          log("onSuccess: $params");
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) {
                return const ThankyouView();
              },
            ),
            (route) {
              if (route.settings.name == '/') {
                return true;
              } else {
                return false;
              }
            },
          );
        },
        onError: (error) {
          SnackBar snackBar = SnackBar(content: Text(error.toString()));
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) {
                return const MycartView();
              },
            ),
            (route) {
              return false;
            },
          );
        },
        onCancel: () {
          print('cancelled:');
          Navigator.pop(context);
        },
      ),
    ),
  );
}
