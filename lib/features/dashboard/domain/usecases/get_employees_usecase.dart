import '../../../../../core/errors/failures.dart';
import '../../../../../core/utils/either.dart';
import '../entities/employee_entity.dart';
import '../repositories/employee_repository.dart';

class GetEmployeesUseCase {
  final EmployeeRepository repository;
  const GetEmployeesUseCase(this.repository);

  Future<Either<Failure, List<EmployeeEntity>>> execute() =>
      repository.getAllEmployees();
}
