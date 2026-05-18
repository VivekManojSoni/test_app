import '../../../../../../core/errors/failures.dart';
import '../../../../../../core/utils/either.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;

  const LoginUseCase(this.repository);

  Future<Either<Failure, UserEntity>> execute(
      String username, String password) async {
    if (username.trim().isEmpty) {
      return left(const ValidationFailure('Username cannot be empty'));
    }
    if (password.trim().isEmpty) {
      return left(const ValidationFailure('Password cannot be empty'));
    }
    return repository.login(username.trim(), password.trim());
  }
}
