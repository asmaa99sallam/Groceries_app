import 'package:flutter/material.dart';

class CheckRowItem extends StatelessWidget {
  const CheckRowItem({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.activeColor = const Color(0xFF4CAF50),
  });

  final String label;
  final bool value;
  final ValueChanged<bool?> onChanged;
  final Color activeColor;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(
          value: value,
          onChanged: onChanged,
          activeColor: activeColor,
          checkColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(6),
          ),
          side: BorderSide(color: Color(0xFFFBDBD), width: 1.4),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: value ? activeColor : Colors.black87,
          ),
        ),
      ],
    );
  }
}
