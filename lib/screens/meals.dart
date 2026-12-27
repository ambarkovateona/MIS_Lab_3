import 'package:flutter/material.dart';

import '../models/category_model.dart';
import '../models/meal_model.dart';
import '../services/api_service.dart';
import '../services/favorites_service.dart';
import '../widgets/error_message.dart';
import '../widgets/meal_grid.dart';
import '../widgets/no_results.dart';
import '../widgets/search_field.dart';

class MealsPage extends StatefulWidget {
  final MealCategory category;

  const MealsPage({super.key, required this.category});

  @override
  State<MealsPage> createState() => _MealsPageState();
}

class _MealsPageState extends State<MealsPage> {
  List<Meal> _meals = [];
  List<Meal> _filteredMeals = [];
  List<String> _favoriteIds = [];
  bool _isLoading = true;
  bool _hasError = false;
  bool _isSearching = false;
  String _searchQuery = '';
  final ApiService _apiService = ApiService();
  final FavoritesService _favoritesService = FavoritesService();

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.category.name),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_hasError) {
      return ErrorMessage(onRetry: _loadMeals);
    }
    return Column(
      children: [
        SearchField(
          hintText: 'Search ${widget.category.name} meals...',
          onChanged: _searchMeals,
        ),
        Expanded(child: _buildResults()),
      ],
    );
  }

  Widget _buildResults() {
    if (_filteredMeals.isNotEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: MealGrid(
          meals: _filteredMeals,
          favoriteIds: _favoriteIds,
          onFavoritePressed: _toggleFavorite,
        ),
      );
    }
    if (_isSearching) {
      return const Center(child: CircularProgressIndicator());
    }
    return const NoResults(message: 'No meals found');
  }

  Future<void> _loadMeals() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      final meals = await _apiService.loadMealsByCategory(widget.category.name);
      final favoriteIds = await _loadFavoriteIds();

      if (!mounted) return;
      setState(() {
        _meals = meals;
        _filteredMeals = meals;
        _favoriteIds = favoriteIds;
        _isLoading = false;
      });
    } catch (e) {
      debugPrint('LOAD ERROR: $e');

      if (!mounted) return;
      setState(() {
        _hasError = true;
        _isLoading = false;
      });
    }
  }

  // If Firebase is not available, the meals are still shown, without hearts
  Future<List<String>> _loadFavoriteIds() async {
    try {
      final favorites = await _favoritesService.loadFavorites();
      return favorites.map((meal) => meal.id).toList();
    } catch (e) {
      debugPrint('FAVORITES ERROR: $e');
      return [];
    }
  }

  // The heart changes at once, and then the change is saved in Firebase
  Future<void> _toggleFavorite(Meal meal) async {
    final wasFavorite = _favoriteIds.contains(meal.id);
    _setFavorite(meal, !wasFavorite);

    try {
      if (wasFavorite) {
        await _favoritesService.removeFavorite(meal);
      } else {
        await _favoritesService.addFavorite(meal);
      }
    } catch (e) {
      debugPrint('FAVORITES ERROR: $e');

      // Not saved in Firebase, so we return the old heart
      if (!mounted) return;
      _setFavorite(meal, wasFavorite);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not save the favorite')),
      );
    }
  }

  void _setFavorite(Meal meal, bool isFavorite) {
    setState(() {
      _favoriteIds.remove(meal.id);
      if (isFavorite) {
        _favoriteIds.add(meal.id);
      }
    });
  }

  // search.php returns at most 25 meals from all categories, so on its own it
  // would miss some. We first show the matches from the list we already have,
  // then add the meals that the API finds for this category.
  Future<void> _searchMeals(String value) async {
    final query = value.trim();

    setState(() {
      _searchQuery = query;
      _isSearching = query.isNotEmpty;
      _filteredMeals = _meals
          .where((meal) => meal.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });

    if (query.isEmpty) return;

    List<Meal> foundMeals = [];
    try {
      foundMeals = await _apiService.searchMeals(
        query: query,
        category: widget.category.name,
      );
    } catch (e) {
      // The request failed: the matches from the loaded list stay on the screen
    }

    // Ignore an old answer if the user has typed something else meanwhile
    if (!mounted || query != _searchQuery) return;

    setState(() {
      _isSearching = false;
      for (var meal in foundMeals) {
        if (!_filteredMeals.any((shown) => shown.id == meal.id)) {
          _filteredMeals.add(meal);
        }
      }
    });
  }
}
