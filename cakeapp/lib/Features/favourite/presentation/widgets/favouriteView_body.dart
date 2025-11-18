// ignore_for_file: file_names

import 'package:cakeapp/Core/utils/cart_manager.dart';
import 'package:cakeapp/Features/cart/presentation/widgets/CartItemCard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FavouriteviewBody extends StatefulWidget {
  const FavouriteviewBody({super.key});

  @override
  State<FavouriteviewBody> createState() => _FavouriteviewBodyState();
}

class _FavouriteviewBodyState extends State<FavouriteviewBody> {
  @override
  Widget build(BuildContext context) {
    final favouriteItems = CartManager.favouriteItems;

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Favourites"),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: EdgeInsets.all(20.w),
        child: favouriteItems.isEmpty
            ? const Center(
                child: Text(
                  "Your don't have favourite items 🛒",
                  style: TextStyle(fontSize: 18),
                ),
              )
            : ListView.builder(
                itemCount: favouriteItems.length,
                itemBuilder: (context, index) {
                  final item = favouriteItems[index];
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
                            CartManager.removeFavourtieItem(item);
                          }
                        });
                      },
                      isCart: false,
                    ),
                  );
                },
              ),
      ),
    );
  }
}
