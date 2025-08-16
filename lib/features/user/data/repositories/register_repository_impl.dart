import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../domain/repositories/register_repository.dart';

class RegisterRepositoryImpl implements RegisterRepository {
  final Dio dio;
  RegisterRepositoryImpl(this.dio);

  static const baseUrl = 'https://hudson-flat-here-architectural.trycloudflare.com';

  @override
  Future<Either<String, Unit>> sendVerificationEmail(String email) async {
    try {
      final response = await dio.post('$baseUrl/api/Auth/send-verification-email', data: {"email": email});
      print('sendVerificationEmail response: \\${response.data}');
      return right(unit);
    } catch (e) {
      print('sendVerificationEmail error: \\${e.toString()}');
      return left(e.toString());
    }
  }

  @override
  Future<Either<String, Unit>> verifyCode(String email, String code) async {
    try {
      final response = await dio.post('$baseUrl/api/Auth/verify-code', data: {"email": email, "code": code});
      print('verifyCode response: \\${response.data}');
      return right(unit);
    } catch (e) {
      print('verifyCode error: \\${e.toString()}');
      return left(e.toString());
    }
  }

  @override
  Future<Either<String, Unit>> completeRegistration({
    required String name,
    required int age,
    required String location,
    required String phoneNumber,
    required String profilePicture,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    final payload = {
      "email": email,
      "phoneNumber": phoneNumber,
      "password": password,
      "confirmPassword": confirmPassword,
    };
    print('completeRegistration payload: \\${payload}');
    try {
      final response = await dio.post('$baseUrl/api/Auth/complete-registration', data: payload);
      print('completeRegistration response: \\${response.data}');
      return right(unit);
    } catch (e) {
      if (e is DioError && e.response != null) {
        print('Backend error: \\${e.response?.data}');
      }
      print('completeRegistration error: \\${e.toString()}');
      return left(e.toString());
    }
  }

  @override
  Future<Either<String, Unit>> login({required String identifier, required String password}) async {
    final payload = {
      "identifier": identifier,
      "password": password,
    };
    print('login payload: \\${payload}');
    try {
      final response = await dio.post('$baseUrl/api/Auth/login', data: payload);
      print('login response: \\${response.data}');
      return right(unit);
    } catch (e) {
      if (e is DioError && e.response != null) {
        print('Backend error: \\${e.response?.data}');
      }
      print('login error: \\${e.toString()}');
      return left(e.toString());
    }
  }
} 