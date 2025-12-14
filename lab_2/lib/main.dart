import 'package:flutter/material.dart';
import 'screens/home.dart';
import 'screens/meals.dart';
import 'screens/meal_details.dart';
import 'screens/random_meal.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Recipes App',
      theme: ThemeData(
        primaryColor: const Color.fromARGB(255, 232, 99, 81),
      ),
      initialRoute: "/",
      routes: {
        '/': (context) =>  CategoriesScreen(),
        '/meals': (context) =>  MealsScreen(),
        '/meal-detail': (context) =>  MealDetailScreen(),
        '/random-meal': (context) =>  RandomMealScreen(),
      },
    );
  }
}