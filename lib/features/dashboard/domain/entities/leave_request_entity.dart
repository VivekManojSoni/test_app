import 'package:equatable/equatable.dart';

class LeaveRequestEntity extends Equatable {
  final String id;
  final String employeeId;
  final String employeeName;
  final String department;
  final String leaveType;
  final DateTime startDate;
  final DateTime endDate;
  final String reason;
  final String status;

  const LeaveRequestEntity({
    required this.id,
    required this.employeeId,
    required this.employeeName,
    required this.department,
    required this.leaveType,
    required this.startDate,
    required this.endDate,
    required this.reason,
    required this.status,
  });

  int get durationDays => endDate.difference(startDate).inDays + 1;

  LeaveRequestEntity copyWith({
    String? id,
    String? employeeId,
    String? employeeName,
    String? department,
    String? leaveType,
    DateTime? startDate,
    DateTime? endDate,
    String? reason,
    String? status,
  }) {
    return LeaveRequestEntity(
      id: id ?? this.id,
      employeeId: employeeId ?? this.employeeId,
      employeeName: employeeName ?? this.employeeName,
      department: department ?? this.department,
      leaveType: leaveType ?? this.leaveType,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      reason: reason ?? this.reason,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [id, employeeId, leaveType, startDate, endDate, status];
}
