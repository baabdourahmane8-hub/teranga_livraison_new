import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import '../config/app_colors.dart';
import '../config/app_routes.dart';
import '../firebase_options.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _initialized = false;
  bool _error = false;

  @override
  void initState() {
    super.initState();
    _initializeFirebase();
  }

  Future<void> _initializeFirebase() async {
    try {
      if (Firebase.apps.isEmpty) {
        await Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform,
        );
      }
      setState(() => _initialized = true);
    } catch (e) {
      debugPrint('Firebase initialization error: $e');
      setState(() => _error = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_error) {
      return Scaffold(
        body: Center(
          child: Text(
            'Erreur lors de l\'initialisation de Firebase',
            style: TextStyle(color: Colors.red, fontSize: 18),
          ),
        ),
      );
    }

    if (!_initialized) {
      return Scaffold(
        backgroundColor: AppColors.primary,
        body: const Center(
          child: CircularProgressIndicator(color: Colors.white),
        ),
      );
    }

    
    Future.microtask(() {
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    });

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: const SizedBox.shrink(),
    );
  }
}
