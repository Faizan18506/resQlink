import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../../Payment/add_payment_method.dart';
import '../../history/presentation/history_page.dart';
import 'Edit_profile.dart';
import 'medical_history.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        elevation: 1,
        backgroundColor: Colors.white,
        title: const Text(
          "Profile",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),

          // Profile Image & Name Section
          Column(
            children: [
              CircleAvatar(
                radius: 45,
                backgroundColor: Colors.red,
                child: CircleAvatar(
                  radius: 42,
                  backgroundImage: AssetImage("assets/profile_emg.png"), // Replace with your image
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                "Safarniyas Reddy",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                "32 Years | Bangalore",
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 12),
            ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 110, vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                  backgroundColor: Colors.transparent, // Set transparent to use gradient
                  shadowColor: Colors.transparent, // Remove shadow
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => EditProfileScreen(), // Replace with your screen
                    ),
                  );
                },
                child: Ink(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF6D1818), Color(0xFFD32F2F)],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Container(
                    alignment: Alignment.center,
                    constraints: const BoxConstraints(minWidth: 100, minHeight: 40), // Adjust size
                    child: const Text(
                      "Edit Profile",
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          // Options List
          Expanded(
            child: ListView(
              children: [
                ProfileListTile(
                  icon: Icons.history,
                  title: "Booking History",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HistoryPage(), // Replace with your screen
                      ),
                    );
                  },
                ),
                ProfileListTile(
                  icon: Icons.credit_card,
                  title: "Manage Payment methods",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PaymentMethod(), // Replace with your screen
                      ),
                    );
                  },
                ),
               ProfileListTile(
                  icon: Icons.group_add,
                  title: "Invite friends",
                  onTap: () {
                    Share.share(
                      'Join me on this amazing app! Download it now: https://example.com',
                    );
                  },
                ),
                const ProfileListTile(
                  icon: Icons.support_agent,
                  title: "Help / Support",
                ),
                // ProfileListTile(
                //   icon: Icons.settings,
                //   title: "Settings",
                //
                // ),
                ProfileListTile(
                  icon: Icons.medical_services,
                  title: "Medical History",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MedicalHistoryScreen(), // Replace with your screen
                      ),
                    );
                  },
                ),
                ProfileListTile(
                  icon: Icons.logout,
                  title: "Log out",
                  onTap: () => _showLogoutSheet(context),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class ProfileListTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback? onTap; // Callback for tap action

  const ProfileListTile({
    super.key,
    required this.icon,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.black),
      title: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap, // Trigger the callback when tapped
    );
  }
}
void _showLogoutSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    backgroundColor: Colors.white,
    isScrollControlled: true,
    builder: (_) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Top image/avatar/icon
           // Top image/avatar/icon
            Image.asset(
              'assets/logout_icon.png', // <- your own image here
              height: 38,
              width: 38,

            ),
            SizedBox(height: 16),
            Text(
              "Logout",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "Are you sure you want to logout?",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),
            SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color(0xFFF1EEF4), // Background color for Cancel button
                      borderRadius: BorderRadius.circular(8), // Match button shape
                    ),
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent, // Make button background transparent
                        shadowColor: Colors.transparent, // Remove shadow
                      ),
                      child: Text("Cancel", style: TextStyle(color: Colors.black)), // Text color
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child:Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF6D1818), Color(0xFFD32F2F)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      borderRadius: BorderRadius.circular(8), // Match button shape
                    ),
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent, // Make button background transparent
                        shadowColor: Colors.transparent, // Remove shadow
                      ),
                      child: Text("Logout"),
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      );
    },
  );
}
