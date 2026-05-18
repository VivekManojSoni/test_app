import '../../../../../../core/errors/failures.dart';
import '../../../../../../core/utils/either.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthLocalDataSource dataSource;

  const AuthRepositoryImpl(this.dataSource);

  @override
  Future<Either<Failure, UserEntity>> login(
    String username,
    String password,
  ) async {
    try {
      final model = await dataSource.login(username, password);
      return right(model.toEntity());
    } catch (e) {
      return left(AuthFailure(e.toString().replaceAll('Exception: ', '')));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> register({
    required String username,
    required String password,
    required String email,
    required String employeeId,
    required String department,
  }) async {
    try {
      final model = await dataSource.register(
        username: username,
        password: password,
        email: email,
        employeeId: employeeId,
        department: department,
      );
      return right(model.toEntity());
    } catch (e) {
      return left(AuthFailure(e.toString().replaceAll('Exception: ', '')));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    return right(null);
  }
}
