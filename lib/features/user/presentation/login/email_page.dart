import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resqlink/base/constants/app_colors.dart';
import 'package:resqlink/features/user/presentation/forgot_pasward/forgot_pasward_email/forgotpasward_email.dart';
import 'package:resqlink/features/user/presentation/login/login_phonenum_page.dart';
import '../../../../base/app_widgets/loader.dart';
import '../cubit/login_cubit.dart';
import '../../../../app/main_screen.dart';
import '../../../../base/app_widgets/form_field_widget.dart';
import '../../../../base/constants/app_images.dart';
import '../forgot_pasward/forgot_pasward_phoneNum/forgot_phone_new_pasward_page.dart';
import '../register/register_email.dart';
import '../widgets/costem_button.dart';
import '../widgets/form_feild.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool rememberMe = false;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(RepositoryProvider.of(context)),
      child: BlocConsumer<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state is LoginLoading) {
            print('UI: Logging in...');
          } else if (state is LoginSuccess) {
            print('UI: Login successful!');
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const MainScreen()),
            );
          } else if (state is LoginFailure) {
            print('UI: Login failed: \\${state.message}');
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Login failed: \\${state.message}')),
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
                        'Enter your email address',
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
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ForgotpaswardEmail(),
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
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LoginPhonenumPage(),
                          ),
                        );
                      },
                      child: const Text.rich(
                        TextSpan(
                          text: 'Login with ', style: TextStyle(
                            color: Color(0xFF8A90A3),
                            fontWeight: FontWeight.bold,fontFamily: 'AbrilFatface'
                        ),
                          children: [
                            TextSpan(
                              text: 'Phone Number',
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
                        print('UI: Log In button pressed, identifier: \\${emailController.text}, password: \\${passwordController.text}');
                        BlocProvider.of<LoginCubit>(context).login(
                          identifier: emailController.text,
                          password: passwordController.text,
                        );
                      },
                    ),
                    if (state is LoginLoading) ...[
                      const SizedBox(height: 20),
                      const CircularProgressIndicator(),
                    ],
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
                      onTap: () async {
                        // Show the custom loader
                        showCustomLoader(context, text: "Loading...");

                        try {
                          // Simulate a delay or perform any async operation if needed
                          await Future.delayed(Duration(milliseconds: 2000));

                          // Navigate to the registration page
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => RegisterEmail(),
                            ),
                          );
                        } finally {
                          // Hide the custom loader
                          hideCustomLoader(context);
                        }
                      },
                      child: Text.rich(
                        TextSpan(
                          text: "Don't have an account ? ",
                          style: TextStyle(
                            color: Colors.grey[500],
                            fontWeight: FontWeight.bold,
                            fontFamily: 'AbrilFatface',
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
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
