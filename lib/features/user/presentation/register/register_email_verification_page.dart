import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resqlink/features/user/presentation/register/register_new_pasward_page.dart';

import '../cubit/register_email_verification_cubit.dart';
import '../widgets/costem_button.dart';

class RegisterEmailVerificationPage extends StatefulWidget {
  final String email;
  // Add other fields as needed: name, age, location, phoneNumber, profilePicture
  final bool isEmailLogin;

  const RegisterEmailVerificationPage({
    super.key,
    required this.email,
    this.isEmailLogin = false,
  });

  @override
  State<RegisterEmailVerificationPage> createState() => _PasswordVerificationPageState();
}

class _PasswordVerificationPageState extends State<RegisterEmailVerificationPage> {
  final List<TextEditingController> _controllers =
      List.generate(6, (index) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (index) => FocusNode());
  final TextEditingController _phoneNumberController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _phoneNumberController.text = widget.email;
  }

  void _handleInputChange(String value, int index) {
    if (value.length == 1) {
      if (index < 5) {
        _focusNodes[index].unfocus();
        FocusScope.of(context).requestFocus(_focusNodes[index + 1]);
      } else {
        _focusNodes[index].unfocus();
      }
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index].unfocus();
      FocusScope.of(context).requestFocus(_focusNodes[index - 1]);
    }
  }

  String get _code => _controllers.map((c) => c.text).join();

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var focusNode in _focusNodes) {
      focusNode.dispose();
    }
    _phoneNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String formattedPhoneNumber = _phoneNumberController.text;
    if (!widget.isEmailLogin && formattedPhoneNumber.startsWith('0')) {
      formattedPhoneNumber = '+92${formattedPhoneNumber.substring(1)}';
    }

    return BlocProvider(
      create: (context) => RegisterEmailVerificationCubit(RepositoryProvider.of(context)),
      child: BlocConsumer<RegisterEmailVerificationCubit, RegisterEmailVerificationState>(
        listener: (context, state) {
          if (state is RegisterEmailVerificationLoading) {
            print('UI: Verifying code...');
          } else if (state is RegisterEmailVerificationSuccess) {
            print('UI: Code verified successfully!');
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => RegisterNewPaswardPage(
                  email: widget.email,
                  // Pass other fields here as needed
                ),
              ),
            );
          } else if (state is RegisterEmailVerificationFailure) {
            print('UI: Failed to verify code: ${state.message}');
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Error: ${state.message}')),
            );
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(25.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 30.h),
                    Center(
                      child: Column(
                        children: [
                          Image.asset('assets/images/splash_img.png', height: 150),
                          // const SizedBox(height: 5),
                          // Image.asset('assets/splash_text.png', height: 30),
                        ],
                      ),
                    ),
                    SizedBox(height: 20.h),
                    Text(
                      "Verification",
                      style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      "Verification code was sent to",
                      style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.grey),
                    ),
                    SizedBox(height: 10.h),
                    Center(
                      child: SizedBox(
                        width: 200,
                        child: TextField(
                          readOnly: true,
                          controller: _phoneNumberController,
                          decoration: InputDecoration(
                            hintText: widget.isEmailLogin
                                ? "example@email.com"
                                : "example@email.com",
                            suffixIcon: Icon(widget.isEmailLogin ? Icons.email : Icons.email),
                            filled: true,
                            fillColor: Colors.grey.shade200, // Set background color to grey
                            contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0), // Adjust padding
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20.0), // Add rounded corners
                              borderSide: BorderSide(color: Colors.grey.shade400, width: 1.0), // Add a light grey border
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20.0),
                              borderSide: BorderSide(color: Colors.grey.shade400, width: 1.0),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20.0),
                              borderSide: BorderSide(color: Colors.blue, width: 1.5), // Highlight border when focused
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(6, (index) {
                        return SizedBox(
                          width: 48.w,
                          height: 55.h,
                          child: TextField(
                            controller: _controllers[index],
                            focusNode: _focusNodes[index],
                            textAlign: TextAlign.center,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.grey.shade200,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(18.0),
                                borderSide: BorderSide.none, // Remove the border
                              ),
                              counterText: '',
                            ),
                            keyboardType: TextInputType.number,
                            style: TextStyle(fontSize: 20.sp),
                            maxLength: 1,
                            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                            onChanged: (value) => _handleInputChange(value, index),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 42),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text(
                          'Resend code in ',
                          style: TextStyle(color: Colors.black, fontSize: 16),
                        ),
                        Text(
                          '00:00',
                          style: TextStyle(color: Colors.grey, fontSize: 16),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Center(
                      child: SizedBox(
                        width: 180.w,
                        height: 55.h,
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFF8c1f1f), width: 2.0),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(22.0),
                            ),
                          ),
                          child: const Text(
                            'Resend',
                            style: TextStyle(color: Color(0xFF8c1f1f)),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Center(
                      child: SizedBox(
                        width: 200.w,
                        height: 55.h,
                        child: CustomButton(
                          width: 200,
                          text: 'Next',
                          onTap: () {
                            print('UI: Log In button pressed, email: ${_phoneNumberController.text}, code: $_code');
                            BlocProvider.of<RegisterEmailVerificationCubit>(context).verifyCode(_phoneNumberController.text, _code);
                          },
                        ),
                      ),
                    ),
                    if (state is RegisterEmailVerificationLoading) ...[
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
