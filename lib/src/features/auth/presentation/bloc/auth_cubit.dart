import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/error/auth_exceptions.dart';
import '../../domain/usecase/login_use_case.dart';
import '../../domain/usecase/logout_use_case.dart';
import '../../domain/usecase/register_use_case.dart';
import 'auth_cubit_state.dart';

final class AuthCubit extends Cubit<AuthCubitState> {
  AuthCubit({
    required LoginUseCase loginUseCase,
    required RegisterUseCase registerUseCase,
    required LogoutUseCase logoutUseCase,
  }) : _loginUseCase = loginUseCase,
       _registerUseCase = registerUseCase,
       _logoutUseCase = logoutUseCase,
       super(const AuthCubitState());

  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;
  final LogoutUseCase _logoutUseCase;

  void clearError() {
    if (!state.status.isError && state.errorMessage == null) return;
    emit(state.copyWith(status: .initial, action: .none, errorMessage: null));
  }

  Future<void> login({required String email, required String password}) async {
    if (state.status.isLoading) return;
    emit(state.copyWith(status: .loading, action: .login, errorMessage: null));
    try {
      final session = await _loginUseCase(email: email, password: password);
      emit(state.copyWith(status: .success, action: .login, session: session));
    } on InvalidCredentialsException catch (e) {
      emit(state.copyWith(status: .error, action: .login, errorMessage: e.toString()));
    } on AuthOperationException catch (e) {
      emit(state.copyWith(status: .error, action: .login, errorMessage: e.toString()));
    } catch (e) {
      emit(state.copyWith(status: .error, action: .login, errorMessage: e.toString()));
    }
  }

  Future<void> register({required String email, required String password}) async {
    if (state.status.isLoading) return;
    emit(state.copyWith(status: .loading, action: .register, errorMessage: null));
    try {
      final session = await _registerUseCase(email: email, password: password);
      emit(state.copyWith(status: .success, action: .register, session: session));
    } on EmailAlreadyInUseException catch (e) {
      emit(state.copyWith(status: .error, action: .register, errorMessage: e.toString()));
    } on WeakPasswordException catch (e) {
      emit(state.copyWith(status: .error, action: .register, errorMessage: e.toString()));
    } on InvalidCredentialsException catch (e) {
      emit(state.copyWith(status: .error, action: .register, errorMessage: e.toString()));
    } on AuthOperationException catch (e) {
      emit(state.copyWith(status: .error, action: .register, errorMessage: e.toString()));
    } catch (e) {
      emit(state.copyWith(status: .error, action: .register, errorMessage: e.toString()));
    }
  }

  Future<void> logout() async {
    if (state.status.isLoading) return;
    emit(state.copyWith(status: .loading, action: .logout, errorMessage: null));
    await _logoutUseCase();
    emit(state.copyWith(status: .success, action: .logout, session: null));
  }
}
