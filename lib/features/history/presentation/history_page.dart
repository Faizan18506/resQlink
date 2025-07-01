import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:resqlink/features/history/presentation/bottom_sheet.dart';
import 'package:resqlink/features/services/service_data.dart';
import 'package:resqlink/features/services/services_screen.dart';

import 'booking_model.dart';
import 'rebook_page.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Booking history", style: TextStyle(color: Colors.black)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Emergency Rides Booking",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: bookings.length,
                itemBuilder: (context, index) {
                  return BookingCard(item: bookings[index]);
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}

class BookingCard extends StatelessWidget {
  final BookingItem item;

  const BookingCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => EmergencyDetailScreen(
              selectedType: item.title,
              allBookings: bookings, // Pass the list of bookings
            ),
          ),
        );
      },
      child: Card(
        color: Colors.white,
        margin: const EdgeInsets.symmetric(vertical: 8),
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Image.asset(item.iconPath, height: 40, width: 40),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(item.name),
                    Text("${item.date} • ${item.time}",
                        style: const TextStyle(color: Colors.grey)),
                    const SizedBox(height: 4),
                    Text("₹${item.price}/-", style: const TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 18),
                      Text(item.rating.toString(),
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton.icon(
                    onPressed: () {
                      showTransportOptionsSheet(context, item.title);
                    },
                    icon: const Icon(Icons.replay, color: Colors.white),
                    label: const Text("Rebook", style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF7B1515),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
// bottom_sheet.dart
void showTransportOptionsSheet(BuildContext context, String bookingType) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => TransportOptionsSheet(bookingType: bookingType),
  );
}

class TransportOptionsSheet extends StatelessWidget {
  final String bookingType;

  const TransportOptionsSheet({super.key, required this.bookingType});

 @override
  Widget build(BuildContext context) {
    final options = _getOptionsForType(bookingType);

    if (options.isEmpty) {
      return const Center(
        child: Text("No options available."),
      );
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (options.length == 1)
            OptionCard(
              iconPath: options[0]['icon']!,
              title: options[0]['title']!,
              description: options[0]['description']!,
              imagePaths: _getImagePathsForType(bookingType),
            )
          else
            Column(
              children: [
                Row(
                  children: [
                    Expanded(child: OptionCard(
                      iconPath: options[0]['icon']!,
                      title: options[0]['title']!,
                      description: options[0]['description']!,
                      imagePaths: _getImagePathsForType(bookingType),
                    )),
                    const SizedBox(width: 12),
                    Expanded(child: OptionCard(
                      iconPath: options[1]['icon']!,
                      title: options[1]['title']!,
                      description: options[1]['description']!,
                      imagePaths: _getImagePathsForType(bookingType),
                    )),
                  ],
                ),
                const SizedBox(height: 16),
                OptionCard(
                  iconPath: options[2]['icon']!,
                  title: options[2]['title']!,
                  description: options[2]['description']!,
                  imagePaths: _getImagePathsForType(bookingType),
                ),
              ],
            ),
        ],
      ),
    );
  }

  List<String> _getImagePathsForType(String type) {
    final lowerType = type.toLowerCase();
    if (lowerType.contains("medical")) {
      return [
        'assets/medical_frame.png',
        'assets/medical_frame.png',
      ];
    } else if (lowerType.contains("security")) {
      return [
        'assets/security_m.png',
        'assets/security_m.png',
      ];
    } else if (lowerType.contains("tow")) {
      return [
        'assets/towtruck_m.png',
        'assets/towtruck_m.png',
      ];
    } else if (lowerType.contains("fire")) {
      return [
        'assets/firetruck_m.png',
        'assets/firetruck_m.png',
      ];
    } else {
      return [
        'assets/default1.png',
        'assets/default2.png',
      ];
    }
  }

  List<Map<String, String>> _getOptionsForType(String type) {
    final lowerType = type.toLowerCase();
    if (lowerType.contains("medical")) {
      return [
        {
          'icon': 'assets/resq_cab.png',
          'title': 'ResQ-Cab',
          'description': 'For patients who are stable but need transport to a hospital or clinic.',
        },
        {
          'icon': 'assets/resq_ride.png',
          'title': 'ResQ-Ride',
          'description': ' For patients who needdd faster transport, like wheelchair users or those with mobility.',
        },
        {
          'icon': 'assets/ambulance_bottomsheet.png',
          'title': 'Ambulance',
          'description': 'For serious medical emergencies',
        },
      ];
    } else if (lowerType.contains("security")) {
      return  [
        {
          'icon': 'assets/policeman.png',
          'title': 'Security',
          'description': 'For patients who are stableeeee but need transport to a hospital or clinic.',
        },
        // {
        //   'icon': 'assets/resq_ride.png',
        //   'title': 'ResQ-Ride',
        //   'description': ' For patients who need faster transport, like wheelchair users or those with mobility.',
        // },
        // {
        //   'icon': 'assets/ambulance_bottomsheet.png',
        //   'title': 'Ambulance',
        //   'description': 'For serious medical emergencies',
        // },
      ];
    }
    else if (lowerType.contains("tow")) {
      return  [
        {
          'icon': 'assets/tow-truck-s.png',
          'title': 'Tow truck',
          'description': '',
        },
        {
          'icon': 'assets/flatbed_s.png',
          'title': 'Flatbed Tow',
          'description': '',
        },
        {
          'icon': 'assets/mechanic_s.png',
          'title': 'Standby Mechanic Nearby',
          'description': '',
        },
      ];
    }

    else if (lowerType.contains("fire")) {
      return  [
        {
          'icon': 'assets/firetruck_s.png',
          'title': 'Fire Truck',
          'description': '⁠Location of near by fire truck and estimated arrive truck possible charge.',
        },
        // {
        //   'icon': 'assets/flatbed_s.png',
        //   'title': 'Flatbed Tow',
        //   'description': '',
        // },
        // {
        //   'icon': 'assets/mechanic_s.png',
        //   'title': 'Standby Mechanic Nearby',
        //   'description': '',
        // },
      ];
    }
    else {

      return [
        {
          'icon': 'assets/firetruck_s.png',
          'title': 'Fire Truck',
          'description': '⁠Location of near by fire truck and estimated arrive truck possible charge.',
        },
        {
          'icon': 'assets/resq_ride.png',
          'title': 'ResQ-Ride',
          'description': 'Mobility supporttttt for patients.',
        },
        {
          'icon': 'assets/ambulance_bottomsheet.png',
          'title': 'Ambulance',
          'description': 'For serious medical emergencies.',
        },
      ];
    }
  }
}

class OptionCard extends StatelessWidget {
  final String iconPath;
  final String title;
  final String description;
  final List<String> imagePaths;

  const OptionCard({
    super.key,
    required this.iconPath,
    required this.title,
    required this.description,
    required this.imagePaths,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Create a ServiceData object with the required information
        final serviceData = ServiceData(
          title: title,
          carouselImages: [
            iconPath,
            ...imagePaths,

            iconPath,
          ],
          content: description,
          cards: [
            ServiceCardData(icon: Icons.info, title: title, description: description),
            ServiceCardData(icon: Icons.local_hospital, title: 'Hospital', description: 'Nearby hospital services'),
            ServiceCardData(icon: Icons.local_pharmacy, title: 'Pharmacy', description: 'Nearby pharmacy services'),
          ],
        );

        // Navigate to ServiceScreen with the dynamic data
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ServiceScreen(serviceData: serviceData),
          ),
        );
      },
      child: Card(
        color: Colors.white,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Image.asset(iconPath, height: 40, width: 40, fit: BoxFit.contain),
              const SizedBox(height: 12),
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(
                description,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}