import 'package:flutter/material.dart';
import 'package:groceries/models/explor_product_model.dart';

class ItemGercerise extends StatelessWidget {
  final ExplorProductModel product;
  const ItemGercerise({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: product.color,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SizedBox(
          height: 120,
          width: 170,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Image.asset(
                  product.image,
                  height: 50, // جرّبي تزوديها لـ 70 أو 80 حسب الحجم المطلوب
                  width: 50, // نفس الشيء
                  fit: BoxFit.cover,
                ),
                SizedBox(width: 20),
                Text(
                  product.name,
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
