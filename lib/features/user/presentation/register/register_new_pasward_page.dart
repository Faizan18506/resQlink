import 'package:flutter/material.dart';
import 'package:resqlink/base/constants/app_colors.dart';

import '../../../../base/app_widgets/form_field_widget.dart';
import '../../../../base/constants/app_images.dart';
import '../login/email_page.dart';
import '../widgets/costem_button.dart';
import '../widgets/form_feild.dart';


class RegisterNewPaswardPage extends StatefulWidget {
  const RegisterNewPaswardPage({super.key});

  @override
  State<RegisterNewPaswardPage> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<RegisterNewPaswardPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool rememberMe = false;
  String _passwordStrength = 'weak';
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
                    Image.asset('assets/splash_icon.png', height: 90),
                    const SizedBox(height: 5),
                    Image.asset('assets/splash_text.png', height: 30),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Create New Password',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold,fontFamily: 'AbrilFatface'),
                ),
              ),
              const SizedBox(height: 10),
              const Align(
                alignment: Alignment.center,
                child: Text(
                  'Create strong and secure password that protect your account',
                  style: TextStyle(
                      fontSize: 18,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,fontFamily: 'AbrilFatface'
                  ),
                ),
              ),
              const SizedBox(height: 15),

              FormFieldWidget(
                controller: passwordController,
                prefixIcon: AppImages.password,
                labelText: "New Password",
                hint: '********',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your password';
                  } else if (value.length < 8) {
                    return 'Password must be at least 8 characters';
                  }
                  return null;
                },
                isPassword: true,
              ),
              SizedBox(height: 20),
              FormFieldWidget(
                controller: passwordController,
                prefixIcon: AppImages.password,
                labelText: "Confirm Password",
                hint: '********',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your password';
                  } else if (value.length < 8) {
                    return 'Password must be at least 8 characters';
                  }
                  return null;
                },
                isPassword: true,
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 42,
                    height: 2.5,
                    color: _passwordStrength != 'weak'
                        ? const Color(0xFF2DAE72)
                        : Colors.grey,
                  ),
                  const SizedBox(width: 4),
                  Container(
                    width: 42,
                    height: 2.5,
                    color: _passwordStrength != 'weak'
                        ? const Color(0xFF2DAE72)
                        : Colors.grey,
                  ),
                  const SizedBox(width: 4),
                  Container(
                    width: 42,
                    height: 2.5,
                    color: _passwordStrength == 'good' ||
                        _passwordStrength == 'strong'
                        ? const Color(0xFF2DAE72)
                        : Colors.grey,
                  ),
                  const SizedBox(width: 4),
                  Container(
                    width: 42,
                    height: 2.5,
                    color: _passwordStrength == 'strong'
                        ? const Color(0xFF2DAE72)
                        : Colors.grey,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _passwordStrength,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 26.0),
                    child: Row(
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            color: const Color(0xFF8c1f1f),

                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'at least 8 characters',
                          style: TextStyle(color: Colors.black, fontSize: 16,fontFamily: 'AbrilFatface'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.only(left: 26.0),
                    child: Row(
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            color:
                           Color(0xFF8c1f1f) ,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'contain at least one number',
                          style: TextStyle(color: Colors.black, fontSize: 16,fontFamily: 'AbrilFatface'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),


              const SizedBox(height: 35),
              CustomButton(
                width: 200,
                text: 'Confirm',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LoginScreen(),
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
