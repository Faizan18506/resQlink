part of 'register_email_cubit.dart';

abstract class RegisterEmailState {}

class RegisterEmailInitial extends RegisterEmailState {}
class RegisterEmailLoading extends RegisterEmailState {}
class RegisterEmailSuccess extends RegisterEmailState {}
class RegisterEmailFailure extends RegisterEmailState {
  final String message;
  RegisterEmailFailure(this.message);
} 