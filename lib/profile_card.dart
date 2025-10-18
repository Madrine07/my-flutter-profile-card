import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // To open URLs
import 'package:font_awesome_flutter/font_awesome_flutter.dart';


class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  //method to launch URLs safely
  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Top AppBar
      appBar: AppBar(
        title: const Text('Profile Card'),
        centerTitle: true,
        backgroundColor: Colors.cyan,
        elevation: 4,
      ),

      // Body section with gradient background
      body: SingleChildScrollView(
        // Prevents overflow by allowing vertical scrolling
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
              // Profile card container
              child: Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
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

                    // Job title
                    const Text(
                      'Flutter Developer and A computer Science Student',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Divider line
                    Divider(
                      color: Colors.cyan.shade300,
                      thickness: 1,
                      indent: 40,
                      endIndent: 40,
                    ),
                    const SizedBox(height: 20),

                    // Contact info cards
                    _buildContactCard(Icons.phone, '+256 760 956767'),
                    const SizedBox(height: 10),
                    _buildContactCard(Icons.email, 'denladunamis@gmail.com'),
                    const SizedBox(height: 20),

                    // socials
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                            icon: const FaIcon(FontAwesomeIcons.xTwitter, 
                                color: Colors.black),
                              onPressed: () {
                                 _launchUrl(
                                     'https://x.com/dunamis25172?t=Qwa9oWlWkikfGR1jEBPTDw&s=09');
                                    },
                                  ),
                        const SizedBox(width: 20),
                        IconButton(
                          icon: const Icon(FontAwesomeIcons.github,
                              color: Colors.cyan, size: 28),
                          onPressed: () {
                            _launchUrl(
                                'https://github.com/Madrine07');
                          },
                        ),
                        const SizedBox(width: 20),
                        IconButton(
                          icon: const Icon(Icons.work,
                              color: Colors.cyan, size: 28),
                          onPressed: () {
                            _launchUrl(
                                'https://www.linkedin.com/in/madrine-denla-nansimbi-7192132b9/');
                          },
                        ),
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

  //widget to create nice contact cards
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
