// ignore_for_file: file_names

import 'package:flutter/material.dart';

class AdditemtoCart {
  final String imagePath;
  final String productName;
  final String price;
  int quantity;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  AdditemtoCart({
    required this.imagePath,
    required this.productName,
    required this.price,
    required this.quantity,
    required this.onAdd,
    required this.onRemove,
  });
}
