import '../../../../../core/errors/failures.dart';
import '../../../../../core/utils/either.dart';
import '../../domain/entities/attendance_entity.dart';
import '../../domain/entities/employee_entity.dart';
import '../../domain/entities/leave_request_entity.dart';
import '../../domain/entities/payroll_entity.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/repositories/employee_repository.dart';
import '../datasources/employee_local_datasource.dart';

class EmployeeRepositoryImpl implements EmployeeRepository {
  final EmployeeLocalDataSource dataSource;

  const EmployeeRepositoryImpl(this.dataSource);

  // --- EMPLOYEES ---
  @override
  Future<Either<Failure, List<EmployeeEntity>>> getAllEmployees() =>
      _handle(() => dataSource.getAllEmployees());

  @override
  Future<Either<Failure, EmployeeEntity>> getEmployeeById(String id) =>
      _handle(() => dataSource.getEmployeeById(id));

  @override
  Future<Either<Failure, EmployeeEntity>> addEmployee(EmployeeEntity employee) =>
      _handle(() => dataSource.addEmployee(employee));

  @override
  Future<Either<Failure, EmployeeEntity>> updateEmployee(
          EmployeeEntity employee) =>
      _handle(() => dataSource.updateEmployee(employee));

  @override
  Future<Either<Failure, void>> deleteEmployee(String id) =>
      _handle(() => dataSource.deleteEmployee(id));

  // --- ATTENDANCE ---
  @override
  Future<Either<Failure, List<AttendanceEntity>>> getAttendanceRecords() =>
      _handle(() => dataSource.getAttendanceRecords());

  @override
  Future<Either<Failure, List<AttendanceEntity>>> getAttendanceForEmployee(
          String employeeId) =>
      _handle(() => dataSource.getAttendanceForEmployee(employeeId));

  @override
  Future<Either<Failure, AttendanceEntity>> updateAttendance(
          AttendanceEntity record) =>
      _handle(() => dataSource.updateAttendance(record));

  // --- LEAVE ---
  @override
  Future<Either<Failure, List<LeaveRequestEntity>>> getAllLeaveRequests() =>
      _handle(() => dataSource.getAllLeaveRequests());

  @override
  Future<Either<Failure, List<LeaveRequestEntity>>>
      getLeaveRequestsForEmployee(String employeeId) =>
          _handle(() => dataSource.getLeaveRequestsForEmployee(employeeId));

  @override
  Future<Either<Failure, LeaveRequestEntity>> submitLeaveRequest(
          LeaveRequestEntity request) =>
      _handle(() => dataSource.submitLeaveRequest(request));

  @override
  Future<Either<Failure, LeaveRequestEntity>> updateLeaveStatus(
          String requestId, String status) =>
      _handle(() => dataSource.updateLeaveStatus(requestId, status));

  // --- TASKS ---
  @override
  Future<Either<Failure, List<TaskEntity>>> getTasksForEmployee(
          String employeeId) =>
      _handle(() => dataSource.getTasksForEmployee(employeeId));

  @override
  Future<Either<Failure, TaskEntity>> updateTask(TaskEntity task) =>
      _handle(() => dataSource.updateTask(task));

  // --- PAYROLL ---
  @override
  Future<Either<Failure, List<PayrollEntity>>> getPayrollForEmployee(
          String employeeId) =>
      _handle(() => dataSource.getPayrollForEmployee(employeeId));

  /// Generic exception-to-Failure wrapper
  Future<Either<Failure, T>> _handle<T>(Future<T> Function() action) async {
    try {
      final result = await action();
      return right(result);
    } catch (e) {
      return left(ServerFailure(e.toString().replaceAll('Exception: ', '')));
    }
  }
}
