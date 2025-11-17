import 'package:flutter/material.dart';
import 'package:groceries/widget/cart_wedgit.dart';
import 'package:groceries/widget/cart_widget2.dart';

class ItemCart extends StatelessWidget {
  const ItemCart({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Image.asset("assets/images/apple.png", height: 60),
        CartWedgit(text: 'Bell Pepper Red', textsmall: '1kg, Price'),
        CartWidget2(text: '\$4.55'),
      ],
    );
  }
}
