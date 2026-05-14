import '../../../../core/error/error_handler.dart';
import '../repository/auth_repository.dart';

final class LogoutUseCase {
  const LogoutUseCase({required AuthRepository authRepository}) : _authRepository = authRepository;

  final AuthRepository _authRepository;

  Future<void> call() => handleVoidRequest(() => _authRepository.logout(), name: 'LogoutUseCase');
}
