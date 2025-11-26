import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/settings_page.dart';
import 'pages/categories_page.dart';
import 'pages/recipe_detail_page.dart';
import 'pages/splash_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      
      // halaman pertama = splash
      initialRoute: '/splash',  

      routes: {
        '/splash': (context) => const SplashPage(),  
        '/': (context) => const HomePage(),
        '/settings': (context) => const SettingsPage(),
        '/categories': (context) => const CategoriesPage(),
        '/detail': (context) => const RecipeDetailPage(),
      },
    );
  }
}