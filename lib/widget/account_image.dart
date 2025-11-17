import 'package:flutter/material.dart';
import 'package:groceries/widget/account_name.dart';

class AccountImage extends StatelessWidget {
  const AccountImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
      child: Row(
        children: [
          CircleAvatar(
            maxRadius: 40,
            child: Image.asset("assets/images/profile.png"),
          ),
          SizedBox(width: 10),
          AccountName(),
        ],
      ),
    );
  }
}
