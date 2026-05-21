import 'package:flutter/material.dart';
import 'package:instructions/screens/home_screen/home_screen.dart';
import 'package:instructions/screens/tab_screen/tab_screen.dart';

class HealthApp extends StatelessWidget {
  const HealthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Health Instruction App",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrangeAccent,
        ),
      ),
      home: const TabScreen(),
    );
  }
}
