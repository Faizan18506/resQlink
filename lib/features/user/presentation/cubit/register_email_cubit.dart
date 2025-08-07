import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dartz/dartz.dart';
import '../../domain/repositories/register_repository.dart';

part 'register_email_state.dart';

class RegisterEmailCubit extends Cubit<RegisterEmailState> {
  final RegisterRepository repository;
  RegisterEmailCubit(this.repository) : super(RegisterEmailInitial());

  Future<void> sendVerificationEmail(String email) async {
    print('RegisterEmailCubit: Sending verification email...');
    emit(RegisterEmailLoading());
    final result = await repository.sendVerificationEmail(email);
    result.fold(
      (failure) {
        print('RegisterEmailCubit: Failure - $failure');
        emit(RegisterEmailFailure(failure));
      },
      (_) {
        print('RegisterEmailCubit: Success');
        emit(RegisterEmailSuccess());
      },
    );
  }
} 