import 'package:flutter/material.dart' hide Badge; // Hide Flutter's Badge to avoid conflict
import 'package:cached_network_image/cached_network_image.dart';
import '../models/recipe.dart';
import '../utils/constants.dart';
import 'rating_stars.dart';
import 'badge.dart';

class RecipeCard extends StatelessWidget {
  final Recipe recipe;
  final VoidCallback onTap;
  final VoidCallback onFavoriteToggle;
  final bool isFeatured; // For larger in carousel
  final bool showCategory; // Optional: show category chip (for favorites screen)

  const RecipeCard({
    super.key,
    required this.recipe,
    required this.onTap,
    required this.onFavoriteToggle,
    this.isFeatured = false,
    this.showCategory = false, required bool isDarkTheme,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  child: CachedNetworkImage(
                    imageUrl: recipe.imageUrl,
                    height: isFeatured ? 150 : 100,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
                    errorWidget: (context, url, error) => const Icon(Icons.error),
                  ),
                ),
                Positioned(
                  right: 8,
                  top: 8,
                  child: IconButton(
                    icon: Icon(
                      recipe.isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: Colors.pink,
                    ),
                    onPressed: onFavoriteToggle,
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(recipe.title, style: kSubTitleStyle),
                  if (showCategory) ...[
                    const SizedBox(height: 4),
                    Chip(
                      label: Text(recipe.category, style: const TextStyle(fontSize: 12)),
                      backgroundColor: kPrimaryColor.withOpacity(0.2),
                      labelPadding: const EdgeInsets.symmetric(horizontal: 4),
                    ),
                  ],
                  Row(
                    children: [
                      RatingStars(
                        rating: recipe.rating,
                        size: isFeatured ? 20.0 : 16.0, // Larger stars for featured
                      ),
                      const SizedBox(width: 8),
                      Badge(text: '${recipe.timeInMinutes}m'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}