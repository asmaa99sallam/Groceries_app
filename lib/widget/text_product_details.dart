import 'package:flutter/material.dart';

class TextProductDetails extends StatelessWidget {
  const TextProductDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      // color: Colors.white,
      child: ExpansionTile(
        // tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        // childrenPadding: const EdgeInsets.symmetric(
        //  horizontal: 16,
        //  vertical: 8,
        // ),
        title: const Text(
          'Product Detail',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        trailing: const Icon(
          Icons.keyboard_arrow_down_rounded,
          color: Colors.black,
        ),
        collapsedIconColor: Colors.black,
        iconColor: Colors.black,
        children: const [
          Text(
            'Apples are nutritious. Apples may be good for weight loss. '
            'Apples may be good for your heart, as part of a healthful and varied diet.',
            style: TextStyle(
              fontSize: 20,
              color: Color.fromARGB(137, 0, 0, 0),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
