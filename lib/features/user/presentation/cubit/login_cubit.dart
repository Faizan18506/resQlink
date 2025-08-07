import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dartz/dartz.dart';
import '../../domain/repositories/register_repository.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final RegisterRepository repository;
  LoginCubit(this.repository) : super(LoginInitial());

  Future<void> login({required String identifier, required String password}) async {
    print('LoginCubit: Logging in...');
    emit(LoginLoading());
    final result = await repository.login(identifier: identifier, password: password);
    result.fold(
      (failure) {
        print('LoginCubit: Failure - $failure');
        emit(LoginFailure(failure));
      },
      (_) {
        print('LoginCubit: Success');
        emit(LoginSuccess());
      },
    );
  }
} 