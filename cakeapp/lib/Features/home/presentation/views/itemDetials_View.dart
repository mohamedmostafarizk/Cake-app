// ignore_for_file: file_names

import 'package:cakeapp/Core/utils/AdditemtoCart.dart';
import 'package:cakeapp/Core/utils/cart_manager.dart';
import 'package:cakeapp/Core/utils/styles2.dart';
import 'package:cakeapp/Core/widgets/CustomButton2.dart';
import 'package:cakeapp/Features/Checkout/Presentation/manager/cubit/stripe_payment_cubit.dart';
import 'package:cakeapp/Features/Checkout/Presentation/views/widgets/CustomButtonSheetBody.dart';
import 'package:cakeapp/Features/Checkout/data/repos/checkout_imp_repo.dart';
import 'package:cakeapp/Features/home/presentation/widgets/minus_1_plus.dart';
import 'package:cakeapp/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ItemdetialsView extends StatefulWidget {
  final String imagePath;
  final String productName;
  final String instuctions;
  final String price;
  final int quantity;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  const ItemdetialsView({
    super.key,
    required this.imagePath,
    required this.productName,
    required this.price,
    required this.quantity,
    required this.onAdd,
    required this.onRemove,
    required this.instuctions,
  });

  @override
  State<ItemdetialsView> createState() => _ItemdetialsViewState();
}

class _ItemdetialsViewState extends State<ItemdetialsView> {
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                isPressed = !isPressed; // toggle first
              });

              final additemtoCart = AdditemtoCart(
                imagePath: widget.imagePath,
                productName: widget.productName,
                price: widget.price,
                quantity: widget.quantity,
                onAdd: widget.onAdd,
                onRemove: widget.onRemove,
              );

              if (isPressed) {
                // ❤️ Add to favourites
                CartManager.addFavourtieItem(additemtoCart);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Item added to Favourite!'),
                    duration: Duration(seconds: 1),
                  ),
                );
              } else {
                // 🖤 Remove from favourites (optional)
                CartManager.removeFavourtieItem(additemtoCart);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Item removed from Favourite!'),
                    duration: Duration(seconds: 1),
                  ),
                );
              }
            },
            icon: Icon(
              isPressed ? Icons.favorite : Icons.favorite_border,
              color: isPressed ? Colors.red : Colors.black,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 25.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Center(
              //   child: ClipRRect(
              //     child: Image.network(
              //       widget.imagePath,
              //       width: 300.w,
              //       fit: BoxFit.cover,
              //     ),
              //   ),
              // ),
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16.r),
                  child: Image.network(
                    widget.imagePath,
                    height: 300.h,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(height: 25.h),
              Text(widget.productName, style: Styles.style26Bold),
              SizedBox(height: 20.h),
              Text(S.of(context).Description, style: Styles.style22Bold),
              SizedBox(height: 11.h),
              Text(
                widget.instuctions,
                style: Styles.style16Medium,
                overflow: TextOverflow.ellipsis,
                maxLines: 7,
              ),

              //SizedBox(height: 50.h),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: 180.h,
        padding: EdgeInsets.only(left: 20.w, right: 20.w),
        //color: Colors.white,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  '${S.of(context).Price} ${widget.price}',
                  style: Styles.style22Bold,
                ),
                Spacer(),
                Minus1Plus(
                  cColor: Color(0xffE9E9E9),
                  iColor: Colors.black,
                  iconData: Icons.remove,
                ),
                SizedBox(width: 6.w),
                Text(widget.quantity.toString(), style: Styles.style22Bold),
                SizedBox(width: 6.w),
                Minus1Plus(
                  cColor: Color(0xffFF710D),
                  iColor: Colors.white,
                  iconData: Icons.add,
                ),
              ],
            ),
            SizedBox(height: 50.h),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    onPressed: () {
                      showModalBottomSheet(
                        context: context,
                        builder: (context) => BlocProvider(
                          create: (context) => StripePaymentCubit(
                            checkoutRepo: CheckoutRepoImpl(),
                          ),
                          child: CustomButtonSheetBody(),
                        ),
                      );
                    },
                    text: 'Pruchase',
                    width: double.infinity,
                    height: 55,
                    color: const Color(0xffE9E9E9),
                    textStyle: Styles.style20Medium,
                  ),
                ),
                SizedBox(width: 15.w),
                Expanded(
                  child: CustomButton(
                    onPressed: () {
                      final additemtoCart = AdditemtoCart(
                        imagePath: widget.imagePath,
                        productName: widget.productName,
                        price: widget.price,
                        quantity: widget.quantity,
                        onAdd: widget.onAdd,
                        onRemove: widget.onRemove,
                      );

                      // ✅ Add to cart list without navigation
                      CartManager.addItem(additemtoCart);

                      // Optional feedback message
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Item added to cart!'),
                          duration: Duration(seconds: 1),
                        ),
                      );
                    },
                    text: 'Add to Cart',
                    width: double.infinity,
                    height: 55,
                    color: const Color(0xffFF710D),
                    textStyle: Styles.style20WhiteMedium,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
