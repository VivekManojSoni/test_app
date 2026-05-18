import '../../../../../../core/errors/failures.dart';
import '../../../../../../core/utils/either.dart';
import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<Either<Failure, UserEntity>> login(String username, String password);

  Future<Either<Failure, UserEntity>> register({
    required String username,
    required String password,
    required String email,
    required String employeeId,
    required String department,
  });

  Future<Either<Failure, void>> logout();
}
