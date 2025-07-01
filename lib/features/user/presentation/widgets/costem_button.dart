import 'package:flutter/material.dart';

                    class CustomButton extends StatelessWidget {
                      final String text;
                      final VoidCallback onTap;
                      final double? width; // Optional width parameter

                      const CustomButton({
                        super.key,
                        required this.text,
                        required this.onTap,
                        this.width, // Initialize width
                      });

                      @override
                      Widget build(BuildContext context) {
                        return GestureDetector(
                          onTap: onTap,
                          child: Container(
                            // Use the provided width or default to fit content
                            width: width, // Use the provided width or default to fit content
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Color(0xFFD32F2F), // #D32F2F
                                  Color(0xFF6D1818), // #6D1818
                                ],
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 15),
                            child: Center(
                              child: Text(
                                text,
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold, // Retain one fontWeight
                                  fontFamily: 'AbrilFatface', // Keep fontFamily
                                ),
                              ),
                            ),
                          ),
                        );
                      }
                    }