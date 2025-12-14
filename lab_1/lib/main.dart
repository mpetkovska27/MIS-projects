import 'package:flutter/material.dart';
import 'screens/home.dart';
import 'screens/details.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Распоред за испити',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 112, 165, 251)),
        useMaterial3: true,
      ),
      home: const ExamHomeScreen(indexNumber: "223313"),
      routes: {
        '/details': (context) => const ExamDetailsPage(),
      },
    );
  }
}