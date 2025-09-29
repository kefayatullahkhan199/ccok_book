import 'package:flutter/material.dart';
import '../models/recipe.dart';
import '../utils/sample_data.dart';
import '../services/preferences_service.dart';
import '../widgets/section_header.dart';
import '../widgets/chip_filter.dart';
import '../widgets/recipe_card.dart';
import 'favorites_screen.dart';
import 'settings_screen.dart';
import 'recipe_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isDarkTheme = true;
  List<Recipe> recipes = sampleRecipes;
  List<int> favoriteIds = [];
  String searchQuery = '';
  String selectedCategory = 'All';
  final List<String> categories = [
    'All',
    'Breakfast',
    'Lunch',
    'Dinner',
    'Dessert',
    'Snack'
  ];

  @override
  void initState() {
    super.initState();
    _loadFavorites();
    _loadThemePreference();
  }

  Future<void> _loadThemePreference() async {
    final isDark = await PreferencesService().getIsDarkTheme();
    setState(() {
      _isDarkTheme = isDark ?? true;
    });
  }

  Future<void> _loadFavorites() async {
    final ids = await PreferencesService().getFavorites();
    setState(() {
      favoriteIds = ids;
      for (var recipe in recipes) {
        recipe.isFavorite = favoriteIds.contains(recipe.id);
      }
    });
  }

  Future<void> _toggleFavorite(Recipe recipe) async {
    setState(() {
      recipe.isFavorite = !recipe.isFavorite;
      if (recipe.isFavorite) {
        favoriteIds.add(recipe.id);
      } else {
        favoriteIds.remove(recipe.id);
      }
    });
    await PreferencesService().setFavorites(favoriteIds);
  }

  Future<void> _toggleTheme(bool isDark) async {
    setState(() {
      _isDarkTheme = isDark;
    });
    await PreferencesService().setIsDarkTheme(isDark);
  }

  List<Recipe> _getFilteredRecipes() {
    return recipes.where((recipe) {
      final matchesSearch =
      recipe.title.toLowerCase().contains(searchQuery.toLowerCase());
      final matchesCategory =
          selectedCategory == 'All' || recipe.category == selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();
  }

  List<Recipe> _getFeaturedRecipes() {
    return _getFilteredRecipes().where((r) => r.rating >= 4.5).toList();
  }

  Future<void> _refresh() async {
    await _loadFavorites();
    await _loadThemePreference();
  }

  @override
  Widget build(BuildContext context) {
    final filteredRecipes = _getFilteredRecipes();
    final featuredRecipes = _getFeaturedRecipes();

    return Scaffold(
      backgroundColor: _isDarkTheme ? Colors.grey[900] : Colors.grey[100],
      appBar: AppBar(
        backgroundColor: _isDarkTheme ? Colors.grey[900] : Colors.white,
        elevation: 0,
        title: Text(
          'CookBook',
          style: TextStyle(
            color: _isDarkTheme ? Colors.white : Colors.black,
          ),
        ),
        iconTheme: IconThemeData(
          color: _isDarkTheme ? Colors.white : Colors.black,
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.search,
              color: _isDarkTheme ? Colors.white : Colors.black,
            ),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(
              Icons.favorite_border,
              color: _isDarkTheme ? Colors.white : Colors.black,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FavoritesScreen(isDarkTheme: _isDarkTheme),
                ),
              ).then((_) => _loadFavorites());
            },
          ),
          IconButton(
            icon: Icon(
              Icons.settings,
              color: _isDarkTheme ? Colors.white : Colors.black,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SettingsScreen(
                    isDarkTheme: _isDarkTheme,
                    toggleTheme: _toggleTheme,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: SizedBox(
                  height: 48,
                  child: TextField(
                    onChanged: (value) {
                      setState(() {
                        searchQuery = value;
                      });
                    },
                    decoration: InputDecoration(
                      hintText: 'Search recipes...',
                      hintStyle: TextStyle(
                        color: _isDarkTheme ? Colors.grey[400] : Colors.grey[600],
                      ),
                      prefixIcon: Icon(
                        Icons.search,
                        color: _isDarkTheme ? Colors.grey[400] : Colors.grey[600],
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: _isDarkTheme ? Colors.grey[800] : Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 0,
                      ),
                    ),
                    style: TextStyle(
                      color: _isDarkTheme ? Colors.white : Colors.black,
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 40,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final cat = categories[index];
                    return ChipFilter(
                      label: cat,
                      isSelected: selectedCategory == cat,
                      onTap: () {
                        setState(() {
                          selectedCategory = cat;
                        });
                      },
                      isDarkTheme: _isDarkTheme,
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              // TEMPORARY FIX: Replace SectionHeader with direct widget
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  'Featured',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: _isDarkTheme ? Colors.white : Colors.black, // BLACK in light mode
                  ),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 220,
                child: featuredRecipes.isEmpty
                    ? Center(
                  child: Text(
                    'No featured recipes',
                    style: TextStyle(
                      color: _isDarkTheme ? Colors.grey[400] : Colors.grey[600],
                    ),
                  ),
                )
                    : ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: featuredRecipes.length,
                  itemBuilder: (context, index) {
                    final recipe = featuredRecipes[index];
                    return Padding(
                      padding: const EdgeInsets.only(right: 16),
                      child: SizedBox(
                        width: 250,
                        child: RecipeCard(
                          recipe: recipe,
                          isFeatured: true,
                          isDarkTheme: _isDarkTheme,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => RecipeDetailScreen(
                                  recipe: recipe,
                                  isDarkTheme: _isDarkTheme,
                                ),
                              ),
                            );
                          },
                          onFavoriteToggle: () => _toggleFavorite(recipe),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              // TEMPORARY FIX: Replace SectionHeader with direct widget
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  'Popular Recipes',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: _isDarkTheme ? Colors.white : Colors.black, // BLACK in light mode
                  ),
                ),
              ),
              const SizedBox(height: 8),
              filteredRecipes.isEmpty
                  ? Padding(
                padding: const EdgeInsets.all(32.0),
                child: Center(
                  child: Column(
                    children: [
                      Icon(
                        Icons.search,
                        size: 50,
                        color: _isDarkTheme ? Colors.grey[400] : Colors.grey[600],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No recipes found',
                        style: TextStyle(
                          color: _isDarkTheme ? Colors.white : Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Try adjusting your search or category filter',
                        style: TextStyle(
                          color: _isDarkTheme ? Colors.grey[400] : Colors.grey[600],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              )
                  : GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.8,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: filteredRecipes.length,
                itemBuilder: (context, index) {
                  final recipe = filteredRecipes[index];
                  return RecipeCard(
                    recipe: recipe,
                    isDarkTheme: _isDarkTheme,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => RecipeDetailScreen(
                            recipe: recipe,
                            isDarkTheme: _isDarkTheme,
                          ),
                        ),
                      );
                    },
                    onFavoriteToggle: () => _toggleFavorite(recipe),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}