import 'package:dartz/dartz.dart';

abstract class RegisterRepository {
  Future<Either<String, Unit>> sendVerificationEmail(String email);
  Future<Either<String, Unit>> verifyCode(String email, String code);
  Future<Either<String, Unit>> completeRegistration({
    required String name,
    required int age,
    required String location,
    required String phoneNumber,
    required String profilePicture,
    required String email,
    required String password,
    required String confirmPassword,
  });
  Future<Either<String, Unit>> login({required String identifier, required String password});
} 