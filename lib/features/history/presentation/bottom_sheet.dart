import 'package:flutter/material.dart';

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

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(child: OptionCard(
                iconPath: options[0]['icon']!,
                title: options[0]['title']!,
                description: options[0]['description']!,
              )),
              const SizedBox(width: 12),
              Expanded(child: OptionCard(
                iconPath: options[1]['icon']!,
                title: options[1]['title']!,
                description: options[1]['description']!,
              )),
            ],
          ),
          const SizedBox(height: 16),
          OptionCard(
            iconPath: options[2]['icon']!,
            title: options[2]['title']!,
            description: options[2]['description']!,
          ),
        ],
      ),
    );
  }

  List<Map<String, String>> _getOptionsForType(String type) {
    if (type.toLowerCase().contains("emergency")) {
      return [
        {
          'icon': 'assets/tow-truck-s.png',
          'title': 'Emergency Cab',
          'description': 'Fast cab for critical patients needing urgent care.',
        },
        {
          'icon': 'assets/resq_cab.png',
          'title': 'Emergency Ride',
          'description': 'Ride with support for stretchers or assistants.',
        },
        {
          'icon': 'assets/resq_cab.png',
          'title': 'Ambulance',
          'description': 'For serious medical emergencies.',
        },
      ];
    } else if (type.toLowerCase().contains("wheelchair")) {
      return [
        {
          'icon': 'assets/mechanic_s.png',
          'title': 'Wheelchair Van',
          'description': 'Specially equipped for wheelchairs.',
        },
        {
          'icon': 'assets/mechanic_s.png',
          'title': 'Assist Ride',
          'description': 'Driver assistance included.',
        },
        {
          'icon': 'assets/mechanic_s.png',
          'title': 'Ambulance',
          'description': 'For emergencies with mobility aid.',
        },
      ];
    } else {
      return [
        {
          'icon': 'assets/resq_cab.png',
          'title': 'ResQ-Cab',
          'description': 'Stable patients going to hospital or clinic.',
        },
        {
          'icon': 'assets/resq_ride.png',
          'title': 'ResQ-Ride',
          'description': 'Mobility support for patients.',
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

  const OptionCard({
    super.key,
    required this.iconPath,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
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
    );
  }
}
