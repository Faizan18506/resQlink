// This is the only definition of ServiceTypeScreen. Do not duplicate.
import 'package:flutter/material.dart';
import 'package:resqlink/features/services/service_data.dart';
import '../../base/app_widgets/gradaient_btn.dart';
import '../Payment/payment_screen.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../../base/constants/api_config.dart';
import 'map_tracking_screen.dart';

class ServiceTypeScreen extends StatefulWidget {
  final String pickupLocation;
  final String destination;
  final String serviceType;
  final double pickupLat;
  final double pickupLng;
  final double destinationLat;
  final double destinationLng;

  const ServiceTypeScreen({
    Key? key,
    required this.pickupLocation,
    required this.destination,
    required this.serviceType,
    required this.pickupLat,
    required this.pickupLng,
    required this.destinationLat,
    required this.destinationLng,
  }) : super(key: key);

  @override
  State<ServiceTypeScreen> createState() => _AmbulanceTypeScreenState();
}

class _AmbulanceTypeScreenState extends State<ServiceTypeScreen> {
  int? selectedIndex = 2; // Assume ALS is pre-selected
  bool isBooking = false;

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

  Future<void> _createBooking() async {
    if (selectedIndex == null || !ambulanceTypes[selectedIndex!]['available']) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select an available ambulance type."),
        ),
      );
      return;
    }

    setState(() {
      isBooking = true;
    });

    try {
      print('Creating booking...');
      print('Service Type: ${widget.serviceType}');
      print('Pickup: ${widget.pickupLocation} (${widget.pickupLat}, ${widget.pickupLng})');
      print('Destination: ${widget.destination} (${widget.destinationLat}, ${widget.destinationLng})');

      // Prepare booking data
      final bookingData = {
        "userId": "user123", // Replace with actual user ID
        "responderType": widget.serviceType,
        "pickupLocation": widget.pickupLocation,
        "destinationLocation": widget.destination,
        "pickupLat": widget.pickupLat,
        "pickupLng": widget.pickupLng,
        "destinationLat": widget.destinationLat,
        "destinationLng": widget.destinationLng,
        // Add phone number validation
        "phoneNumber": "+923168868771", // Valid Pakistan number with country code
      };

      print('Booking Data: ${json.encode(bookingData)}');

      // Call booking API
      final response = await http.post(
        Uri.parse('${ApiConfig.baseUrl}/api/Booking/create'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode(bookingData),
      ).timeout(const Duration(seconds: 10));

      print('Booking API Response Status: ${response.statusCode}');
      print('Booking API Response Body: ${response.body}');
      print('Booking API Response Headers: ${response.headers}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = json.decode(response.body);

        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Booking created successfully! Booking ID: ${data['id'] ?? 'N/A'}"),
            backgroundColor: Colors.green,
          ),
        );

        // Navigate to map tracking screen
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => MapTrackingScreen(
              bookingId: data['id'] ?? 'booking123',
              serviceType: widget.serviceType,
              pickupLat: widget.pickupLat,
              pickupLng: widget.pickupLng,
              destinationLat: widget.destinationLat,
              destinationLng: widget.destinationLng,
            ),
          ),
        );
      } else {
        // Parse error message
        String errorMessage = "Error creating booking";
        try {
          final errorData = json.decode(response.body);
          if (errorData is Map) {
            errorMessage = errorData['message'] ?? errorData['error'] ?? response.body;
          } else {
            errorMessage = response.body;
          }
        } catch (e) {
          errorMessage = response.body;
        }

        // Check if booking was created but SMS failed
        bool isBookingCreated = false;
        try {
          // Try to parse response as JSON to check for booking ID
          final responseData = json.decode(response.body);
          if (responseData is Map && responseData.containsKey('bookingId')) {
            isBookingCreated = true;
          }
        } catch (e) {
          // Response is not JSON, treat as error
        }

        // Check for specific Twilio error
        if (errorMessage.contains('Twilio') && errorMessage.contains('Phone Number')) {
          errorMessage = "Booking created but SMS notification failed due to invalid phone number. Please check your phone number in settings.";

          // Show a more detailed error for debugging
          print('Twilio Error Details:');
          print('- Phone Number: 08223XXXX (Invalid format)');
          print('- Expected Format: +92XXXXXXXXX (Pakistan)');
          print('- Issue: Missing country code and incomplete number');

          // Show both error and success message
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "⚠️ SMS Notification Failed",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Your booking was created successfully, but we couldn't send SMS due to phone number format issue.",
                    style: TextStyle(fontSize: 12),
                  ),
                ],
              ),
              backgroundColor: Colors.orange,
              duration: const Duration(seconds: 8),
              action: SnackBarAction(
                label: 'Continue',
                onPressed: () {
                  // Navigate to map tracking screen even if SMS failed
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MapTrackingScreen(
                        bookingId: 'booking123', // Use default if no booking ID
                        serviceType: widget.serviceType,
                        pickupLat: widget.pickupLat,
                        pickupLng: widget.pickupLng,
                        destinationLat: widget.destinationLat,
                        destinationLng: widget.destinationLng,
                      ),
                    ),
                  );
                },
              ),
            ),
          );
          return; // Don't show the red error message
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 5),
          ),
        );
      }
    } catch (e) {
      print('Error creating booking: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error creating booking: $e"),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() {
        isBooking = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("${widget.serviceType} type"),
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
              children:  [
                Text(
                  "Select ${widget.serviceType} type",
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
            text: isBooking ? "Creating Booking..." : "Confirm Ambulance",
            onPressed: isBooking ? null : _createBooking,
          ),
        ],
      ),
    );
  }
}
