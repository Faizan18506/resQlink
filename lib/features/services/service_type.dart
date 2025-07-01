// This is the only definition of ServiceTypeScreen. Do not duplicate.
import 'package:flutter/material.dart';
import 'package:resqlink/features/services/service_data.dart';
import '../../base/app_widgets/gradaient_btn.dart';
import '../Payment/payment_screen.dart';
// Reuse gradient button

class ServiceTypeScreen extends StatefulWidget {
  final String pickupLocation;
  final String destination;
  const ServiceTypeScreen({Key? key, required this.pickupLocation, required this.destination}) : super(key: key);

  @override
  State<ServiceTypeScreen> createState() => _AmbulanceTypeScreenState();
}

class _AmbulanceTypeScreenState extends State<ServiceTypeScreen> {
  int? selectedIndex = 2; // Assume ALS is pre-selected

  final List<Map<String, dynamic>> ambulanceTypes = [
    {
      'title': 'Patient Transfer',
      'price': 1000,
      'available': false,
    },
    {
      'title': 'Basic Life Support (BLS)',
      'price': 2500,
      'available': true,
    },
    {
      'title': 'Advance Life Support (ALS)',
      'price': 4500,
      'available': true,
    },
    {
      'title': 'Dead Body Transfer',
      'price': 1500,
      'available': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ambulance type"),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
        leading: const BackButton(color: Colors.black),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Source & Destination Info Box
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black12),
                borderRadius: BorderRadius.circular(12),
                color: Colors.white,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.location_pin),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          widget.pickupLocation,
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 24),
                  Row(
                    children: [
                      const Icon(Icons.local_hospital),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          widget.destination,
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Section Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "Select Ambulance type",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text(
                  "(25.05 km)",
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // Ambulance Type List
          Expanded(
            child: ListView.builder(
              itemCount: ambulanceTypes.length,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemBuilder: (context, index) {
                final item = ambulanceTypes[index];
                final isSelected = selectedIndex == index;

                return GestureDetector(
                  onTap: item['available']
                      ? () {
                    setState(() {
                      selectedIndex = index;
                    });
                  }
                      : null,
                  child: Card(
                    elevation: 2,
                    color: isSelected
                        ? const Color(0xFFF2DDDD) // Light red background
                        : Colors.white,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 14.0, horizontal: 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.local_shipping),
                              const SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item['title'],
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    item['available']
                                        ? 'Available'
                                        : 'Not available',
                                    style: TextStyle(
                                      color: item['available']
                                          ? Colors.green
                                          : Colors.grey,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Text(
                            "Rs ${item['price']}",
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Confirm Button
          ConfirmPickupButton(
            text: "Confirm Ambulance",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PaymentScreen(),
                ),
              );
              if (selectedIndex != null &&
                  ambulanceTypes[selectedIndex!]['available']) {
                // Handle confirmation
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                        "Ambulance selected: ${ambulanceTypes[selectedIndex!]['title']}"),
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Please select an available ambulance."),
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
