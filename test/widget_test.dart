import 'package:flutter_test/flutter_test.dart';
import 'package:recipes_app/models/recipe_model.dart';

void main() {
  test('Recipe.fromJson skips empty ingredients and handles null fields', () {
    final recipe = Recipe.fromJson({
      'idMeal': '1',
      'strMeal': 'Bread',
      'strYoutube': null,
      'strIngredient1': 'Flour',
      'strMeasure1': '1 cup ',
      'strIngredient2': '',
      'strMeasure2': ' ',
      'strIngredient3': null,
      'strMeasure3': null,
    });

    expect(recipe.ingredients.length, 1);
    expect(recipe.ingredients[0].name, 'Flour');
    expect(recipe.ingredients[0].measure, '1 cup');
    expect(recipe.youtube, '');
  });
}
