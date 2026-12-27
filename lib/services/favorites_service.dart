import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/meal_model.dart';

// Favorites are saved in Firestore: users/{userId}/favorites/{mealId}
class FavoritesService {
  Future<List<Meal>> loadFavorites() async {
    final favorites = await _favoritesOfUser();
    final snapshot = await favorites.get();
    List<Meal> meals = [];

    for (var document in snapshot.docs) {
      meals.add(Meal.fromJson(document.data()));
    }

    return meals;
  }

  // The meal id is also the document id, so a meal can't be saved twice
  Future<void> addFavorite(Meal meal) async {
    final favorites = await _favoritesOfUser();
    await favorites.doc(meal.id).set(meal.toJson());
  }

  Future<void> removeFavorite(Meal meal) async {
    final favorites = await _favoritesOfUser();
    await favorites.doc(meal.id).delete();
  }

  // Signs in without email and password, so every user has their own list
  Future<CollectionReference<Map<String, dynamic>>> _favoritesOfUser() async {
    final auth = FirebaseAuth.instance;

    if (auth.currentUser == null) {
      await auth.signInAnonymously();
    }

    return FirebaseFirestore.instance
        .collection('users')
        .doc(auth.currentUser!.uid)
        .collection('favorites');
  }
}
