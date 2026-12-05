import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool workoutReminders = true;
  bool weeklyUpdates = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1020),

      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1020),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Settings',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

          

            const Text(
              'App Preferences',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFF1D293E),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.dark_mode,
                    color: Color(0xFFA8FF4A),
                    size: 25,
                  ),

                  SizedBox(width: 15),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Dark Mode',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 5),

                        Text(
                          'Use the dark app theme',
                          style: TextStyle(
                            color: Color(0xFF929DB0),
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Icon(
                    Icons.check_circle,
                    color: Color(0xFFA8FF4A),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            

            const Text(
              'Notification Preferences',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFF1D293E),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [

                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text(
                      'Workout Reminders',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: const Text(
                      'Get reminders for your workouts',
                      style: TextStyle(
                        color: Color(0xFF929DB0),
                        fontSize: 13,
                      ),
                    ),
                    activeThumbColor: const Color(0xFFA8FF4A),
                    value: workoutReminders,
                    onChanged: (value) {
                      setState(() {
                        workoutReminders = value;
                      });
                    },
                  ),

                  const Divider(
                    color: Color(0xFF38465C),
                  ),

                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text(
                      'Weekly Progress Updates',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: const Text(
                      'Receive your weekly workout summary',
                      style: TextStyle(
                        color: Color(0xFF929DB0),
                        fontSize: 13,
                      ),
                    ),
                    activeThumbColor: const Color(0xFFA8FF4A),
                    value: weeklyUpdates,
                    onChanged: (value) {
                      setState(() {
                        weeklyUpdates = value;
                      });
                    },
                  ),

                ],
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}