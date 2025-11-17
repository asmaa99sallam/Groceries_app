import 'package:flutter/material.dart';
//import 'package:groceries/screen/orderaccept.dart';
import 'package:groceries/widget/ButtonBar.dart';
import 'package:groceries/widget/divider.dart';
import 'package:groceries/widget/elevatedbutton.dart';
import 'package:groceries/widget/item_cart.dart';
import 'package:groceries/widget/snackbar.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Cart",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              DividerCustom(),
              ItemCart(),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CoustomButton(
                  text: 'Go to Checkout',
                  backgroundColor: Colors.green,
                  textColor: Colors.white,
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: CoustomSnackbar(),
                        backgroundColor: Colors.white,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        margin: const EdgeInsets.all(16),
                        duration: const Duration(days: 1),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: const BottomNavBar(),
      ),
    );
  }
}
