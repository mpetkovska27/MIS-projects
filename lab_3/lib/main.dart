import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'screens/home.dart';
import 'screens/meals.dart';
import 'screens/meal_details.dart';
import 'screens/random_meal.dart';
import 'screens/favorites.dart';
import 'services/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await NotificationService.initialize();
  await NotificationService.showImmediateNotification();
  await NotificationService.scheduleTestNotification();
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
        '/': (context) => const CategoriesScreen(),
        '/meals': (context) => const MealsScreen(),
        '/meal-detail': (context) => const MealDetailScreen(),
        '/random-meal': (context) => const RandomMealScreen(),
        '/favorites': (context) => const FavoritesScreen(),
      },
    );
  }
}