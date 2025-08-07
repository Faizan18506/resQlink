import 'package:flutter/material.dart';
import 'package:resqlink/features/services/service_type.dart';
import '../../base/app_widgets/gradaient_btn.dart';
import 'package:resqlink/features/services/service_data.dart';

class DestinationScreen extends StatelessWidget {
  final String pickupLocation;
  const DestinationScreen({Key? key, required this.pickupLocation, required String serviceType}) : super(key: key);

  final List<Map<String, String>> nearbyPlaces = const [
    {
      'name': 'Apollo Backyard',
      'address': '154/11, Bannerghatta Main Road, Opposite IIM-B, Bengaluru, Karnataka 560076',
    },
    {
      'name': 'Fortis Junkyard',
      'address': '14, Cunningham Road, Vasanth Nagar, Bengaluru, Karnataka 560052',
    },
    {
      'name': 'Narayana Workshop',
      'address': '258/A, Bommasandra Industrial Area, Anekal Taluk, Hosur Road, Bengaluru, Karnataka 560099',
    },
    {
      'name': 'Columbia Car Repairing',
      'address': '26/4, Brigade Gateway, Beside Metro Station, Malleswaram West, Bengaluru, Karnataka 5600',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Destination'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
        leading: const BackButton(color: Colors.black),
      ),
      body: Column(
        children: [
          // Input fields
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.black12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Row(
                    children: const [
                      Icon(Icons.location_pin),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          "123, 4th Main Road, Indiranagar, Bangalore",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 24),
                  Row(
                    children: const [
                      Icon(Icons.edit_location_alt_outlined),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          "Enter destination adress", // Note: Correct spelling should be "address"
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Title
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Near by hospitals",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
          ),

          // Nearby hospital list
          Expanded(
            child: ListView.builder(
              itemCount: nearbyPlaces.length,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemBuilder: (context, index) {
                final place = nearbyPlaces[index];
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.location_on, color: Colors.grey),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                place['name'] ?? '',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                place['address'] ?? '',
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Confirm Button
          ConfirmPickupButton(
            text: "Confirm Destination",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ServiceTypeScreen(
                    pickupLocation: pickupLocation,
                    destination: 'Selected Destination', // Replace with actual value
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
