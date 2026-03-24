
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'constants/app_styles.dart';

void main() {
  runApp(const RecetteApp());
}

class RecetteApp extends StatelessWidget {
  const RecetteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recettes Burkina',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        primaryColor: AppColors.primary,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
