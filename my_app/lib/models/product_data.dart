import 'package:flutter/material.dart';

class ProductData {
  final String name;
  final String serial;
  final double price;
  final String category;

  ProductData({
    required this.name,
    required this.serial,
    required this.price,
    required this.category,
  });

  Map<String, dynamic> toMap() {
    return {
      'Product Name': name,
      'Serial Number': serial,
      'Price': price,
      'Category': category,
    };
  }

  factory ProductData.fromControllers({
    required TextEditingController nameController,
    required TextEditingController serialController,
    required TextEditingController priceController,
    required String category,
  }) {
    return ProductData(
      name: nameController.text,
      serial: serialController.text,
      price: double.tryParse(priceController.text) ?? 0.0,
      category: category,
    );
  }
}
