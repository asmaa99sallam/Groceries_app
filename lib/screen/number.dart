import 'package:flutter/material.dart';
import 'package:groceries/screen/verification.dart';
import 'package:groceries/widget/country_phone.dart';
import 'package:groceries/widget/floating_action_button.dart';

class NumberScrreen extends StatelessWidget {
  const NumberScrreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        floatingActionButton: CoustomFloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Verification()),
            );
          },
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BackButton(),
              SizedBox(height: 50),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Enter your mobile number",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600),
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Mobile Number",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF7C7C7C),
                ),
              ),
              CountryPhoneField(nextScreen: Verification()),

              // CoustomFloatingActionButton(),
            ],
          ),
        ),
      ),
    );
  }
}
