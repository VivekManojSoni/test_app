import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/employee_entity.dart';
import '../../domain/usecases/add_employee_usecase.dart';
import '../../domain/usecases/delete_employee_usecase.dart';
import '../../domain/usecases/get_employees_usecase.dart';
import '../../domain/usecases/update_employee_usecase.dart';
import 'employee_list_state.dart';

class EmployeeListCubit extends Cubit<EmployeeListState> {
  final GetEmployeesUseCase getEmployeesUseCase;
  final AddEmployeeUseCase addEmployeeUseCase;
  final UpdateEmployeeUseCase updateEmployeeUseCase;
  final DeleteEmployeeUseCase deleteEmployeeUseCase;

  EmployeeListCubit({
    required this.getEmployeesUseCase,
    required this.addEmployeeUseCase,
    required this.updateEmployeeUseCase,
    required this.deleteEmployeeUseCase,
  }) : super(const EmployeeListInitial());

  List<EmployeeEntity> _currentEmployees = [];

  Future<void> loadEmployees() async {
    emit(const EmployeeListLoading());
    final result = await getEmployeesUseCase.execute();
    result.fold((failure) => emit(EmployeeListError(failure.message)), (
      employees,
    ) {
      _currentEmployees = employees;
      emit(EmployeeListLoaded(employees));
    });
  }

  Future<void> addEmployee(EmployeeEntity employee) async {
    emit(const EmployeeListLoading());
    final result = await addEmployeeUseCase.execute(employee);
    result.fold((failure) => emit(EmployeeListError(failure.message)), (
      newEmployee,
    ) {
      _currentEmployees = [..._currentEmployees, newEmployee];
      emit(
        EmployeeOperationSuccess(
          'Employee added successfully',
          _currentEmployees,
        ),
      );
    });
  }

  Future<void> updateEmployee(EmployeeEntity employee) async {
    emit(const EmployeeListLoading());
    final result = await updateEmployeeUseCase.execute(employee);
    result.fold((failure) => emit(EmployeeListError(failure.message)), (
      updated,
    ) {
      _currentEmployees = _currentEmployees
          .map((e) => e.id == updated.id ? updated : e)
          .toList();
      emit(
        EmployeeOperationSuccess(
          'Employee updated successfully',
          _currentEmployees,
        ),
      );
    });
  }

  Future<void> deleteEmployee(String id) async {
    emit(const EmployeeListLoading());
    final result = await deleteEmployeeUseCase.execute(id);
    result.fold((failure) => emit(EmployeeListError(failure.message)), (_) {
      _currentEmployees = _currentEmployees.where((e) => e.id != id).toList();
      emit(EmployeeOperationSuccess('Employee deleted', _currentEmployees));
    });
  }
}
