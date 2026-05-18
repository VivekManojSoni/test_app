import '../../../../../core/errors/failures.dart';
import '../../../../../core/utils/either.dart';
import '../entities/attendance_entity.dart';
import '../entities/employee_entity.dart';
import '../entities/leave_request_entity.dart';
import '../entities/payroll_entity.dart';
import '../entities/task_entity.dart';

abstract class EmployeeRepository {
  Future<Either<Failure, List<EmployeeEntity>>> getAllEmployees();
  Future<Either<Failure, EmployeeEntity>> getEmployeeById(String id);
  Future<Either<Failure, EmployeeEntity>> addEmployee(EmployeeEntity employee);
  Future<Either<Failure, EmployeeEntity>> updateEmployee(
    EmployeeEntity employee,
  );
  Future<Either<Failure, void>> deleteEmployee(String id);

  Future<Either<Failure, List<AttendanceEntity>>> getAttendanceRecords();
  Future<Either<Failure, List<AttendanceEntity>>> getAttendanceForEmployee(
    String employeeId,
  );
  Future<Either<Failure, AttendanceEntity>> updateAttendance(
    AttendanceEntity record,
  );

  Future<Either<Failure, List<LeaveRequestEntity>>> getAllLeaveRequests();
  Future<Either<Failure, List<LeaveRequestEntity>>> getLeaveRequestsForEmployee(
    String employeeId,
  );
  Future<Either<Failure, LeaveRequestEntity>> submitLeaveRequest(
    LeaveRequestEntity request,
  );
  Future<Either<Failure, LeaveRequestEntity>> updateLeaveStatus(
    String requestId,
    String status,
  );

  Future<Either<Failure, List<TaskEntity>>> getTasksForEmployee(
    String employeeId,
  );
  Future<Either<Failure, TaskEntity>> updateTask(TaskEntity task);

  Future<Either<Failure, List<PayrollEntity>>> getPayrollForEmployee(
    String employeeId,
  );
}
