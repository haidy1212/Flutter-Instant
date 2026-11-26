
import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class HydrationGoalCard extends StatelessWidget {
  final int dailyGoal;

  const HydrationGoalCard({
    super.key,
    required this.dailyGoal,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 25,
      ),
      decoration: BoxDecoration(
        color: AppColors.goalBackground,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.goalBorder,
          width: 2,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Daily Hydration Goal',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Target: $dailyGoal Cups per day',
                  style: const TextStyle(
                    color: Colors.blueGrey,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.local_cafe,
            color: AppColors.primary,
            size: 43,
          ),
        ],
      ),
    );
  }
}
