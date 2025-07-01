import 'package:flutter/material.dart';

      class MedicalHistoryScreen extends StatefulWidget {
        @override
        _MedicalHistoryScreenState createState() => _MedicalHistoryScreenState();
      }

      class _MedicalHistoryScreenState extends State<MedicalHistoryScreen> {
        final List<MedicalOption> options = [
          MedicalOption(
            title: 'Patient Transfer',
            available: false,
          ),
          MedicalOption(
            title: 'Basic Life Support (BLS)',
            available: true,
          ),
          MedicalOption(
            title: 'Advance Life Support (ALS)',
            available: true,
          ),
          MedicalOption(
            title: 'Dead Body Transfer',
            available: false,
          ),
        ];

        int? selectedIndex; // Track the selected index

        @override
        Widget build(BuildContext context) {
          return Scaffold(
            appBar: AppBar(
              leading: BackButton(color: Colors.black),
              title: Text("Medical history", style: TextStyle(color: Colors.black)),
              backgroundColor: Colors.white,
              elevation: 0,
              centerTitle: true,
            ),
            body: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Medical history",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16),
                  ...options.asMap().entries.map((entry) {
                    int index = entry.key;
                    MedicalOption option = entry.value;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = index; // Update selected index
                        });
                      },
                      child: MedicalTile(
                        option: option,
                        isSelected: selectedIndex == index, // Highlight if selected
                      ),
                    );
                  }),
                ],
              ),
            ),
          );
        }
      }

      class MedicalOption {
        final String title;
        final bool available;

        MedicalOption({
          required this.title,
          required this.available,
        });
      }

      class MedicalTile extends StatelessWidget {
        final MedicalOption option;
        final bool isSelected;

        const MedicalTile({required this.option, required this.isSelected});

        @override
        Widget build(BuildContext context) {
          return Container(
            margin: EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: isSelected ? Colors.red.shade100 : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300),
            ),
            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: isSelected ? Colors.red : Colors.black54,
                  child: Icon(Icons.medical_services, color: Colors.white, size: 24),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        option.title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        option.available ? "Available" : "Not available",
                        style: TextStyle(
                          color: option.available ? Colors.green : Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          );
        }
      }