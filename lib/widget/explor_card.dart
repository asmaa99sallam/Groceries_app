import 'package:flutter/material.dart';
import 'package:groceries/models/explor_product_model.dart';

class ExplorCard extends StatelessWidget {
  final ExplorProductModel product;

  const ExplorCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      color: product.color,
      child: SizedBox(
        height: 190,
        width: 170,
        child: Column(
          children: [
            Image.asset(product.image, height: 90),
            SizedBox(height: 20),
            Text(
              product.name,
              softWrap: true,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
