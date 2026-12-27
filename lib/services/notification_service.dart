import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

class NotificationService {
  // The daily campaign in the Firebase console is sent to this topic
  static const String topic = 'daily_recipe';

  // onReminder: a notification arrived while the app is open
  // onOpened: the user tapped a notification
  Future<void> setup({
    required void Function() onReminder,
    required void Function() onOpened,
  }) async {
    final messaging = FirebaseMessaging.instance;

    // Android doesn't show the notification while the app is open
    FirebaseMessaging.onMessage.listen((message) => onReminder());

    // The app was in the background when the user tapped the notification
    FirebaseMessaging.onMessageOpenedApp.listen((message) => onOpened());

    try {
      // The app was closed and the notification has started it
      final message = await messaging.getInitialMessage();
      if (message != null) {
        onOpened();
      }

      // Android 13+ asks the user for permission
      await messaging.requestPermission();

      await messaging.subscribeToTopic(topic);
      debugPrint('NOTIFICATIONS: subscribed to $topic');
    } catch (e) {
      debugPrint('NOTIFICATIONS ERROR: $e');
    }
  }
}
