// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:cakeapp/core/utils/styles.dart';

class Custombutton extends StatelessWidget {
  final void Function()? onPressed;
  final String text;
  final bool isLoading;

  const Custombutton({
    super.key,
    this.onPressed,
    required this.text,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        backgroundColor: Colors.green,
        minimumSize: const Size(350, 73),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
      child: isLoading
          ? const CircularProgressIndicator()
          : Text(text, style: Styles.style22),
    );
  }
}
