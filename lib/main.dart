
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'config/app_colors.dart';
import 'config/app_routes.dart';
import 'screens/splash_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await initializeFirebase();
  FirebaseFirestore.instance.useFirestoreEmulator('192.168.1.100', 8080);

  runApp(const TerangaApp());
}


Future<void> initializeFirebase() async {
  try {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      debugPrint('Firebase initialized successfully!');
    } else {
      debugPrint('Firebase already initialized!');
    }
  } catch (e) {
    debugPrint('Firebase initialization error: $e');
  }
}

class TerangaApp extends StatelessWidget {
  const TerangaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Teranga Livraison',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary)
            .copyWith(secondary: AppColors.secondary),
        useMaterial3: true,
      ),
      onGenerateRoute: AppRoutes.generateRoute,
      home: const SplashScreen(),
    );
  }
}


