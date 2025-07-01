import 'package:convex_bottom_bar/convex_bottom_bar.dart';
import 'package:flutter/material.dart';

import '../base/constants/app_colors.dart';
import '../features/chat/chat_main_page.dart';
import '../features/history/presentation/history_page.dart';
import '../features/home/presentation/home_page.dart';
import '../features/settings/presentation/settings_page.dart';
import '../features/sos_functioanlity/sos_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;
  int tabIndex = 0;

  final List<Widget> screens = [
    const HomePage(),       // index 0
    HistoryPage(),          // index 1
    const ChatMainPage(),   // index 2
    const SettingsScreen(),   // index 3
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[selectedIndex],
      bottomNavigationBar: ConvexAppBar(
        style: TabStyle.fixedCircle,
        curveSize: 130,
        top: -40,
        height: 65,
        backgroundColor: Colors.white,
        activeColor: AppColors.primaryColor,
        color: AppColors.greyTextColor,
        initialActiveIndex: tabIndex,
        onTap: (int i) {
          if (i == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SosScreen(), // Navigate to SosScreen
              ),
            );
            // SOS tapped
            // showDialog(
            //   context: context,
            //   builder: (_) => AlertDialog(
            //     title: const Text("SOS"),
            //     content: const Text("SOS action triggered."),
            //     actions: [
            //       TextButton(
            //         onPressed: () => Navigator.of(context).pop(),
            //         child: const Text("OK"),
            //       ),
            //     ],
            //   ),
            // );
          } else {
            setState(() {
              tabIndex = i;
              selectedIndex = i < 2 ? i : i - 1;
            });
          }
        },
        items: [
          TabItem(
            icon: Image.asset(
              "assets/home_icon.png",
              color: tabIndex == 0
                  ? AppColors.primaryColor
                  : AppColors.greyTextColor,
            ),
          ),
          TabItem(
            icon: Icon(
              Icons.history,
              size: 30,
              color: tabIndex == 1
                  ? AppColors.primaryColor
                  : AppColors.greyTextColor,
            ),
          ),
          TabItem(
            icon: Container(
              height: 65,
              width: 65,
              decoration: const BoxDecoration(
                color: AppColors.sosColor,
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Text(
                  "SOS",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ),
          TabItem(
            icon: Image.asset(
              "assets/msg_icon.png",
              color: tabIndex == 3
                  ? AppColors.primaryColor
                  : AppColors.greyTextColor,
              width: 28,
            ),
          ),
          TabItem(
            icon: Image.asset(
              "assets/setting_icon.png",
              color: tabIndex == 4
                  ? AppColors.primaryColor
                  : AppColors.greyTextColor,
              width: 28,
            ),
          ),
        ],
      ),
    );
  }
}
