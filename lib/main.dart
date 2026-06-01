import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/screens/welcome_screen.dart';

void main() {
  runApp(const SotanoclApp());
}

class SotanoclApp extends StatelessWidget {
  const SotanoclApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sotanocl',
      theme: AppTheme.dark,
      debugShowCheckedModeBanner: false,
      home: const WelcomeScreen(),
    );
  }
}
