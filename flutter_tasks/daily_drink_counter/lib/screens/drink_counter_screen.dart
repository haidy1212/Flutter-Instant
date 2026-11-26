
import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../widgets/hydration_goal_card.dart';
import '../widgets/counter_card.dart';

class DrinkCounterScreen extends StatefulWidget {
  const DrinkCounterScreen({super.key});

  @override
  State<DrinkCounterScreen> createState() =>
      _DrinkCounterScreenState();
}

class _DrinkCounterScreenState extends State<DrinkCounterScreen> {

  final int dailyGoal = 5;
  int cupsConsumed = 0;

  void increaseCup() {
    setState(() {
      if (cupsConsumed < dailyGoal) {
        cupsConsumed++;
      }
    });
  }

  void decreaseCup() {
    setState(() {
      if (cupsConsumed > 0) {
        cupsConsumed--;
      }
    });
  }

  void resetCounter() {
    setState(() {
      cupsConsumed = 0;
    });
  }

  String getStatusMessage() {
    if (cupsConsumed == 0) {
      return 'Start your first cup!';
    } else if (cupsConsumed < 3) {
      return 'Keep going 💪';
    } else if (cupsConsumed < 5) {
      return 'Almost there! 🔥';
    } else {
      return 'Daily Goal Reached! 🎉';
    }
  }

  bool get goalReached => cupsConsumed == dailyGoal;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        centerTitle: true,
        toolbarHeight: 80,
        elevation: 0,
        title: const Text(
          'Daily Drink Counter',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),

      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 22,
                vertical: 20,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 40,
                ),
                child: Column(
                  children: [
                    HydrationGoalCard(
                      dailyGoal: dailyGoal,
                    ),

                    const SizedBox(height: 25),
                    CounterCard(
                      cupsConsumed: cupsConsumed,
                      statusMessage: getStatusMessage(),
                      goalReached: goalReached,
                      onIncrease: increaseCup,
                      onDecrease: decreaseCup,
                      onReset: resetCounter,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
