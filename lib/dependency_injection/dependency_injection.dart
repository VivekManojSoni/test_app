import 'package:get_it/get_it.dart';

import '../features/auth/data/datasources/auth_local_datasource.dart';
import '../features/auth/data/repository_impl/auth_repository_impl.dart';
import '../features/auth/domain/repositories/auth_repository.dart';
import '../features/auth/domain/usecases/login_usecase.dart';
import '../features/auth/domain/usecases/register_usecase.dart';
import '../features/auth/presentation/cubits/auth_cubit.dart';

import '../features/dashboard/data/datasources/employee_local_datasource.dart';
import '../features/dashboard/data/repository_impl/employee_repository_impl.dart';
import '../features/dashboard/domain/repositories/employee_repository.dart';
import '../features/dashboard/domain/usecases/add_employee_usecase.dart';
import '../features/dashboard/domain/usecases/delete_employee_usecase.dart';
import '../features/dashboard/domain/usecases/get_attendance_usecase.dart';
import '../features/dashboard/domain/usecases/get_employees_usecase.dart';
import '../features/dashboard/domain/usecases/leave_usecases.dart';
import '../features/dashboard/domain/usecases/task_payroll_usecases.dart';
import '../features/dashboard/domain/usecases/update_employee_usecase.dart';
import '../features/dashboard/presentation/cubits/attendance_leave_cubit.dart';
import '../features/dashboard/presentation/cubits/employee_list_cubit.dart';
import '../features/dashboard/presentation/cubits/task_payroll_cubit.dart';

final sl = GetIt.instance;

void setupDependencies() {
  sl.registerLazySingleton<AuthLocalDataSource>(() => AuthLocalDataSource());
  sl.registerLazySingleton<EmployeeLocalDataSource>(
    () => EmployeeLocalDataSource(),
  );

  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));
  sl.registerLazySingleton<EmployeeRepository>(
    () => EmployeeRepositoryImpl(sl()),
  );

  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => RegisterUseCase(sl()));

  sl.registerLazySingleton(() => GetEmployeesUseCase(sl()));
  sl.registerLazySingleton(() => AddEmployeeUseCase(sl()));
  sl.registerLazySingleton(() => UpdateEmployeeUseCase(sl()));
  sl.registerLazySingleton(() => DeleteEmployeeUseCase(sl()));
  sl.registerLazySingleton(() => GetAttendanceUseCase(sl()));
  sl.registerLazySingleton(() => GetLeaveRequestsUseCase(sl()));
  sl.registerLazySingleton(() => SubmitLeaveUseCase(sl()));
  sl.registerLazySingleton(() => ApproveLeaveUseCase(sl()));
  sl.registerLazySingleton(() => RejectLeaveUseCase(sl()));
  sl.registerLazySingleton(() => GetTasksUseCase(sl()));
  sl.registerLazySingleton(() => GetPayrollUseCase(sl()));

  sl.registerFactory(
    () => AuthCubit(loginUseCase: sl(), registerUseCase: sl()),
  );
  sl.registerFactory(
    () => EmployeeListCubit(
      getEmployeesUseCase: sl(),
      addEmployeeUseCase: sl(),
      updateEmployeeUseCase: sl(),
      deleteEmployeeUseCase: sl(),
    ),
  );
  sl.registerFactory(() => AttendanceCubit(getAttendanceUseCase: sl()));
  sl.registerFactory(
    () => LeaveCubit(
      getLeaveRequestsUseCase: sl(),
      submitLeaveUseCase: sl(),
      approveLeaveUseCase: sl(),
      rejectLeaveUseCase: sl(),
    ),
  );
  sl.registerFactory(() => TaskCubit(getTasksUseCase: sl()));
  sl.registerFactory(() => PayrollCubit(getPayrollUseCase: sl()));
}
