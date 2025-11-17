import 'package:flutter/material.dart';

class AccountName extends StatelessWidget {
  const AccountName({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              "Asmaa",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.edit, color: Colors.green),
            ),
          ],
        ),
        Text(
          "asmaa@gmail.com",
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w200,
            color: const Color.fromARGB(255, 79, 74, 74),
          ),
        ),
      ],
    );
  }
}
