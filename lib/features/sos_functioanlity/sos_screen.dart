import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:resqlink/features/services/service_data.dart';

import '../../base/constants/app_colors.dart';
import '../services/services_screen.dart';

// ServiceData map (copy from home_page.dart)
final Map<String, ServiceData> serviceDataMap = {
  "Medical": ServiceData(
    title: "Medical",
    carouselImages: [
      "assets/medical_frame.png",
      "assets/medical2.png",
      "assets/medical_frame.png",
      "assets/medical2.png",
    ],
    content: "Private Ambulance\nCALL-18008908208",
    cards: [
      ServiceCardData(
        icon: Icons.local_taxi,
        title: "ResQ–Cab",
        description: "For patients who are stable but need transport to a hospital or clinic.",
      ),
      ServiceCardData(
        icon: Icons.directions_car,
        title: "ResQ–Ride",
        description: "For patients who need faster transport, like wheelchair users or those with mobility.",
      ),
      ServiceCardData(
        icon: Icons.local_hospital,
        title: "Ambulance",
        description: "For serious medical emergencies",
      ),
    ],
  ),
  "Fire": ServiceData(
    title: "Fire",
    carouselImages: [
      "assets/fire_truck.png",
      "assets/fire.png",
      "assets/fire_truck.png",
      "assets/fire.png",
    ],
    content: "Fire Brigade\nCALL-18008908209",
    cards: [
      ServiceCardData(
        icon: Icons.fire_truck,
        title: "Fire Truck",
        description: "For fire emergencies requiring a fire truck.",
      ),
      ServiceCardData(
        icon: Icons.local_fire_department,
        title: "Fire Response",
        description: "For rapid fire response and rescue.",
      ),
      ServiceCardData(
        icon: Icons.warning,
        title: "Evacuation",
        description: "For evacuation and safety assistance.",
      ),
    ],
  ),
  "Security": ServiceData(
    title: "Security",
    carouselImages: [
      "assets/security.png",
      "assets/robbery.png",
      "assets/security.png",
      "assets/assault.png",
    ],
    content: "Security Services\nCALL-18008908210",
    cards: [
      ServiceCardData(
        icon: Icons.security,
        title: "Security Guard",
        description: "For personal and property protection.",
      ),
      ServiceCardData(
        icon: Icons.shield,
        title: "Patrol",
        description: "For area patrol and monitoring.",
      ),
      ServiceCardData(
        icon: Icons.report,
        title: "Incident Report",
        description: "For reporting security incidents.",
      ),
    ],
  ),
  "Towing": ServiceData(
    title: "Towing",
    carouselImages: [
      "assets/towing.png",
      "assets/accident_icon.png",
      "assets/towing.png",
      "assets/otherss.png",
    ],
    content: "Towing Services\nCALL-18008908211",
    cards: [
      ServiceCardData(
        icon: Icons.local_shipping,
        title: "Tow Truck",
        description: "For vehicle breakdowns and accidents.",
      ),
      ServiceCardData(
        icon: Icons.car_repair,
        title: "Roadside Assistance",
        description: "For minor repairs and help on the road.",
      ),
      ServiceCardData(
        icon: Icons.build,
        title: "Workshop",
        description: "For vehicle repair and maintenance.",
      ),
    ],
  ),
};

class SosScreen extends StatefulWidget {
    final bool showBottomSheet; // Flag to control bottom sheet visibility

    const SosScreen({Key? key, this.showBottomSheet = true}) : super(key: key);

    @override
    _SosScreenState createState() => _SosScreenState();
  }

  class _SosScreenState extends State<SosScreen> {
    late GoogleMapController mapController;
    LatLng _initialPosition = LatLng(33.6844, 73.0479); // Default to Islamabad

    @override
    void initState() {
      super.initState();
      _getCurrentLocation();
    }

    void _getCurrentLocation() async {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return;

      LocationPermission permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return;

      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      setState(() {
        _initialPosition = LatLng(position.latitude, position.longitude);
      });
    }

    void _onMapCreated(GoogleMapController controller) {
      mapController = controller;
    }

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        body: Stack(
          children: [
            /// MAP BACKGROUND
            GoogleMap(
              onMapCreated: _onMapCreated,
              initialCameraPosition: CameraPosition(
                target: _initialPosition,
                zoom: 15,
              ),
              myLocationEnabled: true,
              myLocationButtonEnabled: true,
            ),

            /// CONDITIONAL BOTTOM SHEET
            if (widget.showBottomSheet)
              DraggableScrollableSheet(
                initialChildSize: 0.35,
                minChildSize: 0.2,
                maxChildSize: 0.6,
                builder: (context, scrollController) {
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                      boxShadow: [BoxShadow(blurRadius: 10, color: Colors.black26)],
                    ),
                    child: ListView(
                      controller: scrollController,
                      padding: const EdgeInsets.all(16),
                      children: [
                        Center(child: Container(height: 5, width: 50, color: Colors.grey[300])),
                        SizedBox(height: 16),
                        _jobCards(context, [
                          {"title": "Medical", "icon": "assets/medical2.png"},
                          {"title": "Fire", "icon": "assets/fire_truck.png"},
                          {"title": "Security", "icon": "assets/security.png"},
                          {"title": "Towing", "icon": "assets/towing.png"},
                        ]),
                        SizedBox(height: 24),
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Color(0xFFF1EEF4), // Background color for Cancel button
                                  borderRadius: BorderRadius.circular(8), // Match button shape
                                ),
                                child: ElevatedButton(
                                  onPressed: () => Navigator.pop(context),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent, // Make button background transparent
                                    shadowColor: Colors.transparent, // Remove shadow
                                  ),
                                  child: Text("Cancel", style: TextStyle(color: Colors.black)), // Text color
                                ),
                              ),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [Color(0xFF6D1818), Color(0xFFD32F2F)],
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                  ),
                                  borderRadius: BorderRadius.circular(8), // Match button shape
                                ),
                                child: ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent, // Make button background transparent
                                    shadowColor: Colors.transparent, // Remove shadow
                                  ),
                                  child: Text("BOOK"),
                                ),
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  );
                },
              ),
          ],
        ),
      );
    }
  }

  Widget _sosOption(String label, IconData icon) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: Colors.red.shade100,
          child: Icon(icon, color: Colors.red),
        ),
        SizedBox(height: 8),
        Text(label),
      ],
    );
  }

Widget _jobCards(BuildContext context, List<Map<String, String>> gridItems) {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 30).w,
    width: double.infinity,
    padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(36),
      color: AppColors.whiteColor,
    ),
    child: MediaQuery(
      data: MediaQueryData(),
      child: GridView.builder(
        itemCount: gridItems.length,
        shrinkWrap: true,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 2.4,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (BuildContext context, int index) {
          final item = gridItems[index];
          return GestureDetector(
            onTap: () {
              final title = item["title"]!;
              final data = serviceDataMap[title] ?? serviceDataMap["Medical"]!;
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ServiceScreen(
                    serviceData: data,
                  ),
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: AppColors.bodyColor,
              ),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 6.h),
                    height: 40.h,
                    width: 40.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: AppColors.whiteColor,
                    ),
                    child: Image.asset(item["icon"]!),
                  ),
                  SizedBox(width: 6.w),
                  Expanded(
                    child: Text(
                      item["title"]!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    ),
  );
}