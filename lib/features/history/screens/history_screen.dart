import 'package:flutter/material.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1020),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // HISTORY HEADER
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        const Text(
                          'History',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 6),

                        const Text(
                          'Your past workouts and progress',
                          style: TextStyle(
                            color: Color(0xFF929DB0),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),

                    const Icon(
                      Icons.calendar_month,
                      color: Color(0xFFA8FF4A),
                      size: 26,
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                // WORKOUT STATISTICS
                Row(
                  children: [
                    // FIRST CARD
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),

                        decoration: BoxDecoration(
                          color: const Color(0xFF1D293E),
                          borderRadius: BorderRadius.circular(12),
                        ),

                        child: const Column(
                          children: [
                            Text(
                              '24',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 5),

                            Text(
                              'Workouts',
                              style: TextStyle(
                                color: Color(0xFF929DB0),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    // SECOND CARD
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),

                        decoration: BoxDecoration(
                          color: const Color(0xFF1D293E),
                          borderRadius: BorderRadius.circular(12),
                        ),

                        child: const Column(
                          children: [
                            Text(
                              '128k',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 5),

                            Text(
                              'Volume (kg)',
                              style: TextStyle(
                                color: Color(0xFF929DB0),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    // THIRD CARD
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),

                        decoration: BoxDecoration(
                          color: const Color(0xFF1D293E),
                          borderRadius: BorderRadius.circular(12),
                        ),

                        child: const Column(
                          children: [
                            Text(
                              '12',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 5),

                            Text(
                              'Days',
                              style: TextStyle(
                                color: Color(0xFF929DB0),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30),

                // MONTH HEADING
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'November 2026',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const Icon(Icons.calendar_month, color: Color(0xFFA8FF4A)),
                  ],
                ),

                const SizedBox(height: 20),

                Row(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          Text(
                            'Mon',
                            style: TextStyle(color: Color(0xFF929DB0)),
                          ),
                          SizedBox(height: 8),
                          Text('23', style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),

                    Expanded(
                      child: Column(
                        children: [
                          Text(
                            'Tue',
                            style: TextStyle(color: Color(0xFF929DB0)),
                          ),
                          SizedBox(height: 8),
                          Text('24', style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),

                    Expanded(
                      child: Column(
                        children: [
                          Text(
                            'Wed',
                            style: TextStyle(color: Color(0xFF929DB0)),
                          ),
                          SizedBox(height: 8),
                          Text('25', style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),

                    Expanded(
                      child: Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Color(0xFFA8FF4A),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          children: [
                            Text(
                              'Thu',
                              style: TextStyle(color: Color(0xFF0B1020)),
                            ),
                            SizedBox(height: 8),
                            Text(
                              '26',
                              style: TextStyle(
                                color: Color(0xFF0B1020),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    Expanded(
                      child: Column(
                        children: [
                          Text(
                            'Fri',
                            style: TextStyle(color: Color(0xFF929DB0)),
                          ),
                          SizedBox(height: 8),
                          Text('27', style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),

                    Expanded(
                      child: Column(
                        children: [
                          Text(
                            'Sat',
                            style: TextStyle(color: Color(0xFF929DB0)),
                          ),
                          SizedBox(height: 8),
                          Text('28', style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),

                    Expanded(
                      child: Column(
                        children: [
                          Text(
                            'Sun',
                            style: TextStyle(color: Color(0xFF929DB0)),
                          ),
                          SizedBox(height: 8),
                          Text('29', style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                  ],
                ),

               const SizedBox(height: 25),

// Workout History Title
const Text(
  'Completed Workouts',
  style: TextStyle(
    color: Colors.white,
    fontSize: 20,
    fontWeight: FontWeight.bold,
  ),
),

const SizedBox(height: 15),

// Push Day Card
Container(
  padding: const EdgeInsets.all(16),
  decoration: BoxDecoration(
    color: const Color(0xFF1D293E),
    borderRadius: BorderRadius.circular(16),
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Push Day',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            'COMPLETED',
            style: TextStyle(
              color: Color(0xFFA8FF4A),
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),

      const SizedBox(height: 8),

      const Text(
        'Thursday, 26 November 2026',
        style: TextStyle(
          color: Color(0xFF929DB0),
          fontSize: 13,
        ),
      ),

      const SizedBox(height: 16),

      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          WorkoutInfo(
            icon: Icons.timer_outlined,
            value: '75 min',
          ),
          WorkoutInfo(
            icon: Icons.fitness_center,
            value: '6 Exercises',
          ),
          WorkoutInfo(
            icon: Icons.monitor_weight_outlined,
            value: '18,250 kg',
          ),
        ],
      ),
    ],
  ),
),

const SizedBox(height: 12),

// Back Day Card
Container(
  padding: const EdgeInsets.all(16),
  decoration: BoxDecoration(
    color: const Color(0xFF1D293E),
    borderRadius: BorderRadius.circular(16),
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        'Back Day',
        style: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 8),

      const Text(
        'Tuesday, 24 November 2026',
        style: TextStyle(
          color: Color(0xFF929DB0),
          fontSize: 13,
        ),
      ),

      const SizedBox(height: 16),

      const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          WorkoutInfo(
            icon: Icons.timer_outlined,
            value: '70 min',
          ),
          WorkoutInfo(
            icon: Icons.fitness_center,
            value: '5 Exercises',
          ),
          WorkoutInfo(
            icon: Icons.monitor_weight_outlined,
            value: '16,800 kg',
          ),
        ],
      ),
    ],
  ),
),


      


  
            ],
            ),
          ),
        
  )));
  }
}

class WorkoutInfo extends StatelessWidget {
  final IconData icon;
  final String value;

  const WorkoutInfo({
    super.key,
    required this.icon,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          color: const Color(0xFF929DB0),
          size: 16,
        ),

        const SizedBox(width: 6),

        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
