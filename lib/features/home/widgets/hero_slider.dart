import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class HeroSlider extends StatelessWidget {
  const HeroSlider({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> images = [
      "assets/images/slider1.png",
      "assets/images/slider2.jpeg",
      "assets/images/slider3.png"
    ];

    return CarouselSlider(items: images.map((image){
      return Container(
        width: double.infinity,
        margin: EdgeInsets.symmetric(horizontal: 0),
        decoration: BoxDecoration(
          borderRadius: BorderRadiusGeometry.circular(10),
          image: DecorationImage(
            image: AssetImage(image),
            fit: BoxFit.fill,
          )
        ),
      );
    }).toList(), options: CarouselOptions(
      height: 320,
      autoPlay: true,
      viewportFraction: 1,
      enlargeCenterPage: false
    )
    );
  }
}