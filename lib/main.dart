import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'features/user/data/repositories/register_repository_impl.dart';
import 'features/user/domain/repositories/register_repository.dart';
import 'app/main_screen.dart';
import 'app/onboardAndsplash/splash_screen.dart';
import 'features/services/picup_location_Screen.dart';
import 'features/settings/presentation/Edit_profile.dart';
import 'features/settings/presentation/settings_page.dart';
import 'features/sos_functioanlity/sos_screen.dart';
import 'features/user/presentation/forgot_pasward/forgot_pasward_email/forgotpasward_email.dart';
import 'features/user/presentation/login/email_page.dart';
import 'features/user/presentation/register/register_email_verification_page.dart';

void main() {
  runApp(
    RepositoryProvider<RegisterRepository>(
      create: (_) => RegisterRepositoryImpl(Dio()),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(375, 812), // Adjust based on your design (Figma/XD)
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          ),
          home: PickupLocationPage(serviceType: '',)
        );
      },
    );
  }
}
