import 'package:flutter/material.dart';
import 'package:convex_bottom_bar/convex_bottom_bar.dart';



class VideoCallScreen extends StatelessWidget {
  const VideoCallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          SizedBox.expand(
            child: Image.asset(
              'assets/call_bg.png',
              fit: BoxFit.cover,
            ),
          ),

          // Top section
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const BackButton(color: Colors.black),
                  const Text(
                    'Emergency',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Row(
                    children: [
                      _circleButton(Icons.videocam),
                      const SizedBox(width: 8),
                      _circleButton(Icons.mic),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Profile Card
          Align(
            alignment: Alignment.bottomLeft,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 130, left: 16),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      'assets/call_user.png',
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Text(
                      'Fayyaz Khan',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      // Convex Bottom Bar
      bottomNavigationBar: ConvexAppBar(
        style: TabStyle.reactCircle,
        backgroundColor: Colors.white,
        activeColor: Colors.red,
        color: Colors.grey[700],
        items: const [
          TabItem(icon: Icons.mic_off, title: 'Mute'),
          TabItem(icon: Icons.call_end, title: 'End'),
          TabItem(icon: Icons.volume_up, title: 'Speaker'),
        ],
        initialActiveIndex: 1,
        onTap: (int index) {
          // Handle action here if needed
        },
      ),
    );
  }

  Widget _circleButton(IconData icon) {
    return CircleAvatar(
      backgroundColor: Colors.white,
      child: Icon(icon, color: Colors.black),
    );
  }
}
