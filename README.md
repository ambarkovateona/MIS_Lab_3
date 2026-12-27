# Recipes App - 233231

Lab 3 for Mobile Information Systems. An upgrade of the Lab 2 recipe app with favorite recipes, Firebase and notifications. The recipes come from TheMealDB API.

## Features

- List of all meal categories, with search by name
- Grid of meals for the selected category, with search
- Full recipe: image, name, ingredients, instructions and YouTube link (if available)
- Random recipe of the day from the button in the AppBar
- Heart button on the meal cards that adds or removes a favorite recipe
- Screen with all favorite recipes, saved in Cloud Firestore for each user
- Daily push notification (Firebase Cloud Messaging) that opens the random recipe

## Screenshots

<img src="screenshots/categories.png" width="250"> <img src="screenshots/meals.png" width="250"> <img src="screenshots/favorites.png" width="250">

<img src="screenshots/recipe.png" width="250"> <img src="screenshots/random.png" width="250"> <img src="screenshots/notification.png" width="250">

## Structure

```
lib/
├── main.dart
├── models/      category, meal, recipe and ingredient models
├── services/    API requests, favorites and notifications
├── screens/     home, meals, details and favorites screens
└── widgets/     cards, lists, search field, favorite button, recipe parts
```

## Run

The app needs a Firebase project with Anonymous sign-in and Cloud Firestore.

```
flutter pub get
flutterfire configure
flutter run
```
