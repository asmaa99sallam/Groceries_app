import 'package:flutter/material.dart';
import 'package:groceries/screen/home_screen.dart';
import 'package:groceries/widget/elevatedbutton.dart';

class OrderAccept extends StatelessWidget {
  const OrderAccept({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        body: Column(
          // mainAxisAlignment: MainAxisAlignment.start,
          // crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: double.infinity,

              child: Image.asset(
                "assets/images/done.png",
                fit: BoxFit.cover,
                height: 500,
              ),
            ),
            Text(
              "Your Order has been accepted",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            Text(
              textAlign: TextAlign.center,
              "Your items has been placcd and is on it’s way to being processed",
              style: TextStyle(
                fontSize: 16,
                color: const Color.fromARGB(255, 115, 110, 110),
                fontWeight: FontWeight.normal,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: CoustomButton(
                text: "Track Order",
                backgroundColor: const Color.fromARGB(255, 74, 173, 77),
                textColor: Colors.white,
                onPressed: () {},
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: CoustomButton(
                text: "Back to home",
                backgroundColor: Colors.white,
                textColor: Colors.black,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HomeScreen()),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
