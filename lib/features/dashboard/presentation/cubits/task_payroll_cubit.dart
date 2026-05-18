import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/payroll_entity.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/usecases/task_payroll_usecases.dart';

abstract class TaskState extends Equatable {
  const TaskState();
  @override
  List<Object?> get props => [];
}

class TaskInitial extends TaskState {
  const TaskInitial();
}

class TaskLoading extends TaskState {
  const TaskLoading();
}

class TaskLoaded extends TaskState {
  final List<TaskEntity> tasks;
  const TaskLoaded(this.tasks);
  @override
  List<Object?> get props => [tasks];
}

class TaskError extends TaskState {
  final String message;
  const TaskError(this.message);
  @override
  List<Object?> get props => [message];
}

class TaskUpdateSuccess extends TaskState {
  final List<TaskEntity> tasks;
  const TaskUpdateSuccess(this.tasks);
  @override
  List<Object?> get props => [tasks];
}

abstract class PayrollState extends Equatable {
  const PayrollState();
  @override
  List<Object?> get props => [];
}

class PayrollInitial extends PayrollState {
  const PayrollInitial();
}

class PayrollLoading extends PayrollState {
  const PayrollLoading();
}

class PayrollLoaded extends PayrollState {
  final List<PayrollEntity> records;
  const PayrollLoaded(this.records);
  @override
  List<Object?> get props => [records];
}

class PayrollError extends PayrollState {
  final String message;
  const PayrollError(this.message);
  @override
  List<Object?> get props => [message];
}

class TaskCubit extends Cubit<TaskState> {
  final GetTasksUseCase getTasksUseCase;

  TaskCubit({required this.getTasksUseCase}) : super(const TaskInitial());

  List<TaskEntity> _tasks = [];

  Future<void> loadTasks(String employeeId) async {
    emit(const TaskLoading());
    final result = await getTasksUseCase.execute(employeeId);
    result.fold((f) => emit(TaskError(f.message)), (tasks) {
      _tasks = tasks;
      emit(TaskLoaded(tasks));
    });
  }

  Future<void> updateTask(TaskEntity task) async {
    final result = await getTasksUseCase.updateTask(task);
    result.fold((f) => emit(TaskError(f.message)), (updated) {
      _tasks = _tasks.map((t) => t.id == updated.id ? updated : t).toList();
      emit(TaskUpdateSuccess(_tasks));
    });
  }
}

class PayrollCubit extends Cubit<PayrollState> {
  final GetPayrollUseCase getPayrollUseCase;

  PayrollCubit({required this.getPayrollUseCase})
    : super(const PayrollInitial());

  Future<void> loadPayroll(String employeeId) async {
    emit(const PayrollLoading());
    final result = await getPayrollUseCase.execute(employeeId);
    result.fold(
      (f) => emit(PayrollError(f.message)),
      (records) => emit(PayrollLoaded(records)),
    );
  }
}
