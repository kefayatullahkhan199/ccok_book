class Recipe {
  final int id;
  final String title;
  final String imageUrl;
  final double rating;
  final int timeInMinutes;
  final String category;
  final String difficulty;
  final List<String> ingredients;
  final List<String> steps;
  bool isFavorite;

  Recipe({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.rating,
    required this.timeInMinutes,
    required this.category,
    required this.difficulty,
    required this.ingredients,
    required this.steps,
    this.isFavorite = false,
  });
}