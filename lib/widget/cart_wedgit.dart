import 'package:flutter/material.dart';
import 'package:groceries/widget/quantity_stepper.dart';

class CartWedgit extends StatelessWidget {
  const CartWedgit({super.key, required this.text, required this.textsmall});
  final String text;
  final String textsmall;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(text, style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
        Text(
          textsmall,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.normal),
        ),
        SizedBox(height: 15),
        QuantityStepper(),
      ],
    );
  }
}
