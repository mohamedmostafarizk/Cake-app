// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:cakeapp/core/utils/styles.dart';

Widget customAppBar({String title = '', double w1 = 0, double width = 0}) =>
    Row(
      children: [
        SizedBox(width: w1),
        SvgPicture.asset('asset/icons/Arrow 1.svg'),
        SizedBox(width: width),
        Text(title, style: Styles.style25, textAlign: TextAlign.center),
      ],
    );

AppBar appBar({String title = '', double w1 = 0, double width = 0}) => AppBar(
  title: Row(
    children: [
      SizedBox(width: w1),
      SvgPicture.asset('asset/icons/Arrow 1.svg'),
      SizedBox(width: width),
      Text(title, style: Styles.style25, textAlign: TextAlign.center),
    ],
  ),
);

Widget customRow(String name, String number, TextStyle textStyle) => Row(
  children: [
    Text(name, style: textStyle),
    Spacer(),
    Text(number, style: textStyle),
  ],
);

Positioned customDashBoard(BuildContext context) {
  return Positioned(
    bottom: MediaQuery.of(context).size.height * .2 + 20,
    right: 20 + 5,
    left: 20 + 5,
    child: Row(
      children: List.generate(
        35,
        (index) => Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: 2),
            child: Container(height: 2, color: Colors.grey),
          ),
        ),
      ),
    ),
  );
}
