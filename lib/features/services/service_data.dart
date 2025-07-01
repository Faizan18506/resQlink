import 'package:flutter/material.dart';

class ServiceCardData {
  final IconData icon;
  final String title;
  final String description;

  ServiceCardData({
    required this.icon,
    required this.title,
    required this.description,
  });
}

class ServiceData {
  final String title;
  final List<String> carouselImages;
  final List<ServiceCardData> cards;
  final String content;

  ServiceData({
    required this.title,
    required this.carouselImages,
    required this.cards,
    required this.content,
  });
} 