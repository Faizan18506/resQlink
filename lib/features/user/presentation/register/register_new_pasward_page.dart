import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resqlink/base/constants/app_colors.dart';

import '../../../../base/app_widgets/form_field_widget.dart';
import '../../../../base/constants/app_images.dart';
import '../cubit/register_new_password_cubit.dart';
import '../login/email_page.dart';
import '../widgets/costem_button.dart';
import '../widgets/form_feild.dart';

class RegisterNewPaswardPage extends StatefulWidget {
  final String email;
  // Add other fields as needed: name, age, location, phoneNumber, profilePicture
  const RegisterNewPaswardPage({
    super.key,
    required this.email,
    // Add other required fields here
  });

  @override
  State<RegisterNewPaswardPage> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<RegisterNewPaswardPage> {
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  String _passwordStrength = 'weak';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RegisterNewPasswordCubit(RepositoryProvider.of(context)),
      child: BlocConsumer<RegisterNewPasswordCubit, RegisterNewPasswordState>(
        listener: (context, state) {
          if (state is RegisterNewPasswordLoading) {
            print('UI: Completing registration...');
          } else if (state is RegisterNewPasswordSuccess) {
            print('UI: Registration completed successfully!');
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => LoginScreen()),
              (route) => false,
            );
          } else if (state is RegisterNewPasswordFailure) {
            print('UI: Failed to complete registration: ${state.message}');
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Error: ${state.message}')),
            );
          }
        },
        builder: (context, state) {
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
                  'Create New Password',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, fontFamily: 'AbrilFatface'),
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
                            fontWeight: FontWeight.bold, fontFamily: 'AbrilFatface'),
                ),
              ),
              const SizedBox(height: 15),
              FormFieldWidget(
                controller: passwordController,
                prefixIcon: AppImages.password,
                labelText: "New Password",
                hint: '********',
                isPassword: true,
              ),
                    SizedBox(height: 10),
              FormFieldWidget(
                      controller: confirmPasswordController,
                prefixIcon: AppImages.password,
                labelText: "Confirm Password",
                hint: '********',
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
              const SizedBox(height: 35),
              CustomButton(
                width: 200,
                text: 'Confirm',
                onTap: () {
                        print('UI: Confirm button pressed, password: ${passwordController.text}');
                        if (passwordController.text != confirmPasswordController.text) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Passwords do not match!')),
                          );
                          return;
                        }
                        BlocProvider.of<RegisterNewPasswordCubit>(context).completeRegistration(
                          name: '', // Pass actual value if available
                          age: 0, // Pass actual value if available
                          location: '', // Pass actual value if available
                          phoneNumber: '03445921796', // Pass actual value if available
                          profilePicture: '', // Pass actual value if available
                          email: widget.email,
                          password: passwordController.text,
                          confirmPassword: confirmPasswordController.text,
                        );
                      },
                    ),
                    if (state is RegisterNewPasswordLoading) ...[
                      const SizedBox(height: 20),
                      const CircularProgressIndicator(),
                    ],
            ],
          ),
        ),
            ),
          );
        },
      ),
    );
  }
}
