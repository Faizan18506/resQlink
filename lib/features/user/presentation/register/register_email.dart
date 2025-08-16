import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resqlink/base/constants/app_colors.dart';
import 'package:resqlink/features/user/presentation/register/register_email_verification_page.dart';

import '../../../../base/app_widgets/form_field_widget.dart';
import '../../../../base/constants/app_images.dart';
import '../cubit/register_email_cubit.dart';
import '../widgets/costem_button.dart';
import '../widgets/form_feild.dart';

class RegisterEmail extends StatefulWidget {
  const RegisterEmail({super.key});

  @override
  State<RegisterEmail> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<RegisterEmail> {
  final emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RegisterEmailCubit(RepositoryProvider.of(context)),
      child: BlocConsumer<RegisterEmailCubit, RegisterEmailState>(
        listener: (context, state) {
          if (state is RegisterEmailLoading) {
            print('UI: Sending verification email...');
          } else if (state is RegisterEmailSuccess) {
            print('UI: Verification email sent successfully!');
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => RegisterEmailVerificationPage(email: emailController.text),
              ),
            );
          } else if (state is RegisterEmailFailure) {
            print('UI: Failed to send verification email: \\${state.message}');
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Error: \\${state.message}')),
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
                    Image.asset('assets/images/splash_img.png', height: 90),
                    // const SizedBox(height: 5),
                    // Image.asset('assets/splash_text.png', height: 30),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Enter Email',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, fontFamily: 'AbrilFatface'),
                ),
              ),
              const SizedBox(height: 10),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Please verify your email',
                  style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                            fontWeight: FontWeight.bold, fontFamily: 'AbrilFatface'),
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
                        print('UI: Next button pressed, email: \\${emailController.text}');
                        BlocProvider.of<RegisterEmailCubit>(context).sendVerificationEmail(emailController.text);
                      },
                    ),
                    if (state is RegisterEmailLoading) ...[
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
