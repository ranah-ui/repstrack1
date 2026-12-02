import 'package:flutter/material.dart';
import 'package:repstrack/core/constants/app_colors.dart';

class WorkoutSessionScreen extends StatefulWidget {
  const WorkoutSessionScreen({super.key});

  @override
  State<WorkoutSessionScreen> createState() =>
      _WorkoutSessionScreenState();
}

class _WorkoutSessionScreenState
    extends State<WorkoutSessionScreen> {

  final List<Map<String, dynamic>> exercises = [
    {'name': 'Incline Dumbbell Press', 'sets': '3', 'reps': '8-12', 'done': false},
    {'name': 'Machine Shoulder Press', 'sets': '3', 'reps': '8-12', 'done': false},
    {'name': 'Pec Deck Fly', 'sets': '3', 'reps': '12-15', 'done': false},
    {'name': 'Lateral Raise', 'sets': '3', 'reps': '12-15', 'done': false},
    {'name': 'Triceps Pushdown', 'sets': '3', 'reps': '10-12', 'done': false},
    {'name': 'Overhead Cable Extension', 'sets': '3', 'reps': '10-12', 'done': false},
  ];

  int get completedExercises =>
      exercises.where((e) => e['done'] == true).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        title: const Text('Workout Session'),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          // Workout progress card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "TODAY'S TRAINING",
                  style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
               SizedBox(height: 12),

               Text(
                  'Push Day',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),

               SizedBox(height: 12),

                Text(
                  '$completedExercises/${exercises.length} Exercises completed',
                  style: const TextStyle(color: Colors.white70),
                ),

                const SizedBox(height: 16),

                LinearProgressIndicator(
                  value: completedExercises / exercises.length,
                  minHeight: 8,
                  backgroundColor: Colors.white12,
                  valueColor: AlwaysStoppedAnimation(
                    AppColors.primary,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          const Text(
            'YOUR EXERCISES',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 16),

          // Exercise list
          ...List.generate(exercises.length, (index) {

            final exercise = exercises[index];

            return Container(
              margin: const EdgeInsets.only(bottom: 14),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(18),
              ),

              child: Row(
                children: [

                  Container(
                    height: 48,
                    width: 48,
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      Icons.fitness_center,
                      color: AppColors.primary,
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          exercise['name'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          '${exercise['sets']} Sets  •  ${exercise['reps']} Reps',
                          style: const TextStyle(
                            color: Colors.white60,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Checkbox(
                    value: exercise['done'],
                    activeColor: AppColors.primary,
                    onChanged: (value) {
                      setState(() {
                        exercise['done'] = value!;
                      });
                    },
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}