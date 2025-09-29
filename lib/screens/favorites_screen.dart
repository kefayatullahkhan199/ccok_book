import 'package:cookbook/screens/recipe_detail_screen.dart';
import 'package:flutter/material.dart';
import '../models/recipe.dart';
import '../utils/sample_data.dart';
import '../services/preferences_service.dart';
import '../widgets/recipe_card.dart';

class FavoritesScreen extends StatefulWidget {
  final bool isDarkTheme;

  const FavoritesScreen({super.key, required this.isDarkTheme});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  late Future<List<Recipe>> _favoriteRecipesFuture;

  @override
  void initState() {
    super.initState();
    _favoriteRecipesFuture = _loadFavorites();
  }

  Future<List<Recipe>> _loadFavorites() async {
    final favoriteIds = await PreferencesService().getFavorites();
    return sampleRecipes.where((recipe) => favoriteIds.contains(recipe.id)).toList();
  }

  Future<void> _toggleFavorite(Recipe recipe) async {
    final favoriteIds = await PreferencesService().getFavorites();
    if (favoriteIds.contains(recipe.id)) {
      favoriteIds.remove(recipe.id);
    } else {
      favoriteIds.add(recipe.id);
    }
    await PreferencesService().setFavorites(favoriteIds);

    // Refresh the list
    setState(() {
      _favoriteRecipesFuture = _loadFavorites();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: widget.isDarkTheme ? Colors.grey[900] : Colors.white,
        title: Text(
          'Favorites',
          style: TextStyle(
            color: widget.isDarkTheme ? Colors.white : Colors.black,
          ),
        ),
        iconTheme: IconThemeData(
          color: widget.isDarkTheme ? Colors.white : Colors.black,
        ),
        elevation: 0,
      ),
      backgroundColor: widget.isDarkTheme ? Colors.grey[900] : Colors.grey[100],
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            setState(() {
              _favoriteRecipesFuture = _loadFavorites();
            });
          },
          child: FutureBuilder<List<Recipe>>(
            future: _favoriteRecipesFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(
                  child: CircularProgressIndicator(
                    color: widget.isDarkTheme ? Colors.white : Colors.black,
                  ),
                );
              }

              if (snapshot.hasError) {
                return Center(
                  child: Text(
                    'Error loading favorites',
                    style: TextStyle(
                      color: widget.isDarkTheme ? Colors.white : Colors.black,
                    ),
                  ),
                );
              }

              final favoriteRecipes = snapshot.data ?? [];

              return favoriteRecipes.isEmpty
                  ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.favorite_border,
                      size: 64,
                      color: widget.isDarkTheme ? Colors.grey[400] : Colors.grey[600],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No favorite recipes yet',
                      style: TextStyle(
                        fontSize: 18,
                        color: widget.isDarkTheme ? Colors.white : Colors.black,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Add some recipes to your favorites!',
                      style: TextStyle(
                        color: widget.isDarkTheme ? Colors.grey[400] : Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              )
                  : GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.8,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: favoriteRecipes.length,
                itemBuilder: (context, index) {
                  final recipe = favoriteRecipes[index];
                  return RecipeCard(
                    recipe: recipe,
                    isDarkTheme: widget.isDarkTheme,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => RecipeDetailScreen(
                            recipe: recipe,
                            isDarkTheme: widget.isDarkTheme,
                          ),
                        ),
                      );
                    },
                    onFavoriteToggle: () => _toggleFavorite(recipe),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}