import 'package:flutter/material.dart';
import 'package:groceries/widget/ButtonBar.dart';
//import 'package:groceries/models/product_model.dart';
import 'package:groceries/widget/favorurit_row.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Center(
                child: Text(
                  'Favorurite',
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            Divider(),
            FavoruritRow(
              image: "assets/images/pepsi1.png",
              text: 'Sprite',
              text2: '325ml , Price',
              text3: '1.50',
            ),
          ],
        ),
        bottomNavigationBar: BottomNavBar(),
      ),
    );
  }
}
