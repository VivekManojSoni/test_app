import 'package:equatable/equatable.dart';
import '../../domain/entities/employee_entity.dart';

abstract class EmployeeListState extends Equatable {
  const EmployeeListState();
  @override
  List<Object?> get props => [];
}

class EmployeeListInitial extends EmployeeListState {
  const EmployeeListInitial();
}

class EmployeeListLoading extends EmployeeListState {
  const EmployeeListLoading();
}

class EmployeeListLoaded extends EmployeeListState {
  final List<EmployeeEntity> employees;
  const EmployeeListLoaded(this.employees);
  @override
  List<Object?> get props => [employees];
}

class EmployeeListError extends EmployeeListState {
  final String message;
  const EmployeeListError(this.message);
  @override
  List<Object?> get props => [message];
}

class EmployeeOperationSuccess extends EmployeeListState {
  final String message;
  final List<EmployeeEntity> employees;
  const EmployeeOperationSuccess(this.message, this.employees);
  @override
  List<Object?> get props => [message, employees];
}
