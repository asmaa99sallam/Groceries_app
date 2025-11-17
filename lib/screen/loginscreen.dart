import 'package:flutter/material.dart';
import 'package:groceries/screen/home_screen.dart';
import 'package:groceries/screen/sign_up.dart';
import 'package:groceries/widget/elevatedbutton.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 100),
                child: Image.asset("assets/images/carrot.png", height: 80),
              ),
            ),
            SizedBox(height: 40),
            Text(
              "Loging",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            Text(
              "Enter your email and password",
              style: TextStyle(
                color: const Color.fromARGB(255, 136, 134, 134),
                fontSize: 20,
              ),
            ),
            SizedBox(height: 20),
            Text(
              "Email",
              style: TextStyle(
                color: const Color.fromARGB(255, 136, 134, 134),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextField(
              decoration: InputDecoration(
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromARGB(255, 163, 164, 171),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Text(
              "Password",
              style: TextStyle(
                color: const Color.fromARGB(255, 136, 134, 134),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextField(
              obscureText: true,

              decoration: InputDecoration(
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromARGB(255, 163, 164, 171),
                  ),
                ),
                suffixIcon: const Icon(Icons.visibility_off),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {},
                  child: Text(
                    textAlign: TextAlign.end,
                    "forget password?",
                    style: TextStyle(
                      fontSize: 18,
                      color: const Color.fromARGB(255, 118, 112, 112),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            CoustomButton(
              text: 'Log in ',
              backgroundColor: Colors.green,
              textColor: Colors.white,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HomeScreen()),
                );
              },
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Don`t have an account?", style: TextStyle(fontSize: 20)),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SignUp()),
                    );
                  },
                  child: Text(
                    textAlign: TextAlign.end,
                    "SingUp",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 75, 214, 93),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
