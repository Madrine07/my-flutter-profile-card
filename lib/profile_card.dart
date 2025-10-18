import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar with cyan theme
      appBar: AppBar(
        title: const Text('Profile Card'),
        centerTitle: true,
        backgroundColor: Colors.cyan,
        elevation: 4,
      ),

      // Body with gradient cyan background
      body: SingleChildScrollView( // 
        child: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.cyan, Colors.cyanAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              // Card container
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2), 
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                width: 320,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center, 
                  children: [
                    // Profile Image
                    const CircleAvatar(
                      radius: 60,
                      backgroundImage: AssetImage('assets/images/madrine.jpeg'),
                    ),
                    const SizedBox(height: 20),

                    // Name
                    const Text(
                      'Nansimbi Madrine Denla',
                      textAlign: TextAlign.center, 
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.cyan,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 5),

                    // Title
                    const Text(
                      'Flutter Developer',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Divider
                    Divider(
                      color: Colors.cyan.shade300,
                      thickness: 1,
                      indent: 40,
                      endIndent: 40,
                    ),
                    const SizedBox(height: 20),

                    // Contact Info Cards
                    _buildContactCard(Icons.phone, '+256 760 956767'),
                    const SizedBox(height: 10),
                    _buildContactCard(Icons.email, 'denladunamis@gmail.com'),

                    const SizedBox(height: 20),

                    // Social Icons Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.facebook, color: Colors.cyan, size: 28),
                        SizedBox(width: 20),
                        Icon(Icons.camera_alt, color: Colors.cyan, size: 28),
                        SizedBox(width: 20),
                        Icon(Icons.work, color: Colors.cyan, size: 28),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Helper method to create rounded contact cards
  static Widget _buildContactCard(IconData icon, String text) {
    return Card(
      elevation: 4,
      shadowColor: Colors.cyanAccent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: Icon(icon, color: Colors.cyan),
        title: Text(
          text,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
