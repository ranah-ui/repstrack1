import 'package:flutter/material.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {

  final TextEditingController nameController =
      TextEditingController();

  final TextEditingController goalController =
      TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    goalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1020),

      appBar: AppBar(
        title: const Text('Edit Profile'),
        backgroundColor: const Color(0xFF0B1020),
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(
              'Your Name',
              style: TextStyle(color: Colors.white),
            ),

             SizedBox(height: 10),

            TextField(
              controller: nameController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                hintText: 'Enter your name',
                hintStyle: TextStyle(color: Colors.grey),
                filled: true,
                fillColor: Color(0xFF1D293E),
                border: OutlineInputBorder(),
              ),
            ),

          SizedBox(height: 20),

             Text(
              'Fitness Goal',
              style: TextStyle(color: Colors.white),
            ),

           SizedBox(height: 10),

            TextField(
              controller: goalController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                hintText: 'Enter your fitness goal',
                hintStyle: TextStyle(color: Colors.grey),
                filled: true,
                fillColor: Color(0xFF1D293E),
                border: OutlineInputBorder(),
              ),
            ),

           SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton(
                onPressed: () {
                  
                
  Navigator.pop(context, {
    'name': nameController.text,
    'goal': goalController.text,
  });
},

                child:  Text('Save Changes'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}