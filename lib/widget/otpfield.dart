import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Otpfield extends StatefulWidget {
  const Otpfield({super.key});

  @override
  State<Otpfield> createState() => _OtpfieldState();
}

class _OtpfieldState extends State<Otpfield> {
  final _controllers = List.generate(4, (_) => TextEditingController());
  final _foucsNodes = List.generate(4, (_) => FocusNode());

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _foucsNodes) {
      f.dispose();
    }

    void onChangedDigit(String value, int index) {
      // لو المستخدم كتب رقم وانتقل تلقائيًا للخانة اللي بعدها
      if (value.isNotEmpty && index < 3) {
        _foucsNodes[index + 1].requestFocus();
      }

      // لو مسح (backspace) نرجع للخانة اللي قبلها
      if (value.isEmpty && index > 0) {
        _foucsNodes[index - 1].requestFocus();
      }
    }
  }

  Widget _buildBox(int index) {
    return SizedBox(
      width: 60,
      child: TextField(
        controller: _controllers[index],
        focusNode: _foucsNodes[index],

        autofocus: index == 0,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        keyboardType: TextInputType.number,
        maxLength: 1,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly, // أرقام بس
        ],
        decoration: InputDecoration(
          counterText: "", // يشيل "0/1" اللي تحت
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFBFBFBF), width: 1.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: Color(0xFF53B175), // نفس الأخضر بتاع الزر
              width: 2,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(4, (i) => _buildBox(i)),
    );
  }
}
