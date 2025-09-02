import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:first_app/firebase_options.dart';
import 'package:first_app/home.dart';
import 'package:first_app/notfication_service.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Set background handler
  FirebaseMessaging.onBackgroundMessage(handledBackgroundMessage);

  runApp(const MyApp());
}

// Global navigator key
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final NotficationService _notificationService = NotficationService();

  @override
  void initState() {
    super.initState();
    _notificationService.initFCM(navigatorKey as GlobalKey<NavigatorState>); // Pass navigator key instead of context
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomeScreen(),
      routes: {
        '/home': (context) => const HomeScreen(),
      },
    );
  }
}

Future<void> handledBackgroundMessage(RemoteMessage message) async {
  print("Handling a background message: ${message.notification?.title}");
}
