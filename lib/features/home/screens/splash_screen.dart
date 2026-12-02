import 'package:flutter/material.dart';
import 'package:repstrack/core/constants/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import 'package:repstrack/features/home/screens/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
  super.initState();

  Future.delayed(const Duration(seconds: 3), () {
    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const HomeScreen(),
      ),
    );
  });
} 
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
       child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset("assets/images/repstrack_logo.png",
           width: 150,
          
           fit: BoxFit.contain,),
           SizedBox(height: 8,),

          Text("REPSTRACK",
          style: TextStyle(color: Colors.white,
          fontSize: 28,
          fontWeight: FontWeight.bold),),

          SizedBox(height: 4,),
          Text("Built in Every Rep",
          style: TextStyle(
            color: Colors.white70,
            fontSize: 14
          ),)
        ],
       ),
      ),

      
    );
  }
}