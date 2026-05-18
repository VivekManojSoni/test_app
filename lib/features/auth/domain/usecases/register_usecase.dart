import '../../../../../../core/errors/failures.dart';
import '../../../../../../core/utils/either.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository repository;

  const RegisterUseCase(this.repository);

  Future<Either<Failure, UserEntity>> execute({
    required String username,
    required String password,
    required String email,
    required String employeeId,
    required String department,
  }) async {
    if (username.trim().isEmpty) {
      return left(const ValidationFailure('Username cannot be empty'));
    }
    if (password.length < 6) {
      return left(const ValidationFailure('Password must be at least 6 characters'));
    }
    if (!email.contains('@')) {
      return left(const ValidationFailure('Please enter a valid email'));
    }
    if (employeeId.trim().isEmpty) {
      return left(const ValidationFailure('Employee ID cannot be empty'));
    }

    return repository.register(
      username: username.trim(),
      password: password.trim(),
      email: email.trim(),
      employeeId: employeeId.trim(),
      department: department,
    );
  }
}
