import 'package:flutter/material.dart';

class CoustomFloatingActionButton extends StatelessWidget {
  const CoustomFloatingActionButton({super.key, required this.onPressed});
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(50)),
        child: FloatingActionButton(
          shape: CircleBorder(),
          backgroundColor: Color(0xFF53B175),
          onPressed: onPressed,
          child: Icon(Icons.arrow_forward_ios, color: Colors.white),
        ),
      ),
    );
  }
}
