import 'package:flutter/material.dart';
import 'package:pixolinks/features/contact/contact_section.dart';
import 'package:pixolinks/features/home/widgets/feature_categories_section.dart';
import 'package:pixolinks/features/home/widgets/hero_slider.dart';
import 'package:pixolinks/features/products/products_section.dart';
// import 'package:pixolinks/features/home/widgets/reviews_section.dart';
import 'package:pixolinks/features/home/widgets/services_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              HeroSlider(),
              ServicesSection(),
              FeaturedCategoriesSection(),
              ProductsSection(),
              // ReviewsSection(),
              ContactSection(),
            ],
          ),
        ),
      ),
    );
  }
}
