import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'booking_model.dart';


class EmergencyDetailScreen extends StatelessWidget {
  final String selectedType;
  final List<BookingItem> allBookings;

  const EmergencyDetailScreen({
    super.key,
    required this.selectedType,
    required this.allBookings,
  });

  @override
  Widget build(BuildContext context) {
    final filtered = allBookings.where((e) => e.title == selectedType).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          filtered.isNotEmpty ? filtered[0].title : selectedType,
          style: const TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        centerTitle: true,
        elevation: 1,
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: filtered.isEmpty
            ? const Center(child: Text("No records found"))
            : Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(filtered[0].title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text("${filtered.length}", style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: filtered.length,
                itemBuilder: (context, index) =>
                    BookingDetailCard(item: filtered[index]),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class BookingDetailCard extends StatelessWidget {
  final BookingItem item;

  const BookingDetailCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Column(
              children: [
                Image.asset(item.iconPath, height: 40, width: 40),
                const SizedBox(height: 4),
                Text(item.title, style: const TextStyle(fontSize: 12))
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(item.name),
                  Text("${item.date}  •  ${item.time}",
                      style: const TextStyle(color: Colors.grey)),
                  const SizedBox(height: 4),
                  Text("₹${item.price}", style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF7B1515),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text("booked", style: TextStyle(color: Colors.white)),
            )
          ],
        ),
      ),
    );
  }
}
