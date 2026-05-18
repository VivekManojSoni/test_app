import '../../../../../core/errors/failures.dart';
import '../../../../../core/utils/either.dart';
import '../entities/leave_request_entity.dart';
import '../repositories/employee_repository.dart';

class GetLeaveRequestsUseCase {
  final EmployeeRepository repository;
  const GetLeaveRequestsUseCase(this.repository);

  Future<Either<Failure, List<LeaveRequestEntity>>> executeAll() =>
      repository.getAllLeaveRequests();

  Future<Either<Failure, List<LeaveRequestEntity>>> executeForEmployee(
          String employeeId) =>
      repository.getLeaveRequestsForEmployee(employeeId);
}

class SubmitLeaveUseCase {
  final EmployeeRepository repository;
  const SubmitLeaveUseCase(this.repository);

  Future<Either<Failure, LeaveRequestEntity>> execute(
      LeaveRequestEntity request) {
    if (request.endDate.isBefore(request.startDate)) {
      return Future.value(
          left(const ValidationFailure('End date cannot be before start date')));
    }
    return repository.submitLeaveRequest(request);
  }
}

class ApproveLeaveUseCase {
  final EmployeeRepository repository;
  const ApproveLeaveUseCase(this.repository);

  Future<Either<Failure, LeaveRequestEntity>> execute(String requestId) =>
      repository.updateLeaveStatus(requestId, 'Approved');
}

class RejectLeaveUseCase {
  final EmployeeRepository repository;
  const RejectLeaveUseCase(this.repository);

  Future<Either<Failure, LeaveRequestEntity>> execute(String requestId) =>
      repository.updateLeaveStatus(requestId, 'Rejected');
}
