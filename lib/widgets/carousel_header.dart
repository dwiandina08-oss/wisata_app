import 'package:flutter/material.dart';
import 'package:carousel_slider_plus/carousel_slider_plus.dart' as cs;

class CarouselHeader extends StatelessWidget {
  final List<String> images;

  const CarouselHeader({super.key, required this.images});

  @override
  Widget build(BuildContext context) {
    return cs.CarouselSlider(
      options: cs.CarouselOptions(
        height: 180,
        autoPlay: true,
        enlargeCenterPage: true,
        viewportFraction: 0.9,
        aspectRatio: 16 / 9,
      ),
      items: images.map((url) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.network(
            url,
            fit: BoxFit.cover,
            width: double.infinity,
          ),
        );
      }).toList(),
    );
  }
}
