import '../../../../../core/errors/failures.dart';
import '../../../../../core/utils/either.dart';
import '../entities/payroll_entity.dart';
import '../entities/task_entity.dart';
import '../repositories/employee_repository.dart';

class GetTasksUseCase {
  final EmployeeRepository repository;
  const GetTasksUseCase(this.repository);

  Future<Either<Failure, List<TaskEntity>>> execute(String employeeId) =>
      repository.getTasksForEmployee(employeeId);

  Future<Either<Failure, TaskEntity>> updateTask(TaskEntity task) =>
      repository.updateTask(task);
}

class GetPayrollUseCase {
  final EmployeeRepository repository;
  const GetPayrollUseCase(this.repository);

  Future<Either<Failure, List<PayrollEntity>>> execute(String employeeId) =>
      repository.getPayrollForEmployee(employeeId);
}
