// // ignore_for_file: file_names

// import 'package:cakeapp/Features/home/presentation/widgets/CakeCard.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// class CakeGridView extends StatelessWidget {
//   const CakeGridView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     // Example dummy data
//     final List<Map<String, dynamic>> cakes = [
//       {
//         'image': 'assets/images/cake_hoem.png',
//         'name': 'Chocolate Icing Cake',
//         'price': '\$12',
//       },
//       {
//         'image': 'assets/images/cake_hoem.png',
//         'name': 'Vanilla Cake',
//         'price': '\$10',
//       },
//       {
//         'image': 'assets/images/cake_hoem.png',
//         'name': 'Strawberry Cake',
//         'price': '\$14',
//       },
//       {
//         'image': 'assets/images/cake_hoem.png',
//         'name': 'Caramel Cake',
//         'price': '\$16',
//       },
//       {
//         'image': 'assets/images/cake_hoem.png',
//         'name': 'Chocolate Icing Cake',
//         'price': '\$12',
//       },
//       {
//         'image': 'assets/images/cake_hoem.png',
//         'name': 'Vanilla Cake',
//         'price': '\$10',
//       },
//       {
//         'image': 'assets/images/cake_hoem.png',
//         'name': 'Strawberry Cake',
//         'price': '\$14',
//       },
//       {
//         'image': 'assets/images/cake_hoem.png',
//         'name': 'Caramel Cake',
//         'price': '\$16',
//       },
//       {
//         'image': 'assets/images/cake_hoem.png',
//         'name': 'Caramel Cake',
//         'price': '\$16',
//       },
//     ];

//     return Padding(
//       padding: EdgeInsets.symmetric(vertical: 10.h),
//       child: ListView.builder(
//         itemCount: (cakes.length / 2).ceil(), // because each row has 2 cards
//         shrinkWrap: true,
//         physics: const BouncingScrollPhysics(),
//         itemBuilder: (context, rowIndex) {
//           final int firstIndex = rowIndex * 2;
//           final int? secondIndex = (firstIndex + 1 < cakes.length)
// //              ? firstIndex + 1
//               : null;

// ignore_for_file: file_names

//           return Padding(
//             padding: EdgeInsets.only(bottom: 16.h),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Expanded(
//                   child: CakeCard(
//                     image: cakes[firstIndex]['image'],
//                     name: cakes[firstIndex]['name'],
//                     price: cakes[firstIndex]['price'], instuctions: '',
//                   ),
//                 ),
//                 SizedBox(width: 20.w),
//                 if (secondIndex != null)
//                   Expanded(
//                     child: CakeCard(
//                       image: cakes[secondIndex]['image'],
//                       name: cakes[secondIndex]['name'],
//                       price: cakes[secondIndex]['price'], instuctions: '',
//                     ),
//                   )
//                 else
//                   const Spacer(), // if odd number of items
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
