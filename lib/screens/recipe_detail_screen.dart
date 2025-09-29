import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/recipe.dart';
import '../utils/constants.dart';
import '../services/preferences_service.dart';

class RecipeDetailScreen extends StatefulWidget {
  final Recipe recipe;
  final bool isDarkTheme;

  const RecipeDetailScreen({
    super.key,
    required this.recipe,
    required this.isDarkTheme
  });

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  late bool isFavorite;

  @override
  void initState() {
    super.initState();
    isFavorite = widget.recipe.isFavorite;
  }

  Future<void> _toggleFavorite() async {
    setState(() {
      isFavorite = !isFavorite;
      widget.recipe.isFavorite = isFavorite;
    });
    final prefs = PreferencesService();
    final favoriteIds = await prefs.getFavorites();
    if (isFavorite) {
      favoriteIds.add(widget.recipe.id);
    } else {
      favoriteIds.remove(widget.recipe.id);
    }
    await prefs.setFavorites(favoriteIds);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.isDarkTheme ? Colors.grey[900] : Colors.grey[100],
      appBar: AppBar(
        title: Text(
          widget.recipe.title,
          style: TextStyle(
            color: widget.isDarkTheme ? Colors.white : Colors.black,
          ),
        ),
        backgroundColor: widget.isDarkTheme ? Colors.grey[900] : Colors.white,
        iconTheme: IconThemeData(
          color: widget.isDarkTheme ? Colors.white : Colors.black,
        ),
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : (widget.isDarkTheme ? Colors.white : Colors.black),
            ),
            onPressed: _toggleFavorite,
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Recipe Image
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: CachedNetworkImage(
                  imageUrl: widget.recipe.imageUrl,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  placeholder: (context, url) =>
                  const Center(child: CircularProgressIndicator()),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                ),
              ),
              const SizedBox(height: 16),
              // Rating and Time
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 20),
                      const SizedBox(width: 4),
                      Text(
                        widget.recipe.rating.toString(),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: widget.isDarkTheme ? Colors.white : Colors.black,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    '${widget.recipe.timeInMinutes} min',
                    style: TextStyle(
                      fontSize: 16,
                      color: widget.isDarkTheme ? Colors.white : Colors.black,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // Difficulty
              Text(
                'Difficulty: ${widget.recipe.difficulty}',
                style: TextStyle(
                  fontSize: 16,
                  fontStyle: FontStyle.italic,
                  color: widget.isDarkTheme ? Colors.white : Colors.black,
                ),
              ),
              const SizedBox(height: 16),
              // Ingredients Section
              Text(
                'Ingredients',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: widget.isDarkTheme ? Colors.white : Colors.black,
                ),
              ),
              const SizedBox(height: 8),
              ...widget.recipe.ingredients.map((ingredient) =>
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Text(
                      '- $ingredient',
                      style: TextStyle(
                        color: widget.isDarkTheme ? Colors.white : Colors.black,
                      ),
                    ),
                  )),
              const SizedBox(height: 16),
              // Steps Section
              Text(
                'Steps',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: widget.isDarkTheme ? Colors.white : Colors.black,
                ),
              ),
              const SizedBox(height: 8),
              ...List.generate(widget.recipe.steps.length, (index) =>
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Text(
                      '${index + 1}. ${widget.recipe.steps[index]}',
                      style: TextStyle(
                        color: widget.isDarkTheme ? Colors.white : Colors.black,
                      ),
                    ),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}