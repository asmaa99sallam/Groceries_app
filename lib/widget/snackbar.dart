import 'package:flutter/material.dart';
import 'package:groceries/screen/orderaccept.dart';
import 'package:groceries/widget/checksout.dart';
import 'package:groceries/widget/elevatedbutton.dart';

class CoustomSnackbar extends StatelessWidget {
  const CoustomSnackbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Checksout(
          text: "Checkout",
          color: Colors.black,
          fontsize: 30,
          icon: Icons.close,
          text2: '',
          onpressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
        Checksout(
          text: "Delivery",
          color: Colors.grey,
          fontsize: 20,
          icon: Icons.keyboard_arrow_right,
          text2: 'Selecct Method',
          onpressed: () {},
        ),
        Checksout(
          text: "Pament",
          color: Colors.grey,
          fontsize: 20,
          icon: Icons.keyboard_arrow_right,
          text2: '',
          onpressed: () {},
        ),
        Checksout(
          text: "Promo Code",
          color: Colors.grey,
          fontsize: 20,
          icon: Icons.keyboard_arrow_right,
          text2: 'Pick discont',
          onpressed: () {},
        ),
        Checksout(
          text: 'Total Cost',
          color: Colors.grey,
          fontsize: 20,
          icon: Icons.keyboard_arrow_right,
          text2: '${13.79}',
          onpressed: () {},
        ),
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            text: 'By placing an order you agree to our ',
            style: const TextStyle(color: Colors.black54, fontSize: 14),
            children: [
              TextSpan(
                text: 'Terms And Conditions',
                style: const TextStyle(
                  color: Colors.black87,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        CoustomButton(
          text: 'Please Order',
          backgroundColor: Colors.green,
          textColor: Colors.white,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => OrderAccept()),
            );
          },
        ),
      ],
    );
  }
}
