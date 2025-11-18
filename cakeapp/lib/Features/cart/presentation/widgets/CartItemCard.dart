// ignore_for_file: file_names, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cakeapp/Core/utils/styles2.dart';

class CartItemCard extends StatelessWidget {
  final String imagePath;
  final String productName;
  final double price;
  final int quantity;
  final VoidCallback onAdd;
  final VoidCallback onRemove;
  final bool isCart;

  const CartItemCard({
    super.key,
    required this.imagePath,
    required this.productName,
    required this.price,
    required this.quantity,
    required this.onAdd,
    required this.onRemove,
    required this.isCart,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 15.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: isCart
          ? Row(
              children: [
                /// 🖼️ Product Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: Image.network(
                    imagePath,
                    width: 80.w,
                    height: 80.w,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(width: 12.w),

                /// 🧁 Product Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        productName,
                        style: Styles.style20Medium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        "\$${price.toStringAsFixed(2)}",
                        style: Styles.style16Bold.copyWith(
                          color: Colors.orange,
                          fontSize: 18.sp,
                        ),
                      ),
                      SizedBox(height: 10.h),

                      /// ➕➖ Quantity Controls
                      Row(
                        children: [
                          Container(
                            width: 28.w,
                            height: 28.h,
                            decoration: BoxDecoration(
                              color: const Color(0xffE9E9E9),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: IconButton(
                              padding: EdgeInsets.zero,
                              iconSize: 18.sp,
                              onPressed: onRemove,
                              icon: const Icon(
                                Icons.remove,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 10.w),
                            child: Text(
                              '$quantity',
                              style: Styles.style16Bold.copyWith(
                                fontSize: 18.sp,
                              ),
                            ),
                          ),
                          Container(
                            width: 28.w,
                            height: 28.h,
                            decoration: BoxDecoration(
                              color: const Color(0xffFF710D),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: IconButton(
                              padding: EdgeInsets.zero,
                              iconSize: 18.sp,
                              onPressed: onAdd,
                              icon: const Icon(Icons.add, color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            )
          : Row(
              children: [
                /// 🖼️ Product Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: Image.network(
                    imagePath,
                    width: 80.w,
                    height: 80.w,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(width: 15.w),

                /// 🧁 Product Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        productName,
                        style: Styles.style20Medium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      //SizedBox(height: 6.h),
                      Text(
                        "\$${price.toStringAsFixed(2)}",
                        style: Styles.style16Bold.copyWith(
                          color: Colors.orange,
                          fontSize: 18.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.delete),
                  iconSize: 30,
                ),
              ],
            ),
    );
  }
}
