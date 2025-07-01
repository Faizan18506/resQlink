import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../../app/main_screen.dart';

class BookingConfirmedScreen extends StatelessWidget {
  final String iconPath = 'assets/sucess_icon.png'; // your uploaded icon
  final String paymentMethod = "Google pay";
  final String date = "26 Dec 2024";
  final String customerName = "Moren sen";
  final String ambulanceDetail = "Advance Life Support";
  final String totalAmount = "Rs 4500";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 40),

            // ✅ Success Icon without decoration
            Center(
              child: Image.asset(
                iconPath,
                height: 120,
                width: 120,
              ),
            ),

            SizedBox(height: 16),
            Text(
              "Your booking is confirmed",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text("we've got you covered", style: TextStyle(color: Colors.grey)),
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                children: [
                  _buildRow("Payment Method:", paymentMethod),
                  _buildRow("Date", date),
                  _buildRow("Customer name", customerName),
                  _buildRow("Ambulance Detail", ambulanceDetail),
                  Divider(height: 32),
                  _buildRow("Total", totalAmount, isBold: true),
                ],
              ),
            ),
            Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () { Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MainScreen(), // Replace `MainScreen` with your main screen widget
                        ),
                      );},
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Color(0xFFD32F2F)),
                        padding: EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text("Back to Home", style: TextStyle(color: Color(0xFF6D1818))),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Share.share(
                          'track now: https://example.com\n Customer Detail',
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        backgroundColor: null,
                        elevation: 0,
                      ).copyWith(
                        backgroundColor: MaterialStateProperty.resolveWith(
                              (states) => null,
                        ),
                        foregroundColor: MaterialStateProperty.all(Colors.white),
                      ),
                      child: Ink(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFF6D1818), Color(0xFFD32F2F)],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Container(
                          alignment: Alignment.center,
                          child: Text("Track Now"),
                          padding: EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          Expanded(child: Text(label, style: TextStyle(color: Colors.black87))),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
