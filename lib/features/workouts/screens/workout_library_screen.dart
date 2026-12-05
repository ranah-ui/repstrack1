import 'package:flutter/material.dart';
import 'package:repstrack/core/constants/app_colors.dart';

class WorkoutLibraryScreen extends StatefulWidget {
  const WorkoutLibraryScreen({super.key});

  @override
  State<WorkoutLibraryScreen> createState() =>
      _WorkoutLibraryScreenState();
}

class _WorkoutLibraryScreenState
    extends State<WorkoutLibraryScreen> {

  final TextEditingController searchController =
      TextEditingController();

  String selectedCategory = 'All';

  final List<String> categories = [
    'All',
    'Chest',
    'Back',
    'Legs',
    'Shoulder',
    'Arms',
  ];

  final List<Map<String, String>> exercises = [
  {
    'name': 'Barbell Bench Press',
    'category': 'Chest',
    'image': 'assets/images/Barbell Bench Press.jpeg',
  },
  {
    'name': 'Lat Pull Down',
    'category': 'Back',
    'image': 'assets/images/lat pulldown.jpeg',
  },
  {
    'name': 'Dumbbell Bicep Curl',
    'category': 'Arms',
    'image': 'assets/images/dumbell biceps.jpeg',
  },
  {
    'name': 'Pec Deck Fly',
    'category': 'Chest',
    'image': 'assets/images/pec dec fly image.jpeg',
  },
  {
    'name': 'Dumbbell Shoulder Press',
    'category': 'Shoulder',
    'image': 'assets/images/Dumbell Shoulder Press.jpeg',
  },
  {
    'name': 'Leg Press',
    'category': 'Legs',
    'image': 'assets/images/leg press.jpeg',
  },
  {
    'name': 'Lateral Raise',
    'category': 'Shoulder',
    'image': 'assets/images/Lateral Rise.jpeg', 
  },
  {
    'name': 'Barbell Squat',
    'category': 'Legs',
    'image': 'assets/images/free barbell squat.jpeg',
  },
];

  @override
  Widget build(BuildContext context) {

    final filteredExercises = exercises.where((exercise) {
      final matchesCategory =
          selectedCategory == 'All' ||
          exercise['category'] == selectedCategory;

      final matchesSearch = exercise['name']!
          .toLowerCase()
          .contains(searchController.text.toLowerCase());

      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text(
          'Workout Library',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Column(
        children: [

          // Search Field
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: searchController,
              style: TextStyle(color: AppColors.textPrimary),
              onChanged: (value) {
                setState(() {});
              },
              decoration: InputDecoration(
                hintText: 'Search Exercises.....',
                hintStyle: const TextStyle(color: Colors.white54),
                prefixIcon: const Icon(
                  Icons.search,
                  color: Colors.white,
                ),
                filled: true,
                fillColor: AppColors.card,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // Category Filters
          SizedBox(
            height: 48,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: categories.length,
              itemBuilder: (context, index) {

                final category = categories[index];
                final isSelected =
                    selectedCategory == category;

                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: isSelected,
                    selectedColor: AppColors.primary,
                    backgroundColor: AppColors.card,
                    labelStyle: TextStyle(
                      color: isSelected
                          ? Colors.black
                          : AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                    onSelected: (_) {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 16),

          // Exercise List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filteredExercises.length,
              itemBuilder: (context, index) {

                final exercise = filteredExercises[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Row(
                    children: [

                      // Exercise Image Placeholder
                     ClipRRect(
  borderRadius: BorderRadius.circular(14),
  child: Image.asset(
    exercise['image'] ?? '',
    height: 100,
    width: 105,
    fit: BoxFit.cover,
    errorBuilder: (context, error, stackTrace) {
      return Container(
        height: 100,
        width: 105,
        color: AppColors.background,
        child: const Icon(
          Icons.fitness_center,
          color: Colors.lightGreenAccent,
          size: 35,
        ),
      );
    },
  ),
),

                      const SizedBox(width: 16),

                      // Exercise Information
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [

                            Text(
                              exercise['name']!,
                              style: TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 8),

                            Text(
                              exercise['category']!,
                              style: const TextStyle(
                                color: Colors.white54,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}