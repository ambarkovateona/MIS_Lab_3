import 'package:flutter/material.dart';

import '../models/meal_model.dart';
import 'meal_card.dart';

class MealGrid extends StatelessWidget {
  final List<Meal> meals;
  final List<String> favoriteIds;
  final void Function(Meal) onFavoritePressed;

  const MealGrid({
    super.key,
    required this.meals,
    required this.favoriteIds,
    required this.onFavoritePressed,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 4,
        crossAxisSpacing: 4,
        childAspectRatio: 200 / 244,
      ),
      itemCount: meals.length,
      physics: const BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        final meal = meals[index];

        return MealCard(
          meal: meal,
          isFavorite: favoriteIds.contains(meal.id),
          onFavoritePressed: () => onFavoritePressed(meal),
        );
      },
    );
  }
}
