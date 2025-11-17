import 'package:flutter/material.dart';
import 'package:groceries/widget/ButtonBar.dart';
import 'package:groceries/widget/banner.dart';
import 'package:groceries/widget/custom_search.dart';
import 'package:groceries/widget/exclusive_offer.dart';
import 'package:groceries/widget/groceries.dart';
import 'package:groceries/widget/location.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Image.asset("assets/images/carrot.png", height: 50),
                SizedBox(height: 20),
                Location(),
                SizedBox(height: 20),
                CustomSearch(),
                SizedBox(height: 20),
                CustomBanner(),
                SizedBox(height: 20),
                ExclusiveOffer(text1: 'Exclusive Offer', text2: 'See all'),
                SizedBox(height: 20),
                ExclusiveOffer(text1: 'Best Selling', text2: 'See all'),
                Groceries(text1: 'Groceries', text2: 'See all'),
              ],
            ),
          ),
        ),
        bottomNavigationBar: const BottomNavBar(),
      ),
    );
  }
}
