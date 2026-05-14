import '../../../../core/error/error_handler.dart';
import '../entities/auth_session_entity.dart';
import '../repository/auth_repository.dart';

final class RegisterUseCase {
  const RegisterUseCase({required AuthRepository authRepository}) : _authRepository = authRepository;

  final AuthRepository _authRepository;

  Future<AuthSessionEntity> call({required String email, required String password}) => handleRequest(
    () => _authRepository.register(email: email, password: password),
    name: 'RegisterUseCase',
  );
}
