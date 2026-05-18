import '../../../../../core/errors/failures.dart';
import '../../../../../core/utils/either.dart';
import '../entities/employee_entity.dart';
import '../repositories/employee_repository.dart';

class AddEmployeeUseCase {
  final EmployeeRepository repository;
  const AddEmployeeUseCase(this.repository);

  Future<Either<Failure, EmployeeEntity>> execute(EmployeeEntity employee) {
    if (employee.name.trim().isEmpty) {
      return Future.value(left(const ValidationFailure('Employee name is required')));
    }
    if (employee.email.trim().isEmpty || !employee.email.contains('@')) {
      return Future.value(left(const ValidationFailure('Valid email is required')));
    }
    return repository.addEmployee(employee);
  }
}
