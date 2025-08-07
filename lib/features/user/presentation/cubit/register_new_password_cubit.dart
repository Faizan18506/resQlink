import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dartz/dartz.dart';
import '../../domain/repositories/register_repository.dart';

part 'register_new_password_state.dart';

class RegisterNewPasswordCubit extends Cubit<RegisterNewPasswordState> {
  final RegisterRepository repository;
  RegisterNewPasswordCubit(this.repository) : super(RegisterNewPasswordInitial());

  Future<void> completeRegistration({
    required String name,
    required int age,
    required String location,
    required String phoneNumber,
    required String profilePicture,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    print('RegisterNewPasswordCubit: Completing registration...');
    emit(RegisterNewPasswordLoading());
    final result = await repository.completeRegistration(
      name: name,
      age: age,
      location: location,
      phoneNumber: phoneNumber,
      profilePicture: profilePicture,
      email: email,
      password: password,
      confirmPassword: confirmPassword,
    );
    result.fold(
      (failure) {
        print('RegisterNewPasswordCubit: Failure - $failure');
        emit(RegisterNewPasswordFailure(failure));
      },
      (_) {
        print('RegisterNewPasswordCubit: Success');
        emit(RegisterNewPasswordSuccess());
      },
    );
  }
} 