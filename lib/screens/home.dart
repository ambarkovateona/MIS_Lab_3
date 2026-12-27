import 'package:flutter/material.dart';

import '../models/category_model.dart';
import '../services/api_service.dart';
import '../services/notification_service.dart';
import '../widgets/category_list.dart';
import '../widgets/error_message.dart';
import '../widgets/no_results.dart';
import '../widgets/search_field.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<MealCategory> _categories = [];
  List<MealCategory> _filteredCategories = [];
  bool _isLoading = true;
  bool _hasError = false;
  final ApiService _apiService = ApiService();
  final NotificationService _notificationService = NotificationService();

  @override
  void initState() {
    super.initState();
    _loadCategories();
    _notificationService.setup(
      onReminder: _showReminder,
      onOpened: _openRandomRecipe,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        actions: [
          IconButton(
            tooltip: 'Favorite recipes',
            onPressed: () => Navigator.pushNamed(context, "/favorites"),
            icon: Icon(Icons.favorite, color: Colors.red.shade700),
          ),
          IconButton(
            tooltip: 'Random recipe of the day',
            onPressed: _openRandomRecipe,
            icon: Icon(Icons.shuffle, color: Colors.red.shade700),
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_hasError) {
      return ErrorMessage(onRetry: _loadCategories);
    }
    return Column(
      children: [
        SearchField(
          hintText: 'Search categories...',
          onChanged: _filterCategories,
        ),
        Expanded(
          child: _filteredCategories.isEmpty
              ? const NoResults(message: 'No categories found')
              : Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: CategoryList(categories: _filteredCategories),
                ),
        ),
      ],
    );
  }

  void _openRandomRecipe() {
    if (!mounted) return;
    Navigator.pushNamed(context, "/random");
  }

  void _showReminder() {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('See the random recipe of the day!'),
        action: SnackBarAction(label: 'Open', onPressed: _openRandomRecipe),
      ),
    );
  }

  Future<void> _loadCategories() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      final categories = await _apiService.loadCategories();

      // The user may have left the screen while we were waiting
      if (!mounted) return;
      setState(() {
        _categories = categories;
        _filteredCategories = categories;
        _isLoading = false;
      });
    } catch (e) {
      // Show the real reason in the Run console
      debugPrint('LOAD ERROR: $e');

      if (!mounted) return;
      setState(() {
        _hasError = true;
        _isLoading = false;
      });
    }
  }

  void _filterCategories(String query) {
    final text = query.trim().toLowerCase();

    setState(() {
      _filteredCategories = _categories
          .where((category) => category.name.toLowerCase().contains(text))
          .toList();
    });
  }
}
