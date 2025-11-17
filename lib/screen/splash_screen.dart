//import 'dart:nativewrappers/_internal/vm/lib/async_patch.dart' hide Timer;
import 'dart:async';
import 'package:flutter/material.dart';
//import 'package:groceries/screen/loginscreen.dart';
import 'package:groceries/screen/onbording.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Onbording()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: Image.asset(
            'assets/images/splashscreen.png',
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
