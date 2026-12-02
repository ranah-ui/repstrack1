import 'package:flutter/material.dart';
import 'package:repstrack/core/constants/app_colors.dart';
import 'package:repstrack/features/workouts/screens/workout_session.dart';

class TodayWorkoutCard extends StatelessWidget {
   TodayWorkoutCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),

      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(24),
      ),

      child: Column(
        children: [

          // Workout information
          Row(
            children: [

              // Workout icon
              Container(
                height: 70,
                width: 70,
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(18),
                ),

                child: Icon(
                  Icons.bolt,
                  color: AppColors.primary,
                  size: 42,
                ),
              ),

               SizedBox(width: 16),

              // Workout title
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      'READY TO TRAIN',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      'Push Day',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              // Today badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),

                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(14),
                ),

                child: Row(
                  children: [

                    Icon(
                      Icons.circle,
                      color: AppColors.primary,
                      size: 9,
                    ),

                    SizedBox(width: 6),

                    Text(
                      'TODAY',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

        SizedBox(height: 28),

          // Start workout button
          SizedBox(
            width: double.infinity,
            height: 68,

            child: OutlinedButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>  WorkoutSessionScreen(),
      ),
    );
  },

  style: OutlinedButton.styleFrom(
    foregroundColor: AppColors.primary,
    side:  BorderSide(
      color: AppColors.primary,
      width: 1.5,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(18),
    ),
  ),

  child:  Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(Icons.play_arrow),
      SizedBox(width: 10),
      Text(
        'Start Workout',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    ],
  ),
),
          ),
        ],
      ),
    );
  }
}