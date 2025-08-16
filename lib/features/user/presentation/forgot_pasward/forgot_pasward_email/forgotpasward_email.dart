import 'package:flutter/material.dart';
import 'package:resqlink/base/constants/app_colors.dart';
import 'package:resqlink/features/user/presentation/forgot_pasward/forgot_pasward_email/forgot_email_verification_page.dart';

import '../../../../../base/app_widgets/form_field_widget.dart';
import '../../../../../base/constants/app_images.dart';
import '../../widgets/costem_button.dart';




class ForgotpaswardEmail extends StatefulWidget {
  const ForgotpaswardEmail({super.key});

  @override
  State<ForgotpaswardEmail> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<ForgotpaswardEmail> {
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
                  'Enter your email to recover your\n password',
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
                labelText: "Email Address",
                hint: 'example@gmail.com',
                controller: emailController,
              ),




              const SizedBox(height: 185),
              CustomButton(
                width: 200,
                text: 'Next',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ForgotEmailVerificationPage(phoneNumber: "03445821796"),
                    ),
                  );
                  // Login logic here
                },
              ),

            ],
          ),
        ),
      ),
    );
  }
}
