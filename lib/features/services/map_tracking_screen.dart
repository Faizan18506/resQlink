import 'dart:math';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../../base/constants/api_config.dart';

class MapTrackingScreen extends StatefulWidget {
  final String bookingId;
  final String serviceType;
  final double pickupLat;
  final double pickupLng;
  final double destinationLat;
  final double destinationLng;

  const MapTrackingScreen({
    Key? key,
    required this.bookingId,
    required this.serviceType,
    required this.pickupLat,
    required this.pickupLng,
    required this.destinationLat,
    required this.destinationLng,
  }) : super(key: key);

  @override
  State<MapTrackingScreen> createState() => _MapTrackingScreenState();
}

class _MapTrackingScreenState extends State<MapTrackingScreen> {
  GoogleMapController? _mapController;
  Set<Marker> _markers = {};
  Set<Polyline> _polylines = {};
  Position? _userLocation;
  Map<String, dynamic>? _responderData;
  bool isLoading = true;
  bool isTracking = true;
  bool isMapReady = false;

  // Colors for different elements
  static const Color userMarkerColor = Colors.blue;
  static const Color responderMarkerColor = Colors.red;
  static const Color polylineColor = Colors.green;

  @override
  void initState() {
    super.initState();
    _initializeMapAsync();
  }

  @override
  void dispose() {
    _mapController?.dispose();
    super.dispose();
  }

  Future<void> _initializeMapAsync() async {
    try {
      print('Starting map initialization...');

      // Step 1: Get user's current location
      print('Getting user location...');
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      setState(() {
        _userLocation = position;
      });
      print('User location obtained: ${position.latitude}, ${position.longitude}');

      // Step 2: Get responder data
      print('Getting responder data...');
      await _getResponderData();

      // Step 3: Create map elements
      print('Creating map elements...');
      _createMapElements();

      // Step 4: Mark as ready and fit bounds
      setState(() {
        isLoading = false;
      });

      // Step 5: Start tracking
      _startTracking();

      print('Map initialization completed successfully');
    } catch (e) {
      print('Error initializing map: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _getResponderData() async {
    try {
      // Call API to get responder data for this booking
      final response = await http.get(
        Uri.parse('${ApiConfig.baseUrl}/api/Booking/${widget.bookingId}/responder'),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          _responderData = data;
        });
        print('Responder data loaded from API');
      } else {
        // If API fails, create mock responder data
        _createMockResponderData();
        print('Using mock responder data');
      }
    } catch (e) {
      print('Error getting responder data: $e');
      _createMockResponderData();
      print('Using mock responder data due to error');
    }
  }

  void _createMockResponderData() {
    // Create mock responder data for demonstration
    setState(() {
      _responderData = {
        'id': 'responder123',
        'name': 'Asad',
        'phone': '+923168868771',
        'vehicleNumber': 'DED-123',
        'latitude': widget.pickupLat + 0.001, // Slightly offset from pickup
        'longitude': widget.pickupLng + 0.001,
        'status': 'en_route',
        'estimatedArrival': '5 minutes',
      };
    });
  }

  void _createMapElements() {
    _markers.clear();
    _polylines.clear();

    // Add user marker
    if (_userLocation != null) {
      _markers.add(
        Marker(
          markerId: const MarkerId('user'),
          position: LatLng(_userLocation!.latitude, _userLocation!.longitude),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
          infoWindow: const InfoWindow(
            title: 'Your Location',
            snippet: 'Pickup point',
          ),
        ),
      );
      print('User marker created at: ${_userLocation!.latitude}, ${_userLocation!.longitude}');
    }

    // Add responder marker
    if (_responderData != null) {
      _markers.add(
        Marker(
          markerId: const MarkerId('responder'),
          position: LatLng(
            _responderData!['latitude'].toDouble(),
            _responderData!['longitude'].toDouble(),
          ),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
          infoWindow: InfoWindow(
            title: '${_responderData!['name']}',
            snippet: 'Vehicle: ${_responderData!['vehicleNumber']}',
          ),
        ),
      );
      print('Responder marker created at: ${_responderData!['latitude']}, ${_responderData!['longitude']}');
    }

    // Create polyline between user and responder
    if (_userLocation != null && _responderData != null) {
      _polylines.add(
        Polyline(
          polylineId: const PolylineId('route'),
          points: [
            LatLng(_userLocation!.latitude, _userLocation!.longitude),
            LatLng(
              _responderData!['latitude'].toDouble(),
              _responderData!['longitude'].toDouble(),
            ),
          ],
          color: polylineColor,
          width: 4,
        ),
      );
      print('Polyline created between user and responder');
    }

    setState(() {});
  }

  void _onMapCreated(GoogleMapController controller) {
    print('Map controller created');
    _mapController = controller;
    setState(() {
      isMapReady = true;
    });

    // Wait a bit for map to fully load, then fit bounds
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted && isMapReady) {
        _fitBounds();
      }
    });
  }

  void _fitBounds() {
    if (_mapController != null && _markers.isNotEmpty) {
      print('Fitting bounds to show all markers');

      double minLat = double.infinity;
      double maxLat = -double.infinity;
      double minLng = double.infinity;
      double maxLng = -double.infinity;

      for (Marker marker in _markers) {
        minLat = min(minLat, marker.position.latitude);
        maxLat = max(maxLat, marker.position.latitude);
        minLng = min(minLng, marker.position.longitude);
        maxLng = max(maxLng, marker.position.longitude);
      }

      _mapController!.animateCamera(
        CameraUpdate.newLatLngBounds(
          LatLngBounds(
            southwest: LatLng(minLat - 0.001, minLng - 0.001),
            northeast: LatLng(maxLat + 0.001, maxLng + 0.001),
          ),
          50, // padding
        ),
      );
      print('Camera animation completed');
    } else {
      print('Cannot fit bounds: mapController=${_mapController != null}, markers=${_markers.length}');
    }
  }

  void _startTracking() {
    print('Starting tracking updates');
    // Update responder location every 10 seconds
    Future.delayed(const Duration(seconds: 10), () {
      if (isTracking && mounted) {
        _updateResponderLocation();
        _startTracking(); // Recursive call for continuous tracking
      }
    });
  }

  Future<void> _updateResponderLocation() async {
    try {
      // Simulate responder movement (in real app, this would be API call)
      if (_responderData != null) {
        setState(() {
          // Move responder closer to user (simulate movement)
          double currentLat = _responderData!['latitude'].toDouble();
          double currentLng = _responderData!['longitude'].toDouble();
          double userLat = _userLocation?.latitude ?? currentLat;
          double userLng = _userLocation?.longitude ?? currentLng;

          // Move 10% closer to user
          double newLat = currentLat + (userLat - currentLat) * 0.1;
          double newLng = currentLng + (userLng - currentLng) * 0.1;

          _responderData!['latitude'] = newLat;
          _responderData!['longitude'] = newLng;
        });

        _createMapElements();
        print('Responder location updated');
      }
    } catch (e) {
      print('Error updating responder location: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.serviceType} Tracking'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
        actions: [
          IconButton(
            icon: Icon(isTracking ? Icons.pause : Icons.play_arrow),
            onPressed: () {
              setState(() {
                isTracking = !isTracking;
              });
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          // Map
          GoogleMap(
            onMapCreated: _onMapCreated,
            initialCameraPosition: CameraPosition(
              target: LatLng(widget.pickupLat, widget.pickupLng),
              zoom: 15,
            ),
            markers: _markers,
            polylines: _polylines,
            myLocationEnabled: true,
            myLocationButtonEnabled: true,
            zoomControlsEnabled: false,
            mapToolbarEnabled: false,
            compassEnabled: true,
            onCameraMove: (position) {
              // Optional: Log camera movements for debugging
              print('Camera moved to: ${position.target}');
            },
          ),

          // Loading indicator
          if (isLoading)
            Container(
              color: Colors.black54,
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(
                      color: Colors.white,
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Loading map...',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // Responder info card
          if (!isLoading && _responderData != null)
            Positioned(
              top: 16,
              left: 16,
              right: 16,
              child: Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.local_shipping, color: Colors.red),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _responderData!['name'],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  'Vehicle: ${_responderData!['vehicleNumber']}',
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.green,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Text(
                              'EN ROUTE',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.access_time, size: 16, color: Colors.grey),
                          const SizedBox(width: 4),
                          Text(
                            'ETA: ${_responderData!['estimatedArrival']}',
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 14,
                            ),
                          ),
                          const Spacer(),
                          IconButton(
                            icon: const Icon(Icons.phone, color: Colors.green),
                            onPressed: () {
                              // Handle call responder
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Calling ${_responderData!['name']}...'),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

          // Legend
          Positioned(
            bottom: 16,
            left: 16,
            child: Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: const BoxDecoration(
                            color: userMarkerColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text('Your Location', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: const BoxDecoration(
                            color: responderMarkerColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text('Responder', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Container(
                          width: 12,
                          height: 2,
                          color: polylineColor,
                        ),
                        const SizedBox(width: 8),
                        const Text('Route', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
