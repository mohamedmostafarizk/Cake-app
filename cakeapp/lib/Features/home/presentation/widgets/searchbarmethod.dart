import 'package:cakeapp/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Searchbarmethod extends StatelessWidget {
  const Searchbarmethod({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(32.r),
          borderSide: BorderSide(width: 0, style: BorderStyle.none),
        ),
        prefixIcon: Icon(Icons.search, color: Color(0xffAAAAAA)),
        hintStyle: TextStyle(color: Color(0xffAAAAAA)),
        hintText: S.of(context).Search,
        filled: true,
        fillColor: const Color.fromARGB(255, 243, 243, 243),
      ),
    );
  }
}
