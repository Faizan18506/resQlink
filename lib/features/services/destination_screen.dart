import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:resqlink/features/services/service_type.dart';
import '../../base/app_widgets/gradaient_btn.dart';
import '../../base/constants/api_config.dart';

class DestinationScreen extends StatefulWidget {
  final String pickupLocation;
  final String serviceType;
  final double pickupLat;
  final double pickupLng;

  const DestinationScreen({
    Key? key,
    required this.pickupLocation,
    required this.serviceType,
    required this.pickupLat,
    required this.pickupLng,
  }) : super(key: key);

  @override
  State<DestinationScreen> createState() => _DestinationScreenState();
}

class _DestinationScreenState extends State<DestinationScreen> {
  final TextEditingController _destinationController = TextEditingController();
  final FocusNode _destinationFocusNode = FocusNode();

  String? selectedDestination;
  double? destinationLat;
  double? destinationLng;
  bool isLoading = false;
  bool isSearching = false;

  List<Map<String, dynamic>> nearbyHospitals = [];
  List<Map<String, dynamic>> destinationSuggestions = [];

  @override
  void initState() {
    super.initState();
    _searchNearbyHospitals();
  }

  @override
  void dispose() {
    _destinationController.dispose();
    _destinationFocusNode.dispose();
    super.dispose();
  }

  Future<void> _searchNearbyHospitals() async {
    setState(() {
      isLoading = true;
    });

    try {
      // Search for hospitals near the pickup location
      List<Location> locations = await locationFromAddress('hospital near ${widget.pickupLocation}');

      List<Map<String, dynamic>> hospitals = [];
      for (Location location in locations.take(5)) {
        List<Placemark> placemarks = await placemarkFromCoordinates(
          location.latitude,
          location.longitude,
        );

        if (placemarks.isNotEmpty) {
          Placemark place = placemarks[0];
          String address = '${place.name ?? place.street}, ${place.locality}, ${place.administrativeArea}';

          // Calculate distance from pickup location
          double distance = Geolocator.distanceBetween(
            widget.pickupLat,
            widget.pickupLng,
            location.latitude,
            location.longitude,
          ) / 1000; // Convert to km

          if (distance <= 1.0) { // Only show hospitals within 1km
            hospitals.add({
              'name': place.name ?? 'Hospital',
              'address': address,
              'latitude': location.latitude,
              'longitude': location.longitude,
              'distance': distance,
            });
          }
        }
      }

      setState(() {
        nearbyHospitals = hospitals;
        isLoading = false;
      });
    } catch (e) {
      print('Error searching hospitals: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _searchDestinations(String query) async {
    if (query.isEmpty) {
      setState(() {
        destinationSuggestions = [];
        isSearching = false;
      });
      return;
    }

    setState(() {
      isSearching = true;
    });

    try {
      List<Location> locations = await locationFromAddress(query);

      List<Map<String, dynamic>> suggestions = [];
      for (Location location in locations.take(5)) {
        List<Placemark> placemarks = await placemarkFromCoordinates(
          location.latitude,
          location.longitude,
        );

        if (placemarks.isNotEmpty) {
          Placemark place = placemarks[0];
          String address = '${place.street}, ${place.locality}, ${place.administrativeArea}';
          suggestions.add({
            'address': address,
            'latitude': location.latitude,
            'longitude': location.longitude,
          });
        }
      }

      setState(() {
        destinationSuggestions = suggestions;
        isSearching = false;
      });
    } catch (e) {
      print('Error searching destinations: $e');
      setState(() {
        destinationSuggestions = [];
        isSearching = false;
      });
    }
  }

  void _selectDestination(Map<String, dynamic> destination) {
    setState(() {
      selectedDestination = destination['address'];
      destinationLat = destination['latitude'];
      destinationLng = destination['longitude'];
      _destinationController.text = destination['address'];
      destinationSuggestions = [];
    });
    _destinationFocusNode.unfocus();
  }

  void _selectHospital(Map<String, dynamic> hospital) {
    setState(() {
      selectedDestination = hospital['address'];
      destinationLat = hospital['latitude'];
      destinationLng = hospital['longitude'];
      _destinationController.text = hospital['address'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.serviceType} - Destination'),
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
                      const Icon(Icons.edit_location_alt_outlined),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: _destinationController,
                          focusNode: _destinationFocusNode,
                          decoration: const InputDecoration(
                            hintText: "Enter destination address",
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.zero,
                          ),
                          onChanged: (value) {
                            if (value.isNotEmpty) {
                              _searchDestinations(value);
                            } else {
                              setState(() {
                                destinationSuggestions = [];
                              });
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Destination suggestions
          if (destinationSuggestions.isNotEmpty)
            Container(
              height: 200,
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    spreadRadius: 1,
                    blurRadius: 3,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ListView.builder(
                itemCount: destinationSuggestions.length,
                itemBuilder: (context, index) {
                  final suggestion = destinationSuggestions[index];
                  return ListTile(
                    leading: const Icon(Icons.location_on),
                    title: Text(suggestion['address']),
                    onTap: () => _selectDestination(suggestion),
                  );
                },
              ),
            ),

          // Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Nearby hospitals (within 1km)",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                if (isLoading)
                  const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
              ],
            ),
          ),

          // Nearby hospital list
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : nearbyHospitals.isEmpty
                ? const Center(
              child: Text(
                'No hospitals found within 1km',
                style: TextStyle(color: Colors.grey),
              ),
            )
                : ListView.builder(
              itemCount: nearbyHospitals.length,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemBuilder: (context, index) {
                final hospital = nearbyHospitals[index];
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: InkWell(
                    onTap: () => _selectHospital(hospital),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.local_hospital, color: Colors.red),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  hospital['name'],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  hospital['address'],
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.black87,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${hospital['distance'].toStringAsFixed(2)} km away',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.green,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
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
            text: "Confirm Destination",
            onPressed: (selectedDestination != null && destinationLat != null && destinationLng != null)
                ? () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ServiceTypeScreen(
                    pickupLocation: widget.pickupLocation,
                    destination: selectedDestination!,
                    serviceType: widget.serviceType,
                    pickupLat: widget.pickupLat,
                    pickupLng: widget.pickupLng,
                    destinationLat: destinationLat!,
                    destinationLng: destinationLng!,
                  ),
                ),
              );
            }
                : null,
          ),
        ],
      ),
    );
  }
}
