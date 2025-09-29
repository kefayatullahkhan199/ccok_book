import '../models/recipe.dart';

List<Recipe> sampleRecipes = [
  Recipe(
    id: 1,
    title: 'Chicken Tikka',
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSLAzc5RkI8z8bX5025z16n9gvZlYCcVybYRA&s', // Random food image
    rating: 5.0,
    timeInMinutes: 45,
    category: 'Dinner',
    difficulty: 'Medium',
    ingredients: ['Chicken', 'Spices', 'Yogurt'],
    steps: ['Marinate', 'Grill', 'Serve'],
  ),
  Recipe(
    id: 2,
    title: 'Veggie Omelette',
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ5epoKcy-nGF8jIcMNHDJFE5-c7Eu3vGzjRw&s',
    rating: 4.5,
    timeInMinutes: 12,
    category: 'Breakfast',
    difficulty: 'Easy',
    ingredients: ['Eggs', 'Veggies', 'Cheese'],
    steps: ['Beat eggs', 'Cook veggies', 'Fold'],
  ),
  // Add 5-10 more similar recipes for testing, mix categories
  Recipe(
    id: 3,
    title: 'Pancakes',
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSG5QrhL_xGiHWqXR5i22dDgRGei1rL7fNGug&s',
    rating: 4.0,
    timeInMinutes: 20,
    category: 'Breakfast',
    difficulty: 'Easy',
    ingredients: ['Flour', 'Milk', 'Eggs'],
    steps: ['Mix', 'Cook', 'Serve'],
  ),
  // ... more
];