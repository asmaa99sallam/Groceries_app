import 'package:flutter/material.dart';

class FavoruritRow extends StatelessWidget {
  const FavoruritRow({
    super.key,
    required this.image,
    required this.text,
    required this.text2,
    required this.text3,
  });
  final String image;
  final String text;
  final String text2;
  final String text3;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Image.asset(image, height: 90),
        SizedBox(width: 20),
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              text,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            Text(text2, style: TextStyle(fontSize: 15, color: Colors.blueGrey)),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(text3, style: TextStyle(fontSize: 15)),
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.keyboard_arrow_right),
            ),
          ],
        ),
      ],
    );
  }
}
