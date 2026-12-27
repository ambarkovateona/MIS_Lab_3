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

<img width="1080" height="2400" alt="Screenshot_20261227_173905" src="https://github.com/user-attachments/assets/2c627e72-c2d7-4ba0-a73c-e32c3de64c16" />
<img width="1080" height="2400" alt="Screenshot_20261227_173926" src="https://github.com/user-attachments/assets/7c6164cd-4829-4ebc-ad0e-616cf7c8eb08" />
<img width="1080" height="2400" alt="Screenshot_20261227_173952" src="https://github.com/user-attachments/assets/89d70b5e-38d1-4a00-92c2-d3908359557b" />
<img width="1080" height="2400" alt="Screenshot_20261227_181404" src="https://github.com/user-attachments/assets/f8131586-6153-449a-bdba-bb71d74cd6c9" />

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
