import 'package:flutter/material.dart';
import 'profile_card.dart'; // Import the Profile Card file

void main() {
  runApp(const ProfileCardApp());
}

class ProfileCardApp extends StatelessWidget {
  const ProfileCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile Card App',
      home: ProfileScreen(), // Load the ProfileScreen from the other file
    );
  }
}
