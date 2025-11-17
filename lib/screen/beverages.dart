import 'package:flutter/material.dart';
import 'package:groceries/models/product_model.dart';
import 'package:groceries/widget/item_card.dart';

class Beverages extends StatelessWidget {
  const Beverages({super.key});

  @override
  Widget build(BuildContext context) {
    final List<ProductModel> products = [
      ProductModel(
        image: "assets/images/pepsi1.png",
        name: "Organic Bananas",
        size: "1kg , Price",
        price: 4.99,
      ),
      ProductModel(
        image: "assets/images/pepsi2.png",
        name: "Fresh Apples",
        size: "1kg , Price",
        price: 5.49,
      ),
      ProductModel(
        image: "assets/images/juice1.png",
        name: "Sweet Oranges",
        size: "2kg , Price",
        price: 6.25,
      ),
      ProductModel(
        image: "assets/images/juice2.png",
        name: "Sweet Oranges",
        size: "2kg , Price",
        price: 6.25,
      ),
      ProductModel(
        image: "assets/images/pepsi3.png",
        name: "Sweet Oranges",
        size: "2kg , Price",
        price: 6.25,
      ),
      ProductModel(
        image: "assets/images/pepsi4.png",
        name: "Sweet Oranges",
        size: "2kg ,Price",
        price: 6.25,
      ),
    ];
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Center(
            child: Text(
              "Beverages",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          actions: [
            IconButton(icon: const Icon(Icons.settings), onPressed: () {}),
          ],
        ),
        body: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.75,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            return ItemCard(product: products[index]);
          },
        ),
      ),
    );
  }
}
