// ignore_for_file: file_names

import 'package:cakeapp/Core/utils/AdditemtoCart.dart';
import 'package:cakeapp/Core/utils/app_router.dart';
import 'package:cakeapp/Core/utils/cart_manager.dart';
import 'package:cakeapp/Core/utils/styles2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CakeCard extends StatelessWidget {
  final String image;
  final String name;
  final String price;
  final String instuctions;

  const CakeCard({
    super.key,
    required this.image,
    required this.name,
    required this.price,
    required this.instuctions,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16.r),
      onTap: () {
        GoRouter.of(context).push(
          AppRouter.itemDetialsView,
          extra: {
            'imagePath': image,
            'productName': name,
            'price': price,
            'quantity': 1,
            "onAdd": () {},
            "onRemove": () {},
            "instuctions": instuctions,
          },
        );
      },
      child: Container(
        width: 180.w,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(4.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image section
              ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16.r),
                  topRight: Radius.circular(16.r),
                ),
                child: Image.network(
                  image,
                  height: 130.h,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: Styles.style22Bold.copyWith(fontSize: 20.sp),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          price,
                          style: Styles.style16Bold.copyWith(
                            color: const Color(0xffFF710D),
                            fontSize: 18.sp,
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            final item = AdditemtoCart(
                              imagePath: image,
                              productName: name,
                              price: price,
                              quantity: 1,
                              onAdd: () {},
                              onRemove: () {},
                            );
                            CartManager.addItem(item);

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Item added to cart!'),
                                duration: Duration(seconds: 1),
                              ),
                            );
                          },
                          child: Container(
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.deepOrange,
                            ),
                            padding: EdgeInsets.all(4.w),
                            child: Icon(
                              Icons.add,
                              color: Colors.white,
                              size: 18.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
