import 'package:flutter/material.dart';
import 'package:groceries/screen/loginscreen.dart';
import 'package:groceries/widget/elevatedbutton.dart';

class SelectLocation extends StatelessWidget {
  const SelectLocation({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Your Locations'),
        centerTitle: true,
        actions: [],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 70, bottom: 30),
                child: Image.asset("assets/images/map.png", height: 200),
              ),
            ),
            Text(
              textAlign: TextAlign.center,
              "Select Your Locations",
              style: TextStyle(fontSize: 25),
            ),
            Text(
              textAlign: TextAlign.center,
              "Swithch on your location to stay in tune with\n what’s happening in your area",
              style: TextStyle(
                fontSize: 18,
                color: const Color.fromARGB(255, 112, 107, 107),
              ),
            ),
            SizedBox(height: 36),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                textAlign: TextAlign.start,
                "Your Zone",
                style: TextStyle(fontSize: 20, color: Colors.blueGrey),
              ),
            ),
            DropdownButtonFormField(
              value: 'Banasree',
              items: ['Banasree', 'Gulshan', 'Banani']
                  .map(
                    (toElement) => DropdownMenuItem(
                      value: toElement,
                      child: Text(toElement),
                    ),
                  )
                  .toList(),
              onChanged: (_) {},
              decoration: InputDecoration(
                isDense: true,
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromARGB(255, 187, 189, 193),
                  ),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromARGB(255, 163, 164, 171),
                  ),
                ),
              ),
            ),
            SizedBox(height: 28),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                textAlign: TextAlign.start,
                "Your Area",
                style: TextStyle(fontSize: 20, color: Colors.blueGrey),
              ),
            ),
            DropdownButtonFormField(
              value: 'Types of your area',
              items: ['Types of your area', 'Gulshan', 'Banani']
                  .map(
                    (toElement) => DropdownMenuItem(
                      value: toElement,
                      child: Text(toElement),
                    ),
                  )
                  .toList(),
              onChanged: (_) {},
              decoration: InputDecoration(
                isDense: true,
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromARGB(255, 187, 189, 193),
                  ),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromARGB(255, 163, 164, 171),
                  ),
                ),
              ),
            ),
            SizedBox(height: 28),
            CoustomButton(
              text: "Submit",
              backgroundColor: Colors.green,
              textColor: Colors.white,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
