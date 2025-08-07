part of 'register_email_verification_cubit.dart';

abstract class RegisterEmailVerificationState {}

class RegisterEmailVerificationInitial extends RegisterEmailVerificationState {}
class RegisterEmailVerificationLoading extends RegisterEmailVerificationState {}
class RegisterEmailVerificationSuccess extends RegisterEmailVerificationState {}
class RegisterEmailVerificationFailure extends RegisterEmailVerificationState {
  final String message;
  RegisterEmailVerificationFailure(this.message);
} 