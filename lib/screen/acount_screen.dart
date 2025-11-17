import 'package:flutter/material.dart';
import 'package:groceries/screen/sign_in.dart';
import 'package:groceries/widget/ButtonBar.dart';
import 'package:groceries/widget/account_body.dart';
import 'package:groceries/widget/account_image.dart';
//import 'package:groceries/widget/account_name.dart';
import 'package:groceries/widget/divider.dart';
import 'package:groceries/widget/elevatedbutton.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              AccountImage(),
              DividerCustom(),
              AccountBody(
                icon: Icons.shopping_bag_outlined,
                onpressed: () {},
                text: 'Orders',
              ),
              DividerCustom(),
              AccountBody(
                icon: Icons.credit_card_outlined,
                onpressed: () {},
                text: 'My Details',
              ),
              DividerCustom(),
              AccountBody(
                icon: Icons.location_on_outlined,
                onpressed: () {},
                text: 'Delivery Address',
              ),
              DividerCustom(),
              AccountBody(
                icon: Icons.payment_outlined,
                onpressed: () {},
                text: 'Payment Methods',
              ),
              DividerCustom(),
              AccountBody(
                icon: Icons.notifications_none_outlined,
                onpressed: () {},
                text: 'Promo Code',
              ),
              DividerCustom(),
              AccountBody(
                icon: Icons.help_outline,
                onpressed: () {},
                text: 'Notifications',
              ),
              DividerCustom(),
              AccountBody(
                icon: Icons.credit_card_outlined,
                onpressed: () {},
                text: 'Help',
              ),
              DividerCustom(),
              AccountBody(
                icon: Icons.info_outline,
                onpressed: () {},
                text: 'About',
              ),
              DividerCustom(),
              CoustomButton(
                text: "Log Out",
                backgroundColor: const Color.fromARGB(255, 205, 198, 198),
                textColor: Colors.green,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SignIn()),
                  );
                },
              ),
            ],
          ),
        ),
        bottomNavigationBar: const BottomNavBar(),
      ),
    );
  }
}
