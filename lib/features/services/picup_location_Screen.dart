import 'package:flutter/material.dart';
import '../../base/app_widgets/gradaient_btn.dart';
import 'destination_screen.dart';
 // Import the button widget

class PickupLocationPage extends StatelessWidget {
  const PickupLocationPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pick-up Location'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Enter pick-up location',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                filled: true,
                fillColor: Colors.grey[200],
              ),
            ),
          ),

          // My current location
          ListTile(
            leading: const Icon(Icons.my_location),
            title: const Text("My current location"),
            onTap: () {
              // Add current location logic here
            },
          ),

          // Map image
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  'assets/location_map.png', // replace with your asset path
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
            ),
          ),

          // Confirm Button
          ConfirmPickupButton(
            text:  'Confirm Pick-up location',
           onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const DestinationScreen(pickupLocation: '',),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
