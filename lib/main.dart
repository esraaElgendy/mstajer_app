import 'package:flutter/material.dart';
import 'core/app_theme.dart';
import 'features/splash/splash_screen.dart';

void main() {
  runApp(const MstajerApp());
}

/// Root application widget for مستأجر.
/// RTL directionality is set here to ensure the entire app renders
/// correctly for Arabic text throughout all screens.
class MstajerApp extends StatelessWidget {
  const MstajerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'مستأجر',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      // Enforce RTL layout for the entire app
      builder: (context, child) => Directionality(
        textDirection: TextDirection.rtl,
        child: child!,
      ),
      home: const SplashScreen(),
    );
  }
}
