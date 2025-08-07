import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dartz/dartz.dart';
import '../../domain/repositories/register_repository.dart';

part 'register_email_verification_state.dart';

class RegisterEmailVerificationCubit extends Cubit<RegisterEmailVerificationState> {
  final RegisterRepository repository;
  RegisterEmailVerificationCubit(this.repository) : super(RegisterEmailVerificationInitial());

  Future<void> verifyCode(String email, String code) async {
    print('RegisterEmailVerificationCubit: Verifying code...');
    emit(RegisterEmailVerificationLoading());
    final result = await repository.verifyCode(email, code);
    result.fold(
      (failure) {
        print('RegisterEmailVerificationCubit: Failure - $failure');
        emit(RegisterEmailVerificationFailure(failure));
      },
      (_) {
        print('RegisterEmailVerificationCubit: Success');
        emit(RegisterEmailVerificationSuccess());
      },
    );
  }
} 