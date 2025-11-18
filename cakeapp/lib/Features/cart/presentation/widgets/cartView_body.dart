// ignore_for_file: file_names
import 'package:cakeapp/Core/utils/cart_manager.dart';
import 'package:cakeapp/Features/cart/presentation/widgets/CartItemCard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CartviewBody extends StatefulWidget {
  const CartviewBody({super.key});

  @override
  State<CartviewBody> createState() => _CartviewBodyState();
}

class _CartviewBodyState extends State<CartviewBody> {
  @override
  Widget build(BuildContext context) {
    final cartItems = CartManager.cartItems;

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Cart"),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: EdgeInsets.all(20.w),
        child: cartItems.isEmpty
            ? const Center(
                child: Text(
                  "Your cart is empty 🛒",
                  style: TextStyle(fontSize: 18),
                ),
              )
            : ListView.builder(
                itemCount: cartItems.length,
                itemBuilder: (context, index) {
                  final item = cartItems[index];
                  return Padding(
                    padding: EdgeInsets.only(bottom: 12.h),
                    child: CartItemCard(
                      imagePath: item.imagePath,
                      productName: item.productName,
                      price: double.parse(item.price.replaceAll('\$', '')),
                      quantity: item.quantity,
                      onAdd: () {
                        setState(() {
                          item.quantity++;
                        });
                      },
                      onRemove: () {
                        setState(() {
                          if (item.quantity > 1) {
                            item.quantity--;
                          } else {
                            CartManager.removeItem(item);
                          }
                        });
                      },
                      isCart: true,
                    ),
                  );
                },
              ),
      ),
    );
  }
}
