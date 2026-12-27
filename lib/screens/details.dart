import 'package:flutter/material.dart';

import '../models/recipe_model.dart';
import '../services/api_service.dart';
import '../widgets/detail_image.dart';
import '../widgets/detail_ingredients.dart';
import '../widgets/detail_instructions.dart';
import '../widgets/detail_title.dart';
import '../widgets/error_message.dart';
import '../widgets/youtube_button.dart';

class DetailsPage extends StatefulWidget {
  // null means: show a random recipe
  final String? mealId;

  const DetailsPage({super.key, this.mealId});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  Recipe? _recipe;
  bool _isLoading = true;
  final ApiService _apiService = ApiService();

  @override
  void initState() {
    super.initState();
    _loadRecipe();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.mealId == null ? 'Recipe of the day' : 'Recipe'),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final recipe = _recipe;
    if (recipe == null) {
      return ErrorMessage(onRetry: _loadRecipe);
    }

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DetailImage(image: recipe.img),
            const SizedBox(height: 20),
            DetailTitle(
              name: recipe.name,
              category: recipe.category,
              area: recipe.area,
            ),
            const SizedBox(height: 20),
            DetailIngredients(ingredients: recipe.ingredients),
            const SizedBox(height: 20),
            DetailInstructions(instructions: recipe.instructions),
            const SizedBox(height: 20),
            if (recipe.youtube.isNotEmpty) YoutubeButton(url: recipe.youtube),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Future<void> _loadRecipe() async {
    setState(() {
      _isLoading = true;
    });

    Recipe? recipe;
    try {
      final mealId = widget.mealId;
      if (mealId == null) {
        recipe = await _apiService.loadRandomRecipe();
      } else {
        recipe = await _apiService.loadRecipe(mealId);
      }
    } catch (e) {
      recipe = null;
    }

    if (!mounted) return;
    setState(() {
      _recipe = recipe;
      _isLoading = false;
    });
  }
}
