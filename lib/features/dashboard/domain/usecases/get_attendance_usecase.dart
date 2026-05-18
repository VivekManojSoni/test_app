import '../../../../../core/errors/failures.dart';
import '../../../../../core/utils/either.dart';
import '../entities/attendance_entity.dart';
import '../repositories/employee_repository.dart';

class GetAttendanceUseCase {
  final EmployeeRepository repository;
  const GetAttendanceUseCase(this.repository);

  Future<Either<Failure, List<AttendanceEntity>>> executeAll() =>
      repository.getAttendanceRecords();

  Future<Either<Failure, List<AttendanceEntity>>> executeForEmployee(
          String employeeId) =>
      repository.getAttendanceForEmployee(employeeId);

  Future<Either<Failure, AttendanceEntity>> updateRecord(
          AttendanceEntity record) =>
      repository.updateAttendance(record);
}
