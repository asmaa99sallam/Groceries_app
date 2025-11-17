import 'package:flutter/material.dart';
import 'package:groceries/widget/divider.dart';

class Checksout extends StatelessWidget {
  const Checksout({
    super.key,
    required this.text,
    required this.color,
    required this.fontsize,
    required this.icon,
    required this.text2,
    required this.onpressed,
  });
  final String text;
  final String text2;
  final Color color;
  final VoidCallback onpressed;
  final double fontsize;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              text,
              style: TextStyle(
                color: color,
                fontSize: fontsize,
                fontWeight: FontWeight.bold,
              ),
            ),
            Row(
              children: [
                Text(
                  text2,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: fontsize,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: Icon(icon, color: Colors.black, size: 30),
                  onPressed: onpressed,
                ),
              ],
            ),
          ],
        ),
        DividerCustom(),
      ],
    );
  }
}
