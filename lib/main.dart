import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MathGoApp());
}

class MathGoApp extends StatelessWidget {
  const MathGoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'XploraMath',
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
    );
  }
}
