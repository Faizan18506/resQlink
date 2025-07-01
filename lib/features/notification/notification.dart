import 'package:flutter/material.dart';
import 'package:resqlink/base/app_widgets/app_bar_widget.dart';
import 'package:timeline_tile/timeline_tile.dart';


class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      appBar: AppBarWidget(
        title: 'Notification',
        onBack: () => Navigator.of(context).pop(),
      ),


      // appBar: AppBar(
      //   backgroundColor: Colors.transparent,
      //   elevation: 0,
      //   leading: const BackButton(color: Colors.black),
      //   title: const Text(
      //     'Notification',
      //     style: TextStyle(color: Color(0xFF6D1818), fontWeight: FontWeight.bold),
      //   ),
      //   centerTitle: true,
      // ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            '14 Apr, 2025',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          NotificationCard(expanded: true),
          const SizedBox(height: 16),
          NotificationCard(expanded: false),
        ],
      ),
    );
  }
}

class NotificationCard extends StatelessWidget {
  final bool expanded;

  const NotificationCard({super.key, required this.expanded});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: ExpansionTile(
        initiallyExpanded: expanded,
        tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        childrenPadding: const EdgeInsets.only(bottom: 12),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
              ShaderMask(
                  shaderCallback: (Rect bounds) {
                    return const LinearGradient(
                      colors: [Color(0xFFD32F2F), Color(0xFF6D1818)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ).createShader(bounds);
                  },
                  child: const Icon(Icons.notifications, color: Colors.white),
                ),
                const SizedBox(width: 10),
                const Text(
                  "Security Emergency",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const Text("10:41:25 AM",
                style: TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
        children: expanded
            ? [
          _buildTimelineTile("Fayyaz responded"),
          _buildTimelineTile("Monitoring Agent Responded"),
          _buildTimelineTile("Medical Emergency Closed", isLast: true),
        ]
            : [],
      ),
    );
  }

  Widget _buildTimelineTile(String text, {bool isLast = false}) {
    return TimelineTile(
      isFirst: false,
      isLast: isLast,
      indicatorStyle: IndicatorStyle(
        width: 15,
        color: const Color(0xFF6D1818), // Use solid color for the indicator
      ),
      beforeLineStyle: const LineStyle(
        thickness: 2,
        color: Color(0xFF6D1818), // Use solid color for the line
      ),
      endChild: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            Text(text, style: const TextStyle(fontSize: 14)),
            const Spacer(),
            const Text(
              "10:41:25 AM",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
