import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class RatingStars extends StatelessWidget {
  final double rating;
  final double size; // Added size parameter with default value

  const RatingStars({
    super.key,
    required this.rating,
    this.size = 16.0, // Default size
  });

  @override
  Widget build(BuildContext context) {
    return RatingBarIndicator(
      rating: rating,
      itemBuilder: (context, index) => const Icon(Icons.star, color: Colors.amber),
      itemCount: 5,
      itemSize: size, // Use the size parameter
      direction: Axis.horizontal,
    );
  }
}