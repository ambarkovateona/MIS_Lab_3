import 'ingredient_model.dart';

class Recipe {
  String id;
  String name;
  String img;
  String category;
  String area;
  String instructions;
  String youtube;
  List<Ingredient> ingredients;

  Recipe({
    required this.id,
    required this.name,
    required this.img,
    required this.category,
    required this.area,
    required this.instructions,
    required this.youtube,
    required this.ingredients,
  });

  // Some fields can be null in the API, then we use an empty string
  Recipe.fromJson(Map<String, dynamic> data)
    : id = data['idMeal'],
      name = data['strMeal'],
      img = data['strMealThumb'] ?? '',
      category = data['strCategory'] ?? '',
      area = data['strArea'] ?? '',
      instructions = data['strInstructions'] ?? '',
      youtube = data['strYoutube'] ?? '',
      ingredients = _readIngredients(data);

  // The API returns strIngredient1..20 and strMeasure1..20 as separate fields.
  // Unused ones are null, empty or a single space.
  static List<Ingredient> _readIngredients(Map<String, dynamic> data) {
    List<Ingredient> ingredients = [];

    for (var i = 1; i <= 20; i++) {
      final String name = data['strIngredient$i'] ?? '';
      final String measure = data['strMeasure$i'] ?? '';

      if (name.trim().isNotEmpty) {
        ingredients.add(
          Ingredient(name: name.trim(), measure: measure.trim()),
        );
      }
    }

    return ingredients;
  }
}
