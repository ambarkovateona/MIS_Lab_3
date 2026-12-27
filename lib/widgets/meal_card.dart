import 'package:flutter/material.dart';

import '../models/meal_model.dart';
import 'favorite_button.dart';

class MealCard extends StatelessWidget {
  final Meal meal;
  final bool isFavorite;
  final void Function() onFavoritePressed;

  const MealCard({
    super.key,
    required this.meal,
    required this.isFavorite,
    required this.onFavoritePressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, "/details", arguments: meal.id);
      },
      child: Card(
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Colors.red.shade300, width: 2),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              Expanded(
                child: Stack(
                  children: [
                    Center(child: Image.network(meal.img)),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: FavoriteButton(
                        isFavorite: isFavorite,
                        onPressed: onFavoritePressed,
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(),
              Text(
                meal.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
