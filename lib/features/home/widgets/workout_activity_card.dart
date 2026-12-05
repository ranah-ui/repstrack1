import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:repstrack/core/constants/app_colors.dart';

class WorkoutActivityCard extends StatefulWidget {
  const WorkoutActivityCard({super.key});

  @override
  State<WorkoutActivityCard> createState() => _WorkoutActivityCardState();
}

class _WorkoutActivityCardState extends State<WorkoutActivityCard> {
  String selectedPeriod = 'Week';
   final List<double> weeklyData = [3.0, 4.0, 2.0, 5.0, 3.0, 1.0, 1.0];

final List<double> monthlyData = [8.0, 12.0, 10.0, 15.0];

final List<double> allTimeData = [10.0, 14.0, 12.0, 18.0];

  List<double> get chartData {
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
        border: Border.all(color: AppColors.secondary.withOpacity(0.6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Heading
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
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
                  const SizedBox(height: 5),
                  Text(
                    'Track your training consistency',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              Icon(Icons.bar_chart_rounded, color: AppColors.primary, size: 28),
            ],
          ),

          const SizedBox(height: 22),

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

          const SizedBox(height: 22),

          // Session count
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${chartData.reduce((a, b) => a + b).toInt()} Sessions',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                selectedPeriod == 'Week' ? '4 / 5 goal' : 'Activity',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          Text(
            'Your workout activity',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
          ),

          const SizedBox(height: 24),

          // FL Chart bar chart
          SizedBox(
            height: 175,
            child: BarChart(
              BarChartData(
                maxY: 20,
                minY: 0,
                alignment: BarChartAlignment.spaceAround,
                barTouchData: BarTouchData(enabled: true),
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 5,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: AppColors.secondary.withOpacity(0.4),
                      strokeWidth: 1,
                    );
                  },
                ),
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  leftTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 30,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();

                        if (index < 0 || index >= chartLabels.length) {
                          return const SizedBox.shrink();
                        }

                        return Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: Text(
                            chartLabels[index],
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 10,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                barGroups: List.generate(chartData.length, (index) {
                  final value = chartData[index];

                  return BarChartGroupData(
                    x: index,
                    barRods: [
                      BarChartRodData(
                        toY: value,
                        width: 15,
                        color: AppColors.primary,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(7),
                        ),
                        backDrawRodData: BackgroundBarChartRodData(
                          show: true,
                          toY: 20,
                          color: AppColors.secondary.withOpacity(0.3),
                        ),
                      ),
                    ],
                  );
                }),
              ),
              duration: const Duration(milliseconds: 300),
            ),
          ),

          const SizedBox(height: 20),

          Divider(color: AppColors.secondary.withOpacity(0.8), height: 1),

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

  Widget _buildStat(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: AppColors.primary, size: 23),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textSecondary, fontSize: 10),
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
