import 'package:flutter/material.dart';
import 'package:resqlink/app/main_screen.dart';
import 'package:resqlink/base/constants/app_colors.dart';
import 'package:resqlink/features/user/presentation/login/email_page.dart';

import '../../../../base/app_widgets/form_field_widget.dart';
import '../../../../base/constants/app_images.dart';
import '../forgot_pasward/forgot_pasward_phoneNum/forgotpasward_phoneNum.dart';
import '../register/register_email.dart';
import '../widgets/costem_button.dart';
import '../widgets/form_feild.dart';


class LoginPhonenumPage extends StatefulWidget {
  const  LoginPhonenumPage({super.key});

  @override
  State< LoginPhonenumPage> createState() => _LoginScreenState();
}

class _LoginScreenState extends State< LoginPhonenumPage> {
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
                  'Login',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold,fontFamily: 'AbrilFatface'),
                ),
              ),
              const SizedBox(height: 10),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Enter your Phone number',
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
              SizedBox(height: 20),
              FormFieldWidget(
                controller: passwordController,
                prefixIcon: AppImages.password,
                labelText: "Password",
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
                children: [
                  const Text('Remember me',
                    style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,fontFamily: 'AbrilFatface'
                    ),
                  ),
                  const Spacer(),
                  Switch(
                    value: rememberMe,
                    activeColor: AppColors.primaryColor,
                    onChanged: (value) {
                      setState(() {
                        rememberMe = value;
                      });
                    },
                  ),
                ],
              ),
              Align(
                alignment: Alignment.center,
                child: TextButton(
                  onPressed: () {
                    // Navigate to forgot password page
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ForgotpaswardPhone(),
                      ),
                    );
                  },
                  child: const Text(
                    'Forgot Password?',
                    style: TextStyle(color: Color(0xFF8A90A3), fontWeight: FontWeight.bold,fontFamily: 'AbrilFatface'),
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => MainScreen()));
                },
                child: const Text.rich(
                  TextSpan(
                    text: 'Login  with ', style: TextStyle(
                      color: Color(0xFF8A90A3),

                      fontWeight: FontWeight.bold,fontFamily: 'AbrilFatface'
                  ),
                    children: [
                      TextSpan(
                        text: 'Email',
                        style: TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,fontFamily: 'AbrilFatface'
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 15),
              CustomButton(
                width: 200,
                text: 'Log In',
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
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/google.png', height: 25),
                  const SizedBox(width: 15),
                  Image.asset('assets/facebook.png', height: 25),
                  const SizedBox(width: 15),
                  Image.asset('assets/apple.png', height: 25),
                ],
              ),
              const SizedBox(height: 20),
              InkWell(
                onTap: () {
                  // Navigate to registration page
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => RegisterEmail(),
                    ),
                  );
                },
                child: Text.rich(
                  TextSpan(
                    text: "Don't have an account ? ",  style: TextStyle(
                      color: Colors.grey[500],
                      fontWeight: FontWeight.bold,fontFamily: 'AbrilFatface'
                  ),
                    children: [
                      TextSpan(
                        text: 'Register Now',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            fontFamily: 'AbrilFatface'
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
