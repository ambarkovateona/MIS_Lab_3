import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category_model.dart';
import '../models/meal_model.dart';
import '../models/recipe_model.dart';

class ApiService {
  final String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  // 1. All categories
  Future<List<MealCategory>> loadCategories() async {
    final data = await _getJson('categories.php');
    List<MealCategory> categories = [];

    for (var item in data['categories']) {
      categories.add(MealCategory.fromJson(item));
    }

    return categories;
  }

  // 2. All meals from one category
  Future<List<Meal>> loadMealsByCategory(String category) async {
    final data = await _getJson(
      'filter.php?c=${Uri.encodeQueryComponent(category)}',
    );
    List<Meal> meals = [];

    for (var item in _readMeals(data)) {
      meals.add(Meal.fromJson(item));
    }

    return meals;
  }

  // Search by name. The API searches in all categories,
  // so we keep only the meals from the chosen one.
  Future<List<Meal>> searchMeals({
    required String query,
    required String category,
  }) async {
    final data = await _getJson(
      'search.php?s=${Uri.encodeQueryComponent(query)}',
    );
    List<Meal> meals = [];

    for (var item in _readMeals(data)) {
      if (item['strCategory'] == category) {
        meals.add(Meal.fromJson(item));
      }
    }

    return meals;
  }

  // 3. One recipe with all details
  Future<Recipe?> loadRecipe(String id) async {
    final data = await _getJson('lookup.php?i=$id');
    return _readFirstRecipe(data);
  }

  // 4. Random recipe
  Future<Recipe?> loadRandomRecipe() async {
    final data = await _getJson('random.php');
    return _readFirstRecipe(data);
  }

  // Sends a GET request and turns the JSON text into a Map
  Future<Map<String, dynamic>> _getJson(String path) async {
    final response = await http.get(Uri.parse('$_baseUrl/$path'));

    if (response.statusCode != 200) {
      throw Exception('Request failed: ${response.statusCode}');
    }

    return json.decode(utf8.decode(response.bodyBytes));
  }

  // When nothing is found, "meals" is null instead of an empty list
  List<dynamic> _readMeals(Map<String, dynamic> data) {
    if (data['meals'] is List) {
      return data['meals'];
    }
    return [];
  }

  Recipe? _readFirstRecipe(Map<String, dynamic> data) {
    final meals = _readMeals(data);
    if (meals.isEmpty) {
      return null;
    }
    return Recipe.fromJson(meals[0]);
  }
}
