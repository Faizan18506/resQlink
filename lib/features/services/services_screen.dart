import 'package:flutter/material.dart';
import 'package:resqlink/features/services/picup_location_Screen.dart';
import 'package:resqlink/features/services/service_data.dart';


class ServiceScreen extends StatefulWidget {
  final ServiceData serviceData;

  const ServiceScreen({
    super.key,
    required this.serviceData,
  });

  @override
  State<ServiceScreen> createState() => _ServiceScreenState();
}

class _ServiceScreenState extends State<ServiceScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Widget _buildIndicator(int index) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: _currentPage == index ? Colors.red : Colors.grey,
        shape: BoxShape.circle,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final serviceData = widget.serviceData;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: const BackButton(color: Colors.black),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 1,
        title: Text(
          serviceData.title, // Dynamic title
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          // Top carousel image
          SizedBox(
            height: 180,
            child: PageView.builder(
              controller: _pageController,
              itemCount: serviceData.carouselImages.length,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (_, index) {
                return Image.asset(
                  serviceData.carouselImages[index],
                  fit: BoxFit.cover,
                  width: double.infinity,
                );
              },
            ),
          ),

          // Dynamic Page Indicators
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(serviceData.carouselImages.length, _buildIndicator),
          ),

          const SizedBox(height: 16),

          // Emergency Call Button
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(8),
            ),
            alignment: Alignment.center,
            child: Text(
              serviceData.content, // Dynamic content
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Service Cards
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  if (serviceData.cards.length >= 2)
                    Row(
                      children: [
                        Expanded(
                          child: MedicalServiceCard(
                            icon: serviceData.cards[0].icon,
                            title: serviceData.cards[0].title,
                            description: serviceData.cards[0].description,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => PickupLocationPage(
                                    serviceType: serviceData.cards[0].title,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: MedicalServiceCard(
                            icon: serviceData.cards[1].icon,
                            title: serviceData.cards[1].title,
                            description: serviceData.cards[1].description,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => PickupLocationPage(
                                    serviceType: serviceData.cards[1].title,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  if (serviceData.cards.length > 2) const SizedBox(height: 16),
                  if (serviceData.cards.length > 2)
                    MedicalServiceCard(
                      icon: serviceData.cards[2].icon,
                      title: serviceData.cards[2].title,
                      description: serviceData.cards[2].description,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PickupLocationPage(
                              serviceType: serviceData.cards[2].title,
                            ),
                          ),
                        );
                      },
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MedicalServiceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;

  const MedicalServiceCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        color: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(icon, size: 32, color: Colors.black),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        )),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: const TextStyle(fontSize: 13, color: Colors.black54),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}