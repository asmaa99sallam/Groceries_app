import 'package:flutter/material.dart';

class DividerCustom extends StatelessWidget {
  const DividerCustom({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Divider(
        color: const Color.fromARGB(255, 144, 138, 138), // اللون
        thickness: 1, // سُمك الخط
        height: 0, // المسافة الرأسية حول الخط
      ),
    );
  }
}
