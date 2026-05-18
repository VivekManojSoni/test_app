import '../../../../../core/errors/failures.dart';
import '../../../../../core/utils/either.dart';
import '../repositories/employee_repository.dart';

class DeleteEmployeeUseCase {
  final EmployeeRepository repository;
  const DeleteEmployeeUseCase(this.repository);

  Future<Either<Failure, void>> execute(String id) =>
      repository.deleteEmployee(id);
}
