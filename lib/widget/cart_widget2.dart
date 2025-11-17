import 'package:flutter/material.dart';

class CartWidget2 extends StatelessWidget {
  const CartWidget2({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Icon(Icons.close, color: Colors.grey),
        SizedBox(height: 60),
        Text(
          "/$text ",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}
