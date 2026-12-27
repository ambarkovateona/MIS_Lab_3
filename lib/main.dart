import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';
import 'models/category_model.dart';
import 'screens/details.dart';
import 'screens/favorites.dart';
import 'screens/home.dart';
import 'screens/meals.dart';

Future<void> main() async {
  // Firebase must be ready before the first screen is built
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipes App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
      ),
      initialRoute: "/",
      routes: {
        "/": (context) => const MyHomePage(title: 'Recipes App'),
        "/meals": (context) {
          final category =
              ModalRoute.of(context)!.settings.arguments as MealCategory;
          return MealsPage(category: category);
        },
        "/details": (context) {
          final mealId = ModalRoute.of(context)!.settings.arguments as String;
          return DetailsPage(mealId: mealId);
        },
        // No meal id: the details screen loads a random recipe
        "/random": (context) => const DetailsPage(),
        "/favorites": (context) => const FavoritesPage(),
      },
    );
  }
}
