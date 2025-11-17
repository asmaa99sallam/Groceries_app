import 'package:flutter/material.dart';

class AccountBody extends StatelessWidget {
  const AccountBody({
    super.key,
    required this.icon,
    required this.onpressed,
    required this.text,
  });
  final IconData icon;
  final VoidCallback onpressed;
  final String text;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            IconButton(onPressed: () {}, icon: Icon(icon)),
            Text(
              text,
              style: TextStyle(fontSize: 25, fontStyle: FontStyle.italic),
            ),
          ],
        ),
        IconButton(onPressed: () {}, icon: Icon(Icons.keyboard_arrow_right)),
      ],
    );
  }
}
