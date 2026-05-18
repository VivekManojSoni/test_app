import 'package:equatable/equatable.dart';

class TaskEntity extends Equatable {
  final String id;
  final String employeeId;
  final String title;
  final String description;
  final String deadline;
  final String status;
  final double progress;

  const TaskEntity({
    required this.id,
    required this.employeeId,
    required this.title,
    required this.description,
    required this.deadline,
    required this.status,
    required this.progress,
  });

  TaskEntity copyWith({
    String? id,
    String? employeeId,
    String? title,
    String? description,
    String? deadline,
    String? status,
    double? progress,
  }) {
    return TaskEntity(
      id: id ?? this.id,
      employeeId: employeeId ?? this.employeeId,
      title: title ?? this.title,
      description: description ?? this.description,
      deadline: deadline ?? this.deadline,
      status: status ?? this.status,
      progress: progress ?? this.progress,
    );
  }

  @override
  List<Object?> get props => [id, employeeId, title, status, progress];
}
