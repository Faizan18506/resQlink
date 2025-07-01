// import 'package:flutter/material.dart';
//
//
//   void _showLogoutSheet(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//       ),
//       backgroundColor: Colors.white,
//       isScrollControlled: true,
//       builder: (_) {
//         return Padding(
//           padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               // Top image/avatar/icon
//               CircleAvatar(
//                 radius: 30,
//                 backgroundColor: Colors.red.shade100,
//                 child: Image.asset(
//                   'assets/logout_icon.png', // <- your own image here
//                   height: 28,
//                   width: 28,
//                   color: Colors.red,
//                 ),
//               ),
//               SizedBox(height: 16),
//               Text(
//                 "Logout",
//                 style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//               ),
//               SizedBox(height: 8),
//               Text(
//                 "Are you sure you want to logout?",
//                 textAlign: TextAlign.center,
//                 style: TextStyle(fontSize: 14, color: Colors.black54),
//               ),
//               SizedBox(height: 24),
//               Row(
//                 children: [
//                   Expanded(
//                     child: OutlinedButton(
//                       style: OutlinedButton.styleFrom(
//                         foregroundColor: Colors.red,
//                         side: BorderSide(color: Colors.red),
//                         padding: EdgeInsets.symmetric(vertical: 14),
//                       ),
//                       onPressed: () {
//                         // Handle actual logout logic
//                         Navigator.pop(context); // Close sheet
//                       },
//                       child: Text("Logout"),
//                     ),
//                   ),
//                   SizedBox(width: 12),
//                   Expanded(
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         padding: EdgeInsets.symmetric(vertical: 14),
//                         backgroundColor: Colors.red,
//                       ),
//                       onPressed: () {
//                         Navigator.pop(context); // Just close the sheet
//                       },
//                       child: Text("Cancel"),
//                     ),
//                   ),
//                 ],
//               )
//             ],
//           ),
//         );
//       },
//     );
//   }
