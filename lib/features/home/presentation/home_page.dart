import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:resqlink/features/user/presentation/login/email_page.dart';

import '../../../base/constants/app_colors.dart';

import 'package:resqlink/features/services/services_screen.dart';
import 'package:resqlink/features/services/service_data.dart';
import '../../notification/notification.dart';
import '../../sos_functioanlity/sos_screen.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  double _dragPosition = 0;
  bool _isCheckedIn = false;
  final double _thumbSize = 36;
  String _checkInText = "Check in time 1:00";
  String _checkOutText = "Check out time --:--";

  // Service data for each type
  final Map<String, ServiceData> serviceDataMap = {
    "Medical": ServiceData(
      title: "Medical",
      carouselImages: [
        "assets/medical_frame.png",
        "assets/medical_frame.png",
        "assets/medical_frame.png",
        "assets/medical_frame.png",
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
        "assets/firetruck_m.png",
        "assets/firetruck_m.png",
        "assets/firetruck_m.png",
        "assets/firetruck_m.png",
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
        "assets/security_m.png",
        "assets/security_m.png",
        "assets/security_m.png",
        "assets/security_m.png",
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
        "assets/towtruck_m.png",
        "assets/towtruck_m.png",
        "assets/towtruck_m.png",
        "assets/towtruck_m.png",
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
    // Add more as needed for emergency items below
    "Accident": ServiceData(
      title: "Accident",
      carouselImages: [
        "assets/medical_frame.png",
        "assets/medical_frame.png",
        "assets/medical_frame.png",
        "assets/medical_frame.png",
      ],
      content: "Accident Response\nCALL-18008908212",
      cards: [
        ServiceCardData(
          icon: Icons.car_crash,
          title: "Crash Response",
          description: "For immediate accident site response.",
        ),
        ServiceCardData(
          icon: Icons.local_hospital,
          title: "Medical Aid",
          description: "For on-site medical assistance.",
        ),
        ServiceCardData(
          icon: Icons.support_agent,
          title: "Support",
          description: "For post-accident support and help.",
        ),
      ],
    ),
    "PostCare": ServiceData(
      title: "PostCare",
      carouselImages: [
        "assets/postcare_icon.png",
        "assets/medical2.png",
        "assets/postcare_icon.png",
        "assets/medical2.png",
      ],
      content: "PostCare Services\nCALL-18008908213",
      cards: [
        ServiceCardData(
          icon: Icons.healing,
          title: "Wound Care",
          description: "For post-incident wound care.",
        ),
        ServiceCardData(
          icon: Icons.psychology,
          title: "Counseling",
          description: "For trauma and emotional support.",
        ),
        ServiceCardData(
          icon: Icons.home,
          title: "Home Visit",
          description: "For home-based medical care.",
        ),
      ],
    ),
    "Quake": ServiceData(
      title: "Quake",
      carouselImages: [
        "assets/firetruck_m.png",
        "assets/firetruck_m.png",
        "assets/firetruck_m.png",
        "assets/firetruck_m.png",
      ],
      content: "Earthquake Response\nCALL-18008908214",
      cards: [
        ServiceCardData(
          icon: Icons.house_siding,
          title: "Rescue",
          description: "For earthquake rescue operations.",
        ),
        ServiceCardData(
          icon: Icons.engineering,
          title: "Structural Help",
          description: "For building safety and support.",
        ),
        ServiceCardData(
          icon: Icons.volunteer_activism,
          title: "Relief",
          description: "For relief and aid distribution.",
        ),
      ],
    ),
    "Robbery": ServiceData(
      title: "Robbery",
      carouselImages: [
        "assets/security_m.png",
        "assets/security_m.png",
        "assets/security_m.png",
        "assets/security_m.png",
      ],
      content: "Robbery Response\nCALL-18008908215",
      cards: [
        ServiceCardData(
          icon: Icons.local_police,
          title: "Police",
          description: "For police assistance in robbery cases.",
        ),
        ServiceCardData(
          icon: Icons.security,
          title: "Security",
          description: "For security guard support.",
        ),
        ServiceCardData(
          icon: Icons.support_agent,
          title: "Support",
          description: "For victim support and help.",
        ),
      ],
    ),
    "Assault": ServiceData(
      title: "Assault",
      carouselImages: [
        "assets/security_m.png",
        "assets/security_m.png",
        "assets/security_m.png",
        "assets/security_m.png",
      ],
      content: "Assault Response\nCALL-18008908216",
      cards: [
        ServiceCardData(
          icon: Icons.local_police,
          title: "Police",
          description: "For police assistance in assault cases.",
        ),
        ServiceCardData(
          icon: Icons.psychology,
          title: "Counseling",
          description: "For trauma and emotional support.",
        ),
        ServiceCardData(
          icon: Icons.support_agent,
          title: "Support",
          description: "For victim support and help.",
        ),
      ],
    ),
    "Other": ServiceData(
      title: "Other",
      carouselImages: [
        "assets/otherss.png",
        "assets/medical2.png",
        "assets/otherss.png",
        "assets/medical2.png",
      ],
      content: "Other Emergency\nCALL-18008908217",
      cards: [
        ServiceCardData(
          icon: Icons.help,
          title: "General Help",
          description: "For other types of emergencies.",
        ),
        ServiceCardData(
          icon: Icons.support_agent,
          title: "Support",
          description: "For support and assistance.",
        ),
        ServiceCardData(
          icon: Icons.info,
          title: "Info",
          description: "For information and guidance.",
        ),
      ],
    ),
  };

  final List<Map<String, String>> gridItems = [
    {"icon": "assets/medical2.png", "title": "Medical"},
    {"icon": "assets/fire_truck.png", "title": "Fire"},
    {"icon": "assets/security.png", "title": "Security"},
    {"icon": "assets/towing.png", "title": "Towing"},
  ];
  final List<Map<String, dynamic>> emergencyItems = [
    {"icon": "assets/accident_icon.png", "label": "Accident", "selected": true},
    {"icon": "assets/postcare_icon.png", "label": "PostCare", "selected": true},
    {"icon": "assets/fire.png", "label": "Fire", "selected": true},
    {"icon": "assets/medical.png", "label": "Medical", "selected": true},
    {"icon": "assets/quake.png", "label": "Quake", "selected": true},
    {"icon": "assets/robbery.png", "label": "Robbery", "selected": true},
    {"icon": "assets/assault.png", "label": "Assault", "selected": true},
    {"icon": "assets/otherss.png", "label": "Other", "selected": true},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bodyColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 40.h),
            _topAppHeader(),
            SizedBox(height: 28.h),
            _jobCards(context, gridItems,),

            SizedBox(height: 18.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.w),
              child: Container(

                padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 1.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(36.r),
                  color: AppColors.whiteColor,
                ),
                child: GridView.builder(
                  itemCount: emergencyItems.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    childAspectRatio: 0.9,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemBuilder: (context, index) {
                    final item = emergencyItems[index];
                    final isSelected = item["selected"] == true;
                    return InkWell(
                      onTap: () {
                        final label = item["label"] as String;
                        final data = serviceDataMap[label] ?? serviceDataMap["Other"]!;
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ServiceScreen(
                              serviceData: data,
                            ),
                          ),
                        );
                      },
                      child: Column(
                        children: [
                          Container(
                            child: Image.asset(
                              item["icon"],
                              height: 24.h,
                            ),
                          ),
                          SizedBox(height: 5.h),
                          Text(
                            item["label"],
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: isSelected ? Colors.black : Colors.grey,
                              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                )
              ),
            ),
            SizedBox(height: 18.h),

            Container(
              padding: EdgeInsets.only(
                left: 15.w,
                right: 15.w,
                top: 10.h,
                bottom: 20.h,
              ),
              margin: EdgeInsets.symmetric(horizontal: 30.w),
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(36.r),
                color: AppColors.whiteColor,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Current Location",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 17.sp,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => SosScreen(showBottomSheet: false), // Pass flag
                        ),
                      );
                    },
                    child: Container(
                      height: 80.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18.r),
                        color: AppColors.bodyColor,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(18.r),
                        child: Image.asset(
                          "assets/images/map.png",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 25.h),
          ],
        ),
      ),
    );
  }

  Widget _topAppHeader() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 20.h),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(50.r)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _profileWidget(),
              GestureDetector(
                onTap:
                    () =>
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const NotificationPage())),
                child: Image.asset(
                  "assets/notification_icon.png",
                  height: 20.h,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),


        ],
      ),
    );
  }

  Widget _profileWidget() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 45.h,
          width: 45.w,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(12.r)),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: Image.asset("assets/images/profile_img.png"),
          ),
        ),
        SizedBox(width: 10.w),
        Text(
          "Welcome\nFahad Amjad",
          style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  void _handleCheckIn(double maxDrag) {
    setState(() {
      _isCheckedIn = true;
      _dragPosition = maxDrag;
      final now = TimeOfDay.now();
      _checkOutText = "Check out time ${now.format(context)}";
    });
  }

  void _handleCheckOut() {
    setState(() {
      _isCheckedIn = false;
      _dragPosition = 0;
      final now = TimeOfDay.now();
      _checkInText = "Check in time ${now.format(context)}";
    });
  }

  void _resetThumb(double maxDrag) {
    setState(() {
      _dragPosition = _isCheckedIn ? maxDrag : 0;
    });
  }

  _connectedWatchItemWidget({
    required String imageIcon,
    required Color color,
    required String title,
  }) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.h),
          height: 22.h,
          width: 22.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: AppColors.bodyColor,
          ),
          child: SvgPicture.asset(imageIcon),
        ),
        SizedBox(width: 8.w),
        Text(
          title,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.w600,
            fontSize: 13.sp,
          ),
        ),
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
                final data = serviceDataMap[title] ?? serviceDataMap["Other"]!;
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

  void _showEmergencyCheckinDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        return Dialog(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(28.r)),
          insetPadding: EdgeInsets.symmetric(horizontal: 60.w),
          backgroundColor: Colors.white,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 30.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                    "assets/images/emergency_checkin.svg", height: 60.h),
                SizedBox(height: 20.h),
                Text(
                  "Are you safe?\nDo you need assistance?",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontWeight: FontWeight.w700,
                      fontSize: 18.sp,
                      color: Colors.black),
                ),
                SizedBox(height: 25.h),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 14.h),
                          side: const BorderSide(color: AppColors.errorColor),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18.r),
                          ),
                        ),
                        child: Text("Unsafe", style: TextStyle(color: AppColors
                            .errorColor, fontSize: 16.sp)),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 14.h),
                          side: const BorderSide(color: Colors.green),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18.r),
                          ),
                        ),
                        child: Text("Safe", style: TextStyle(color: Colors
                            .green, fontSize: 16.sp)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}