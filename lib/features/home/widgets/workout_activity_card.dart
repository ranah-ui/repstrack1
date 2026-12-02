import 'package:flutter/material.dart';
import 'package:repstrack/core/constants/app_colors.dart';

class WorkoutActivityCard extends StatefulWidget {
  const WorkoutActivityCard({super.key});

  @override
  State<WorkoutActivityCard> createState() =>
      _WorkoutActivityCardState();
}

class _WorkoutActivityCardState extends State<WorkoutActivityCard> {
  String selectedPeriod = 'Week';

  final List<int> weeklyData = [3, 4, 2, 5, 3, 1, 1];
  final List<int> monthlyData = [8, 12, 10, 15];
  final List<int> allTimeData = [10, 14, 12, 18];

  List<int> get chartData {
    switch (selectedPeriod) {
      case 'Month':
        return monthlyData;
      case 'All':
        return allTimeData;
      default:
        return weeklyData;
    }
  }

  List<String> get chartLabels {
    switch (selectedPeriod) {
      case 'Month':
        return ['Week 1', 'Week 2', 'Week 3', 'Week 4'];
      case 'All':
        return ['Jan', 'Feb', 'Mar', 'Apr'];
      default:
        return ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: AppColors.secondary.withOpacity(0.6),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Heading
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'WORKOUT ACTIVITY',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Track your training consistency',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const Icon(
                Icons.bar_chart_rounded,
                color: AppColors.primary,
                size: 28,
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Period selector
          Row(
            children: ['Week', 'Month', 'All'].map((period) {
              final isSelected = selectedPeriod == period;

              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedPeriod = period;
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.only(right: 6),
                    padding: const EdgeInsets.symmetric(vertical: 9),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.secondary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      period,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: isSelected
                            ? AppColors.background
                            : AppColors.textPrimary,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),

           SizedBox(height: 22),

          // Workout count
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${chartData.reduce((a, b) => a + b)} Sessions',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                selectedPeriod == 'Week' ? '4 / 5 goal' : 'Activity',
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          const Text(
            'Your workout activity',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
            ),
          ),

          const SizedBox(height: 24),

          // Bar chart
          SizedBox(
            height: 155,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(chartData.length, (index) {
                final value = chartData[index];
                final maxValue = chartData.reduce(
                  (a, b) => a > b ? a : b,
                );
                final isHighest = value == maxValue;

                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          '$value',
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 10,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Expanded(
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: FractionallySizedBox(
                              heightFactor: value / maxValue,
                              widthFactor: 1,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: isHighest
                                      ? AppColors.primary
                                      : const Color(0xFF168BD2),
                                  borderRadius: BorderRadius.circular(7),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          chartLabels[index],
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),

          const SizedBox(height: 20),

          Divider(
            color: AppColors.secondary.withOpacity(0.8),
            height: 1,
          ),

          const SizedBox(height: 20),

          // Statistics
          Row(
            children: [
              Expanded(
                child: _buildStat(
                  Icons.fitness_center_rounded,
                  '12',
                  'Total Workouts',
                ),
              ),
              _buildDivider(),
              Expanded(
                child: _buildStat(
                  Icons.local_fire_department_rounded,
                  '8,500',
                  'Calories Burned',
                ),
              ),
              _buildDivider(),
              Expanded(
                child: _buildStat(
                  Icons.access_time_rounded,
                  '5.2 h',
                  'Training Time',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStat(
    IconData icon,
    String value,
    String label,
  ) {
    return Column(
      children: [
        Icon(
          icon,
          color: AppColors.primary,
          size: 23,
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 10,
          ),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 55,
      width: 1,
      margin: const EdgeInsets.symmetric(horizontal: 5),
      color: AppColors.secondary,
    );
  }
}