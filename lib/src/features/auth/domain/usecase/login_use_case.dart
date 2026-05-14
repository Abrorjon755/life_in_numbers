import '../../../../core/error/error_handler.dart';
import '../entities/auth_session_entity.dart';
import '../repository/auth_repository.dart';

final class LoginUseCase {
  const LoginUseCase({required AuthRepository authRepository}) : _authRepository = authRepository;

  final AuthRepository _authRepository;

  Future<AuthSessionEntity> call({required String email, required String password}) => handleRequest(
    () => _authRepository.login(email: email, password: password),
    name: 'LoginUseCase',
  );
}
