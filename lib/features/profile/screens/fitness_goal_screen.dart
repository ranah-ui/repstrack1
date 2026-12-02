import 'package:flutter/material.dart';

class FitnessGoalScreen extends StatefulWidget {
  const FitnessGoalScreen({super.key});

  @override
  State<FitnessGoalScreen> createState() => _FitnessGoalScreenState();
}

class _FitnessGoalScreenState extends State<FitnessGoalScreen> {

  String selectedGoal = 'Strength Gain';

  final List<String> goals = [
    'Strength Gain',
    'Muscle Building',
    'Fat Loss',
    'General Fitness',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1020),

      appBar: AppBar(
        title: const Text('Fitness Goal'),
        backgroundColor: const Color(0xFF0B1020),
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              'Choose your fitness goal',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // GOAL OPTIONS

            for (String goal in goals)

              RadioListTile<String>(
                title: Text(
                  goal,
                  style: const TextStyle(color: Colors.white),
                ),

                value: goal,
                groupValue: selectedGoal,

                activeColor: const Color(0xFFA8FF4A),

                onChanged: (value) {
                  setState(() {
                    selectedGoal = value!;
                  });
                },
              ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context, selectedGoal);
                },

                child: const Text('Save Goal'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}