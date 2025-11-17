import 'package:blur/blur.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class CustomBanner extends StatelessWidget {
  const CustomBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Blur(
          blur: 10,
          child: Image.asset(
            "assets/images/blur-background.png",
            height: 120,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          left: -60,
          top: -10,
          child: Image.asset(
            "assets/images/banner_item4.png",
            //  alignment: Alignment(-0.9, 0),
            height: 100,
          ),
        ),
        Positioned(
          left: 10,
          bottom: 10,
          child: Image.asset(
            "assets/images/banner_item.png",
            //  alignment: Alignment(-0.9, 0),
            height: 100,
          ),
        ),
        Positioned(
          right: -10,
          bottom: -20,
          child: Image.asset(
            "assets/images/banner_item3.png",
            //  alignment: Alignment(-0.9, 0),
            height: 70,
          ),
        ),
        Positioned(
          right: -10,
          top: -30,
          child: Image.asset(
            "assets/images/banner_item2.png",
            //  alignment: Alignment(-0.9, 0),
            height: 70,
          ),
        ),
        Positioned(
          left: 150,
          bottom: 25.5,
          child: Column(
            children: [
              Text(
                "Fresh Vegetables",
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              Text(
                "Get Up To 40% OFF",
                style: TextStyle(
                  color: Color.fromARGB(255, 56, 163, 95),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        Positioned(
          left: 150,
          bottom: 10,
          child: SmoothPageIndicator(
            controller: PageController(initialPage: 0), // ثابت
            count: 3, // عدد النقاط
            effect: const ExpandingDotsEffect(
              dotHeight: 8,
              dotWidth: 8,
              spacing: 8,
              expansionFactor: 3,
              dotColor: Color(0xFFBFBFBF),
              activeDotColor: Color(0xFF53B175),
            ),
          ),
        ),
      ],
    );
  }
}
