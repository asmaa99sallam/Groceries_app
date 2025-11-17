import 'package:flutter/material.dart';
import 'package:groceries/screen/number.dart';
import 'package:groceries/widget/country_phone.dart';
import 'package:groceries/widget/elevatedbutton.dart';

class SignIn extends StatelessWidget {
  const SignIn({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset('assets/images/login2.jpg'),
              Text(
                textAlign: TextAlign.start,
                "Get your groceries\n with nectar",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600),
              ),
              CountryPhoneField(nextScreen: NumberScrreen()),
              SizedBox(height: 35),
              Center(
                child: Text(
                  "Or connect with social media",
                  style: TextStyle(fontSize: 16, color: Colors.blueGrey[800]),
                ),
              ),
              SizedBox(height: 20),
              CoustomButton(
                text: 'Continue with Google',
                icon: Icons.g_translate,
                backgroundColor: Color(0xFF5383EC),
                textColor: Color(0xFFFCFCFC),
                onPressed: () {},
              ),
              SizedBox(height: 20),
              CoustomButton(
                text: "Continue with Facebook",
                icon: Icons.facebook,
                backgroundColor: Color(0xFF4A66AC),
                textColor: Color(0xFFFCFCFC),
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
