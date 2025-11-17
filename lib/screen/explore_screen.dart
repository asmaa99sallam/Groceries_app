import 'package:flutter/material.dart';
import 'package:groceries/models/explor_product_model.dart';
import 'package:groceries/screen/filterscreen.dart';
import 'package:groceries/widget/ButtonBar.dart';
import 'package:groceries/widget/custom_search.dart';
import 'package:groceries/widget/explor_card.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<ExplorProductModel> products = [
      ExplorProductModel(
        image: 'assets/images/frash_fruits.png',
        name: 'Frash Fruits\n & Vegetable',
        color: Color.fromARGB(255, 181, 246, 204),
      ),
      ExplorProductModel(
        image: 'assets/images/oil.png',
        name: 'Cooking Oil',
        color: Color(0xFFFCB8F7),
      ),
      ExplorProductModel(
        image: 'assets/images/proten.png',
        name: 'Meat & Fish',
        color: Color.fromARGB(255, 201, 201, 222),
      ),
      ExplorProductModel(
        image: 'assets/images/brid.png',
        name: 'Bakery & Snacks',
        color: Color.fromARGB(255, 187, 235, 246),
      ),
      ExplorProductModel(
        image: 'assets/images/mailk.png',
        name: 'Dairy & Eggs',
        color: Color.fromARGB(255, 204, 234, 172),
      ),
      ExplorProductModel(
        image: 'assets/images/G_juice.png',
        name: 'Beverages',
        color: Color.fromARGB(255, 230, 243, 197),
      ),
      ExplorProductModel(
        image: 'assets/images/brid.png',
        name: 'Bakery & Snacks',
        color: Color.fromARGB(255, 187, 235, 246),
      ),
      ExplorProductModel(
        image: 'assets/images/G_juice.png',
        name: 'Beverages',
        color: Color.fromARGB(255, 230, 243, 197),
      ),
    ];
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "Find Products",
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Expanded(child: CustomSearch()),
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Filterscreen()),
                      );
                    },
                    icon: Icon(Icons.tune),
                  ),
                ],
              ),
              SizedBox(height: 10),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.all(16),
                itemCount: products.length,
                itemBuilder: (_, i) => ExplorCard(product: products[i]),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 170 / 190,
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
