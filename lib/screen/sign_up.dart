import 'package:flutter/material.dart';
import 'package:groceries/screen/home_screen.dart';
import 'package:groceries/widget/elevatedbutton.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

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
              "Sign Up",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            Text(
              "Enter your credentials to continue",
              style: TextStyle(
                color: const Color.fromARGB(255, 136, 134, 134),
                fontSize: 20,
              ),
            ),
            SizedBox(height: 20),
            Text(
              "Username",
              style: TextStyle(
                color: const Color.fromARGB(255, 136, 134, 134),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextField(
              decoration: InputDecoration(
                hint: Text(
                  "asmaa sallam",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromARGB(255, 163, 164, 171),
                  ),
                ),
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
                hint: Text(
                  "asmaa@gmail.com",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromARGB(255, 163, 164, 171),
                  ),
                ),
                suffixIcon: const Icon(Icons.check, color: Colors.green),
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
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      textAlign: TextAlign.center,
                      "By continuing you agree to our ",
                      style: TextStyle(fontSize: 20),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => HomeScreen()),
                        );
                      },
                      child: Text(
                        textAlign: TextAlign.center,
                        "Terms of Service and Privacy Policy.",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(255, 75, 214, 93),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            CoustomButton(
              text: 'Sing Up ',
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
                Text(
                  "Already have an account?",
                  style: TextStyle(fontSize: 20),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomeScreen()),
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
