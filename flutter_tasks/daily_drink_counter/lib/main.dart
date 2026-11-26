import 'package:flutter/material.dart';
import 'screens/drink_counter_screen.dart';

void main() {
  runApp(const DailyDrinkApp());
}

class DailyDrinkApp extends StatelessWidget {
  const DailyDrinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Daily Drink Counter',
      home: DrinkCounterScreen(),
    );
  }
}
