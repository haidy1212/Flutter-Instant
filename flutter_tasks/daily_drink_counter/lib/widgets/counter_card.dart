
import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class CounterCard extends StatelessWidget {
  final int cupsConsumed;
  final String statusMessage;
  final bool goalReached;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  final VoidCallback onReset;

  const CounterCard({
    super.key,
    required this.cupsConsumed,
    required this.statusMessage,
    required this.goalReached,
    required this.onIncrease,
    required this.onDecrease,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(
        minHeight: 550,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 30,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: goalReached
              ? AppColors.success
              : const Color(0xFFE0E0E0),
          width: 2.5,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          const Text(
            'Cups Consumed',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: AppColors.text,
            ),
          ),
          Container(
            width: 240,
            height: 240,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: goalReached
                  ? AppColors.successBackground
                  : AppColors.counterBackground,
              borderRadius: BorderRadius.circular(25),
            ),
            child: Text(
              '$cupsConsumed',
              style: TextStyle(
                fontSize: 85,
                fontWeight: FontWeight.bold,
                color: goalReached
                    ? const Color(0xFF008F3D)
                    : AppColors.primary,
              ),
            ),
          ),
          Text(
            statusMessage,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: goalReached
                  ? const Color(0xFF168B3B)
                  : cupsConsumed == 0
                      ? AppColors.grey
                      : const Color(0xFF168B3B),
            ),
          ),

          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: onDecrease,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.decrease,
                    foregroundColor: AppColors.white,
                    padding: const EdgeInsets.symmetric(
                      vertical: 20,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40),
                    ),
                  ),
                  child: const Text(
                    '-1 Cup',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: ElevatedButton(
                  onPressed: onIncrease,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.white,
                    padding: const EdgeInsets.symmetric(
                      vertical: 20,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40),
                    ),
                  ),
                  child: const Text(
                    '+1 Cup',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 5),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onReset,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.reset,
                foregroundColor: AppColors.white,
                padding: const EdgeInsets.symmetric(
                  vertical: 19,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(40),
                ),
              ),
              child: const Text(
                'Reset',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
