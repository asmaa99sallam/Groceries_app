import 'package:flutter/material.dart';
import 'package:groceries/models/product_model.dart';
import 'package:groceries/widget/item_card.dart';

class ExclusiveOffer extends StatelessWidget {
  const ExclusiveOffer({super.key, required this.text1, required this.text2});
  final String text1;
  final String text2;
  @override
  Widget build(BuildContext context) {
    final List<ProductModel> products = [
      ProductModel(
        image: "assets/images/banana.png",
        name: "Organic Bananas",
        size: "1kg",
        price: 4.99,
      ),
      ProductModel(
        image: "assets/images/apple.png",
        name: "Fresh Apples",
        size: "1kg",
        price: 5.49,
      ),
      ProductModel(
        image: "assets/images/egg1.png",
        name: "Sweet Oranges",
        size: "2kg",
        price: 6.25,
      ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              text1,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            Text(
              text2,
              style: TextStyle(
                color: Color.fromARGB(255, 49, 140, 82),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        SizedBox(
          height: 250,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 4),
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) => ItemCard(product: products[index]),
            itemCount: products.length,
          ),
        ),
      ],
    );
  }
}
