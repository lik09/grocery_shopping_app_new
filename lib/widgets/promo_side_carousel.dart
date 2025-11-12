import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class PromoSideCarousel extends StatelessWidget {
  PromoSideCarousel({super.key});

  final List<String> promoImages = [
    "images/side_promote/promote1.png",
    "images/side_promote/promote2.png",
  ];

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: CarouselOptions(
        height: 170,
        autoPlay: true,
        enlargeCenterPage: true,
        viewportFraction: 1, // full width
      ),
      items: promoImages.map((imagePath) {
        return Builder(
          builder: (BuildContext context) {
            return Container(
              width: double.infinity,
              decoration: BoxDecoration(
                  color: Colors.red, borderRadius: BorderRadius.circular(10)),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  imagePath,
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.fill,
                ),
              ),
            );
          },
        );
      }).toList(),
    );
  }
}
