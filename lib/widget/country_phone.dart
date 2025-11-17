import 'package:flutter/material.dart';

class CountryPhoneField extends StatefulWidget {
  const CountryPhoneField({super.key, required this.nextScreen});
  final Widget nextScreen;
  @override
  State<CountryPhoneField> createState() => _CountryPhoneFieldState();
}

class _CountryPhoneFieldState extends State<CountryPhoneField> {
  String _selectedFlag = '🇪🇬';
  String _selectedCode = '+20';
  final TextEditingController _phoneController = TextEditingController();

  // خريطة بسيطة فيها بعض الدول كمثال
  final List<Map<String, String>> _countries = [
    {'flag': '🇪🇬', 'name': 'Egypt', 'code': '+20'},
    {'flag': '🇸🇦', 'name': 'Saudi Arabia', 'code': '+966'},
    {'flag': '🇦🇪', 'name': 'UAE', 'code': '+971'},
    {'flag': '🇧🇩', 'name': 'Bangladesh', 'code': '+880'},
    {'flag': '🇺🇸', 'name': 'USA', 'code': '+1'},
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // قائمة اختيار الدولة
        DropdownButtonHideUnderline(
          child: DropdownButton<Map<String, String>>(
            value: _countries.firstWhere(
              (c) => c['code'] == _selectedCode,
              orElse: () => _countries.first,
            ),
            icon: const Icon(Icons.arrow_drop_down),
            items: _countries.map((country) {
              return DropdownMenuItem(
                value: country,
                child: Row(
                  children: [
                    Text(country['flag'] ?? ''),
                    const SizedBox(width: 5),
                    Text(country['code'] ?? ''),
                  ],
                ),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                _selectedFlag = value?['flag'] ?? '';
                _selectedCode = value?['code'] ?? '';
              });
            },
          ),
        ),

        const SizedBox(width: 8),

        // مربع النص لرقم الهاتف
        Expanded(
          child: TextField(
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(border: InputBorder.none),
            onChanged: (value) {
              if (value.length == 10) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => widget.nextScreen),
                ).then((_) {
                  _phoneController.clear();
                });
              }
            },
          ),
        ),
      ],
    );
  }
}
