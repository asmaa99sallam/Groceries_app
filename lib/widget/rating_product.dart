import 'package:flutter/material.dart';

class RatingProduct extends StatelessWidget {
  const RatingProduct({
    super.key,
    required this.filled,
    required this.total,
    required this.size,
    required this.filledColor,
    required this.emptyColor,
  });

  final int filled;
  final int total;
  final double size;
  final Color filledColor;
  final Color emptyColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Review",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        Row(
          children: [
            Row(
              children: List.generate(total, (index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 2),
                  child: Icon(
                    index < filled ? Icons.star : Icons.star_border,
                    color: index < filled ? filledColor : emptyColor,
                    size: size,
                  ),
                );
              }),
            ),
            const SizedBox(width: 6),
            const Icon(
              Icons.keyboard_arrow_right,
              color: Colors.black,
              size: 30,
            ),
          ],
        ),
      ],
    );
  }
}
