import 'package:equatable/equatable.dart';
import '../../domain/entities/attendance_entity.dart';
import '../../domain/entities/leave_request_entity.dart';

abstract class AttendanceState extends Equatable {
  const AttendanceState();
  @override
  List<Object?> get props => [];
}

class AttendanceInitial extends AttendanceState {
  const AttendanceInitial();
}

class AttendanceLoading extends AttendanceState {
  const AttendanceLoading();
}

class AttendanceLoaded extends AttendanceState {
  final List<AttendanceEntity> records;
  const AttendanceLoaded(this.records);
  @override
  List<Object?> get props => [records];
}

class AttendanceError extends AttendanceState {
  final String message;
  const AttendanceError(this.message);
  @override
  List<Object?> get props => [message];
}

class AttendanceUpdateSuccess extends AttendanceState {
  final List<AttendanceEntity> records;
  const AttendanceUpdateSuccess(this.records);
  @override
  List<Object?> get props => [records];
}

abstract class LeaveState extends Equatable {
  const LeaveState();
  @override
  List<Object?> get props => [];
}

class LeaveInitial extends LeaveState {
  const LeaveInitial();
}

class LeaveLoading extends LeaveState {
  const LeaveLoading();
}

class LeaveLoaded extends LeaveState {
  final List<LeaveRequestEntity> requests;
  const LeaveLoaded(this.requests);
  @override
  List<Object?> get props => [requests];
}

class LeaveError extends LeaveState {
  final String message;
  const LeaveError(this.message);
  @override
  List<Object?> get props => [message];
}

class LeaveOperationSuccess extends LeaveState {
  final String message;
  final List<LeaveRequestEntity> requests;
  const LeaveOperationSuccess(this.message, this.requests);
  @override
  List<Object?> get props => [message, requests];
}
