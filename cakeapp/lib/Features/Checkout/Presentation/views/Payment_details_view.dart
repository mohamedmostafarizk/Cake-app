// // ignore_for_file: file_names, non_constant_identifier_names

// import 'package:flutter/material.dart';
// import 'package:payapp/Features/Checkout/Presentation/views/widgets/CustomCreditCard.dart';
// import 'package:payapp/Features/Checkout/Presentation/views/widgets/Custom_button_blocConsumer.dart';
// import 'package:payapp/Features/Checkout/Presentation/views/widgets/custom_payment_methods_cards.dart';
// import 'package:payapp/core/widgets/Customwidgets.dart';

// class PaymentDetailsView extends StatefulWidget {
//   const PaymentDetailsView({super.key});

//   @override
//   State<PaymentDetailsView> createState() => _PaymentDetailsViewState();
// }

// class _PaymentDetailsViewState extends State<PaymentDetailsView> {
//   final GlobalKey<FormState> formKey = GlobalKey<FormState>();
//   AutovalidateMode autovalidateMode = AutovalidateMode.disabled;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(vertical: 20),
//           child: CustomScrollView(
//             slivers: [
//               SliverToBoxAdapter(
//                 child: InkWell(
//                   onTap: () => Navigator.pop(context),
//                   child: customAppBar(
//                     title: 'Payment Details',
//                     w1: 20,
//                     width: 48,
//                   ),
//                 ),
//               ),
//               SliverToBoxAdapter(child: SizedBox(height: 32)),
//               SliverToBoxAdapter(child: Payment_Method_Listview()),
//               SliverToBoxAdapter(child: SizedBox(height: 34)),
//               SliverToBoxAdapter(
//                 child: CustomCreditCard(
//                   formKey: formKey,
//                   autovalidateMode: autovalidateMode,
//                 ),
//               ),
//               SliverFillRemaining(
//                 hasScrollBody: false,
//                 child: Padding(
//                   padding: const EdgeInsets.only(bottom: 12),
//                   child: Align(
//                     alignment: Alignment.bottomCenter,
//                     child: CustomButtonBlocconsumer(
//                       formKey: formKey,
//                       autovalidateMode: autovalidateMode,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
