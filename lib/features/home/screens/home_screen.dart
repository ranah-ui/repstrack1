import 'package:flutter/material.dart';
import 'package:repstrack/features/history/screens/history_screen.dart';
import 'package:repstrack/features/profile/screens/profile_screen.dart';
import '../widgets/weekly_progress.dart';
import '../widgets/today_workout_card.dart';
import '../widgets/workout_activity_card.dart';
import 'package:repstrack/features/workouts/screens/workout_library_screen.dart';
import 'package:repstrack/features/profile/screens/profile_screen.dart';



class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {


  static const Color backgroundColor = Color(0xFF0B1020);
  static const Color cardColor = Color(0xFF1D293E);
  static const Color primaryColor = Color(0xFFA8FF4A);
  static const Color secondaryText = Color(0xFF929DB0);

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      body: IndexedStack(
        index: selectedIndex,
       
       children: [
        SafeArea(
        child: SingleChildScrollView(
          padding:  EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

            
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        "Good Morning",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 8),

                      Text(
                        "Ready to crush your goals?",
                        style: TextStyle(
                          color: secondaryText,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),

                  // PROFILE ICON
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: cardColor,
                    child: const Icon(
                      Icons.person,
                      color: primaryColor,
                      size: 28,
                    ),
                  ),
                ],
              ),

               SizedBox(height: 25),
                WeeklyProgressCard(),

               SizedBox(height: 25,),
               Text("TODAY'S WORKOUT",
               style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold
               ),),
               SizedBox(height: 16,),
               TodayWorkoutCard(),

               SizedBox(height: 16,),
              
              WorkoutActivityCard()
              

            ],
          ),
        ),
      ),
      WorkoutLibraryScreen(),
      HistoryScreen(),
      ProfileScreen()
     
       ]),

    
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: cardColor,
        currentIndex: selectedIndex,
        selectedItemColor: primaryColor,
        unselectedItemColor: secondaryText,
        type: BottomNavigationBarType.fixed,

        onTap: (index){
          setState(() {
            selectedIndex=index;
          });
        },
        items:  [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.fitness_center),
            label: "Workouts",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: "History",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}