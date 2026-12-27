import 'package:flutter/material.dart';

import '../models/meal_model.dart';
import '../services/favorites_service.dart';
import '../widgets/error_message.dart';
import '../widgets/meal_grid.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  List<Meal> _favorites = [];
  bool _isLoading = true;
  bool _hasError = false;
  final FavoritesService _favoritesService = FavoritesService();

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Favorite recipes'),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_hasError) {
      return ErrorMessage(onRetry: _loadFavorites);
    }
    if (_favorites.isEmpty) {
      return const Center(
        child: Text(
          'No favorite recipes yet',
          style: TextStyle(fontSize: 18, color: Colors.grey),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.all(12),
      child: MealGrid(
        meals: _favorites,
        favoriteIds: _favorites.map((meal) => meal.id).toList(),
        onFavoritePressed: _removeFavorite,
      ),
    );
  }

  Future<void> _loadFavorites() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      final favorites = await _favoritesService.loadFavorites();

      if (!mounted) return;
      setState(() {
        _favorites = favorites;
        _isLoading = false;
      });
    } catch (e) {
      debugPrint('FAVORITES ERROR: $e');

      if (!mounted) return;
      setState(() {
        _hasError = true;
        _isLoading = false;
      });
    }
  }

  Future<void> _removeFavorite(Meal meal) async {
    setState(() {
      _favorites.remove(meal);
    });

    try {
      await _favoritesService.removeFavorite(meal);
    } catch (e) {
      debugPrint('FAVORITES ERROR: $e');

      // Not removed in Firebase, so we show it again
      if (!mounted) return;
      setState(() {
        _favorites.add(meal);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not remove the recipe')),
      );
    }
  }
}
