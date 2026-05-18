import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;

  AuthCubit({
    required this.loginUseCase,
    required this.registerUseCase,
  }) : super(const AuthInitial());

  Future<void> login(String username, String password) async {
    emit(const AuthLoading());
    final result = await loginUseCase.execute(username, password);
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (user) => emit(AuthAuthenticated(user)),
    );
  }

  Future<void> register({
    required String username,
    required String password,
    required String email,
    required String employeeId,
    required String department,
  }) async {
    emit(const AuthLoading());
    final result = await registerUseCase.execute(
      username: username,
      password: password,
      email: email,
      employeeId: employeeId,
      department: department,
    );
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (user) => emit(AuthRegistrationSuccess(user)),
    );
  }

  void logout() {
    emit(const AuthUnauthenticated());
  }
}
