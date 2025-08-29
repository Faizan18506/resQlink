import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../../base/app_widgets/gradaient_btn.dart';
import '../../base/constants/api_config.dart';
import 'destination_screen.dart';

class PickupLocationPage extends StatefulWidget {
  final String serviceType;

  const PickupLocationPage({
    Key? key,
    required this.serviceType,
  }) : super(key: key);

  @override
  State<PickupLocationPage> createState() => _PickupLocationPageState();
}

class _PickupLocationPageState extends State<PickupLocationPage> {
  final TextEditingController _locationController = TextEditingController();
  final FocusNode _locationFocusNode = FocusNode();

  String? selectedLocation;
  double? selectedLatitude;
  double? selectedLongitude;
  bool isLoading = false;
  bool isSearching = false;

  List<Map<String, dynamic>> locationSuggestions = [];
  Position? currentPosition;
  
  // Map related variables
  GoogleMapController? _mapController;
  Set<Marker> _markers = {};
  LatLng? _currentLatLng;
  LatLng? _selectedLatLng;
  bool _isMapReady = false;

  // Default camera position (will be updated with current location)
  static const CameraPosition _defaultCameraPosition = CameraPosition(
    target: LatLng(37.7749, -122.4194), // Default to San Francisco
    zoom: 15.0,
  );

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  @override
  void dispose() {
    _locationController.dispose();
    _locationFocusNode.dispose();
    _mapController?.dispose();
    super.dispose();
  }

  Future<void> _getCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        _showToast('Location services are disabled');
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          _showToast('Location permissions are denied');
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        _showToast('Location permissions are permanently denied');
        return;
      }

      setState(() {
        isLoading = true;
      });

      currentPosition = await Geolocator.getCurrentPosition();

      if (currentPosition != null) {
        _currentLatLng = LatLng(
          currentPosition!.latitude,
          currentPosition!.longitude,
        );

        // Update map camera to current location
        if (_mapController != null && _isMapReady) {
          await _mapController!.animateCamera(
            CameraUpdate.newCameraPosition(
              CameraPosition(
                target: _currentLatLng!,
                zoom: 15.0,
              ),
            ),
          );
        }

        // Add current location marker
        _addCurrentLocationMarker();

        List<Placemark> placemarks = await placemarkFromCoordinates(
          currentPosition!.latitude,
          currentPosition!.longitude,
        );

        if (placemarks.isNotEmpty) {
          Placemark place = placemarks[0];
          String address = '${place.street}, ${place.locality}, ${place.administrativeArea}';
          _locationController.text = address;
          selectedLocation = address;
          selectedLatitude = currentPosition!.latitude;
          selectedLongitude = currentPosition!.longitude;
          _selectedLatLng = _currentLatLng;
        }
      }
    } catch (e) {
      print('Error getting current location: $e');
      _showToast('Error getting current location');
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  void _addCurrentLocationMarker() {
    if (_currentLatLng != null) {
      setState(() {
        _markers.clear();
        _markers.add(
          Marker(
            markerId: const MarkerId('current_location'),
            position: _currentLatLng!,
            infoWindow: const InfoWindow(
              title: 'Current Location',
              snippet: 'Your current location',
            ),
            icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
          ),
        );
      });
    }
  }

  void _addSelectedLocationMarker(LatLng position) {
    setState(() {
      _markers.removeWhere((marker) => marker.markerId.value == 'selected_location');
      _markers.add(
        Marker(
          markerId: const MarkerId('selected_location'),
          position: position,
          infoWindow: const InfoWindow(
            title: 'Selected Pickup Location',
            snippet: 'Tap to confirm this location',
          ),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        ),
      );
    });
  }

  Future<void> _onMapTap(LatLng position) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        String address = '${place.street}, ${place.locality}, ${place.administrativeArea}';
        
        setState(() {
          selectedLocation = address;
          selectedLatitude = position.latitude;
          selectedLongitude = position.longitude;
          _selectedLatLng = position;
          _locationController.text = address;
        });

        _addSelectedLocationMarker(position);
        _showToast('Location selected: $address');
      }
    } catch (e) {
      print('Error getting address for selected location: $e');
      _showToast('Error getting address for selected location');
    }
  }

  Future<void> _searchLocations(String query) async {
    if (query.isEmpty) {
      setState(() {
        locationSuggestions = [];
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
        locationSuggestions = suggestions;
        isSearching = false;
      });
    } catch (e) {
      print('Error searching locations: $e');
      setState(() {
        locationSuggestions = [];
        isSearching = false;
      });
    }
  }

  Future<void> _checkAvailability() async {
    if (selectedLatitude == null || selectedLongitude == null) {
      _showToast('Please select a location first');
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      print('Checking availability for service type: ${widget.serviceType}');
      print('Latitude: $selectedLatitude, Longitude: $selectedLongitude');

      // Try different service type formats
      String serviceTypeFormatted = widget.serviceType.toLowerCase().replaceAll(' ', '_');
      print('Formatted service type: $serviceTypeFormatted');

      // Try different radiuses if no responders found
      List<int> radiuses = [5, 10, 20, 50]; // km

      for (int radius in radiuses) {
        print('Trying radius: ${radius}km');

        // API call to check availability
        final response = await http.get(
          Uri.parse('${ApiConfig.baseUrl}/api/Booking/available/$serviceTypeFormatted?lat=$selectedLatitude&lng=$selectedLongitude&radius=$radius'),
        ).timeout(const Duration(seconds: 10));

        print('API Response Status: ${response.statusCode}');
        print('API Response Body: ${response.body}');
        print('Full API URL: ${ApiConfig.baseUrl}/api/Booking/available/$serviceTypeFormatted?lat=$selectedLatitude&lng=$selectedLongitude&radius=$radius');

        if (response.statusCode == 200) {
          final data = json.decode(response.body);

          // Handle both array and object responses
          bool isAvailable = false;
          if (data is List) {
            // API returned an array of responders
            isAvailable = data.isNotEmpty;
            print('Found ${data.length} responders');
          } else if (data is Map) {
            // API returned an object with available property
            isAvailable = data['available'] ?? false;
          }

          if (isAvailable) {
            print('Found responders within ${radius}km');
            // Navigate to destination screen
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DestinationScreen(
                  pickupLocation: selectedLocation ?? '',
                  serviceType: widget.serviceType,
                  pickupLat: selectedLatitude!,
                  pickupLng: selectedLongitude!,
                ),
              ),
            );
            return; // Exit the loop
          }
        }
      }

      // If we reach here, no responders found in any radius
      _showToast('No ${widget.serviceType} available within 50km');

    } catch (e) {
      print('Error checking availability: $e');
      if (e.toString().contains('TimeoutException')) {
        _showToast('Request timeout. Please check your connection and try again.');
      } else {
        _showToast('Error checking availability. Please try again.');
      }
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  void _showToast(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _selectLocation(Map<String, dynamic> location) {
    setState(() {
      selectedLocation = location['address'];
      selectedLatitude = location['latitude'];
      selectedLongitude = location['longitude'];
      _locationController.text = location['address'];
      _selectedLatLng = LatLng(location['latitude'], location['longitude']);
      locationSuggestions = [];
    });
    
    // Update map to show selected location
    if (_mapController != null && _isMapReady) {
      _mapController!.animateCamera(
        CameraUpdate.newLatLng(_selectedLatLng!),
      );
    }
    
    _addSelectedLocationMarker(_selectedLatLng!);
    _locationFocusNode.unfocus();
  }

  void _onMapCreated(GoogleMapController controller) {
    _mapController = controller;
    setState(() {
      _isMapReady = true;
    });
    
    // If we already have current location, focus on it
    if (_currentLatLng != null) {
      controller.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: _currentLatLng!,
            zoom: 15.0,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.serviceType} - Pick-up Location'),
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
              controller: _locationController,
              focusNode: _locationFocusNode,
              decoration: InputDecoration(
                hintText: 'Enter pick-up location',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: isSearching
                    ? const Padding(
                  padding: EdgeInsets.all(12.0),
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                filled: true,
                fillColor: Colors.grey[200],
              ),
              onChanged: (value) {
                if (value.isNotEmpty) {
                  _searchLocations(value);
                } else {
                  setState(() {
                    locationSuggestions = [];
                  });
                }
              },
            ),
          ),

          // My current location
          ListTile(
            leading: isLoading
                ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
                : const Icon(Icons.my_location),
            title: const Text("My current location"),
            onTap: isLoading ? null : _getCurrentLocation,
          ),

          // Location suggestions
          if (locationSuggestions.isNotEmpty)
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
                itemCount: locationSuggestions.length,
                itemBuilder: (context, index) {
                  final suggestion = locationSuggestions[index];
                  return ListTile(
                    leading: const Icon(Icons.location_on),
                    title: Text(suggestion['address']),
                    onTap: () => _selectLocation(suggestion),
                  );
                },
              ),
            ),

          // Interactive Google Map
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: GoogleMap(
                  onMapCreated: _onMapCreated,
                  initialCameraPosition: _defaultCameraPosition,
                  markers: _markers,
                  onTap: _onMapTap,
                  myLocationEnabled: true,
                  myLocationButtonEnabled: false,
                  zoomControlsEnabled: false,
                  mapToolbarEnabled: false,
                  compassEnabled: true,
                  mapType: MapType.normal,
                ),
              ),
            ),
          ),

          // Confirm Button
          ConfirmPickupButton(
            text: isLoading ? 'Checking Availability...' : 'Confirm Pick-up location',
            onPressed: isLoading ? null : _checkAvailability,
          ),
        ],
      ),
    );
  }
}
