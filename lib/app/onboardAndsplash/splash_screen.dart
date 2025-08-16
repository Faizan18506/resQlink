import 'dart:async';
import 'package:flutter/material.dart';

import '../../features/user/presentation/login/email_page.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Optional: Delay to navigate to HomeScreen
    Timer(Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Top gradient
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 180, // Adjust as needed
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFFFF4040), // Strong red
                    Colors.white,      // Fade to white
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),

          // Center logo & text
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  'assets/images/splash_img.png',
                  width: 250,
                  height: 250,
                ),
                SizedBox(height: 20),
                // Image.asset(
                //   'assets/splash_text.png',
                //   width: 150,
                // ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Example home screen
