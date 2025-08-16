import 'package:flutter/material.dart';
import 'package:resqlink/base/constants/app_colors.dart';

import '../../../../../base/app_widgets/form_field_widget.dart';
import '../../../../../base/constants/app_images.dart';
import '../../widgets/costem_button.dart';
import 'forgot_phone_verification_page.dart';




class ForgotpaswardPhone extends StatefulWidget {
  const ForgotpaswardPhone({super.key});

  @override
  State<ForgotpaswardPhone> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<ForgotpaswardPhone> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool rememberMe = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            children: [
              const SizedBox(height: 20),
              Center(
                child: Column(
                  children: [
                    Image.asset('assets/images/splash_img.png', height: 150),
                    // const SizedBox(height: 5),
                    // Image.asset('assets/splash_text.png', height: 30),
                  ],
                ),
              ),
              // const SizedBox(height: 30),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Password Recovery',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold,fontFamily: 'AbrilFatface'),
                ),
              ),
              const SizedBox(height: 10),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Enter your Phone number to recover your\n password',
                  style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,fontFamily: 'AbrilFatface'
                  ),
                ),
              ),
              const SizedBox(height: 15),
              FormFieldWidget(
                prefixIcon: AppImages.email,
                labelText: "Phone Number",
                hint: '02-344-5821796',
                controller: emailController,
              ),




              const SizedBox(height: 185),
              CustomButton(
                width: 200,
                text: 'Next',
                onTap: () {
                 Navigator.push(context, MaterialPageRoute(builder: (context) => const ForgotPhoneVerificationPage(phoneNumber: '03445821796',),));
                },
              ),

            ],
          ),
        ),
      ),
    );
  }
}
