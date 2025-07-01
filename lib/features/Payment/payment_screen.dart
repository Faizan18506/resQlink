import 'package:flutter/material.dart';
import 'package:resqlink/base/app_widgets/gradaient_btn.dart';

import 'confirm_payment_Screen.dart';



class PaymentScreen extends StatelessWidget {
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final ValueNotifier<String> selectedPayment = ValueNotifier("Google Pay");

  final List<String> paymentMethods = [
    "Debit Card / Credit Card",
    "Google Pay",
    "Paytm",
    "Paypal",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Payment", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 1,
        leading: BackButton(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            _addressBox(Icons.location_on, "123, 4th Main Road, Indiranagar, Bangalore"),
            SizedBox(height: 8),
            _addressBox(Icons.local_hospital, "Sakra World Hospital Sy. No. 52/2 & 52......"),
            SizedBox(height: 16),
            _ambulanceDetails(),
            SizedBox(height: 16),
            _customerDetails(context), // Pass context explicitly
            SizedBox(height: 16),
            Text("Select Payment Type", style: TextStyle(fontWeight: FontWeight.bold)),
            ...paymentMethods.map((method) => ValueListenableBuilder(
              valueListenable: selectedPayment,
              builder: (context, value, _) => RadioListTile<String>(
                value: method,
                groupValue: value,
                onChanged: (val) => selectedPayment.value = val!,
                title: Row(
                  children: [
                    Image.asset(
                      _getIcon(method),
                      height: 24,
                      width: 24,
                    ),
                    SizedBox(width: 8),
                    Text(method),
                  ],
                ),
              ),
            )),
            SizedBox(height: 16),
            ConfirmPickupButton(onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BookingConfirmedScreen(),
                ),
              );
            }, text: "Pay Now"),
          ],
        ),
      ),
    );
  }

  Widget _addressBox(IconData icon, String text) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.black),
          SizedBox(width: 12),
          Expanded(child: Text(text, style: TextStyle(fontSize: 14))),
        ],
      ),
    );
  }

  Widget _ambulanceDetails() {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.red.shade200),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.local_shipping),
              SizedBox(width: 8),
              Text("Ambulance Details", style: TextStyle(fontWeight: FontWeight.bold)),
              Spacer(),
              Text("Change", style: TextStyle(color: Colors.red)),
            ],
          ),
          SizedBox(height: 8),
          Text("Advance Life Support (ALS)"),
          SizedBox(height: 8),
          Text("Rs 4500", style: TextStyle(fontWeight: FontWeight.bold)),
          Divider(),
          Text("Total amount", style: TextStyle(fontSize: 12, color: Colors.grey)),
          Text("Rs 4500.00", style: TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _customerDetails(BuildContext context) {
    return ExpansionTile(
      initiallyExpanded: true,
      title: Text("Add Customer Details"),
      children: [
        TextField(
          controller: phoneController,
          decoration: InputDecoration(
            prefixText: "+91 ",
            hintText: "Phone number",
            border: OutlineInputBorder(),
          ),
          keyboardType: TextInputType.phone,
        ),
        SizedBox(height: 8),
        TextField(
          controller: nameController,
          decoration: InputDecoration(
            hintText: "Name (Optional)",
            border: OutlineInputBorder(),
          ),
        ),
        SizedBox(height: 8),
        ConfirmPickupButton(
          onPressed: () {
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(
            //     builder: (context) => BookingConfirmedScreen(),
            //   ),
            // );
          },
          text: "Update",
        ),
      ],
    );
  }

  String _getIcon(String method) {
    switch (method) {
      case "Google Pay":
        return "assets/google.png";
      case "Paytm":
        return "assets/paytm.png";
      case "Paypal":
        return "assets/paypall.png";
      default:
        return "assets/debit_card.png";
    }
  }
}
