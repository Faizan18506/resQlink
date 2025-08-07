part of 'register_new_password_cubit.dart';

abstract class RegisterNewPasswordState {}

class RegisterNewPasswordInitial extends RegisterNewPasswordState {}
class RegisterNewPasswordLoading extends RegisterNewPasswordState {}
class RegisterNewPasswordSuccess extends RegisterNewPasswordState {}
class RegisterNewPasswordFailure extends RegisterNewPasswordState {
  final String message;
  RegisterNewPasswordFailure(this.message);
} 