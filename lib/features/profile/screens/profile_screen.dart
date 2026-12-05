import 'package:flutter/material.dart';
import 'edit_profile_screen.dart';
import 'fitness_goal_screen.dart';
import 'settings_screen.dart';

class ProfileScreen extends StatefulWidget {
  ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String userName = "Your Name";
  String fitnessGoal = "Fitness Enthusiast";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
  backgroundColor: const Color(0xFF0B1020),

  appBar: AppBar(
    backgroundColor: const Color(0xFF0B1020),
    elevation: 0,
    title: const Text(
      'Profile',
      style: TextStyle(
        color: Colors.white,
        fontSize: 28,
        fontWeight: FontWeight.bold,
      ),
    ),
    actions: [
      IconButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder:(context)=>
          SettingsScreen()));
          // Settings action can be added later
        },
        icon: const Icon(
          Icons.settings,
          color: Color(0xFFA8FF4A),
          size: 28,
        ),
      ),
    ],
  ),


              

            body: SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
              Container(
                width: 140,
                height: 140,

                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFA8FF4A), width: 3),
                ),

                child: Icon(Icons.person, color: Colors.white, size: 90),
              ),

              SizedBox(height: 20),

              Text(
                userName,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 8),

              Text(
                fitnessGoal,
                style: TextStyle(color: Color(0xFF929DB0), fontSize: 15),
              ),

              SizedBox(height: 20),

              SizedBox(
                width: 210,
                height: 55,

                child: ElevatedButton(
                  onPressed: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EditProfileScreen(),
                      ),
                    );

                    if (result != null) {
                      setState(() {
                        userName = result['name'];
                        fitnessGoal = result['goal'];
                      });
                    }
                  },
                  child: Text(
                    'Edit Profile',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              SizedBox(height: 35),

              Text(
                'Workout Preferences',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 15),
              InkWell(
                onTap: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FitnessGoalScreen(),
                    ),
                  );

                  if (result != null) {
                    setState(() {
                      fitnessGoal = result;
                    });
                  }
                },

                child: Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1D293E),
                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: Row(
                    children: [
                      const Icon(
                        Icons.fitness_center,
                        color: Color(0xFFA8FF4A),
                        size: 25,
                      ),

                      SizedBox(width: 15),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Fitness Goal',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 5),

                            Text(
                              'Manage your workout goal',
                              style: TextStyle(
                                color: Color(0xFF929DB0),
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.white,
                        size: 16,
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 35),

              Text(
                'Account Settings',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 15),

              preferenceCard(
                Icons.notifications,
                'Notifications',
                'Manage your notifications',
              ),

              SizedBox(height: 12),

              preferenceCard(
                Icons.lock,
                'Privacy',
                'Manage your privacy settings',
              ),

              SizedBox(height: 12),

              preferenceCard(
                Icons.help_outline,
                'Help & Support',
                'Get help with the app',
              ),

              SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text('Logout')));
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.redAccent,
                    side: BorderSide(color: Colors.redAccent),
                  ),
                  child: Text('Logout'),
                ),
              ),

              SizedBox(height: 20),])
            ))
    );
          
      
      
    
  }
}

Widget preferenceCard(IconData icon, String title, String subtitle) {
  return Container(
    padding: EdgeInsets.all(18),

    decoration: BoxDecoration(
      color: Color(0xFF1D293E),
      borderRadius: BorderRadius.circular(15),
    ),

    child: Row(
      children: [
        Icon(icon, color: Color(0xFFA8FF4A), size: 25),

        const SizedBox(width: 15),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 5),

              Text(
                subtitle,
                style: TextStyle(color: Color(0xFF929DB0), fontSize: 13),
              ),
            ],
          ),
        ),

        Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
      ],
    ),
  );
}
