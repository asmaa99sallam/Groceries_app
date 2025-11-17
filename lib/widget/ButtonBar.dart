import 'package:flutter/material.dart';
import 'package:groceries/screen/acount_screen.dart';
import 'package:groceries/screen/cart.dart';
import 'package:groceries/screen/explore_screen.dart';
import 'package:groceries/screen/favourit_screen.dart';
import 'package:groceries/screen/home_screen.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});
  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int selectedIndex = 0;
  final List<Map<String, dynamic>> navItems = [
    {
      'icon': Icons.storefront_outlined,
      'label': 'Shop',
      'screen': HomeScreen(),
    },
    {'icon': Icons.search, 'label': 'Explore', 'screen': ExploreScreen()},
    {
      'icon': Icons.shopping_cart_outlined,
      'label': 'Cart',
      'screen': CartScreen(),
    },
    {
      'icon': Icons.favorite_border,
      'label': 'Favourite',
      'screen': FavouriteScreen(),
    },
    {
      'icon': Icons.person_outline,
      'label': 'Account',
      'screen': AccountScreen(),
    },
  ];
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: selectedIndex,
      onTap: (index) {
        setState(() {
          selectedIndex = index;
        });
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => navItems[index]['screen']),
        );
      },

      type: BottomNavigationBarType.fixed,
      selectedItemColor: Color(0xFF53B175),
      unselectedItemColor: Colors.black,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      items: navItems.map((item) {
        int index = navItems.indexOf(item);
        return BottomNavigationBarItem(
          icon: Icon(
            item['icon'],
            color: selectedIndex == index ? Color(0xFF53B175) : Colors.black,
          ),
          label: item['label'],
        );
      }).toList(),
    );
  }
}
