import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

class NotificationService {
  final _firebaseMessaging = FirebaseMessaging.instance;

  Future<void> initFCM(GlobalKey<NavigatorState> navigatorKey) async {
    // Ask for permission (async)
    await _firebaseMessaging.requestPermission();

    // Get FCM token (async)
    final fcmToken = await _firebaseMessaging.getToken();
    debugPrint("Firebase Messaging Token: $fcmToken");

    // Foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint('Foreground message: ${message.data}');
      if (message.notification != null) {
        debugPrint('Notification title: ${message.notification?.title}');
      }
    });

    // Background messages (when app is in background and user taps notification)
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      _handleMessageClick(message, navigatorKey);
    });

    // Terminated app (user taps notification after app was killed)
    final initialMessage = await _firebaseMessaging.getInitialMessage();
    if (initialMessage != null) {
      _handleMessageClick(initialMessage, navigatorKey);
    }
  }

  void _handleMessageClick(
      RemoteMessage message, GlobalKey<NavigatorState> navigatorKey) {
    final screen = message.data['screen'];
    if (screen == 'product') {
      navigatorKey.currentState?.pushNamed('/product');
    }
  }
}
