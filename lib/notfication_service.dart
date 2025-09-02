import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

class NotficationService {
  final _firebaseMessaging = FirebaseMessaging.instance;

  Future<void> initFCM(GlobalKey<NavigatorState> navigatorKey) async {
    // Request permission
    await _firebaseMessaging.requestPermission();

    // Get FCM token
    final fcmToken = await _firebaseMessaging.getToken();
    print("Firebase Messaging Token: $fcmToken");

    // Foreground message
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('Received a message while in the foreground!');
      print('Message data: ${message.data}');

      if (message.notification != null) {
        print('Message also contained a notification: ${message.notification?.title}');
      }
    });

    // When user taps notification
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      final screen = message.data['screen'];
      if (screen == 'home') {
        navigatorKey.currentState?.pushNamed('/home');
      }
    });
  }
}
