import 'package:equatable/equatable.dart';

class AttendanceEntity extends Equatable {
  final String id;
  final String employeeId;
  final String employeeName;
  final DateTime date;
  final String? checkIn;
  final String? checkOut;
  final String status;

  const AttendanceEntity({
    required this.id,
    required this.employeeId,
    required this.employeeName,
    required this.date,
    this.checkIn,
    this.checkOut,
    required this.status,
  });

  AttendanceEntity copyWith({
    String? id,
    String? employeeId,
    String? employeeName,
    DateTime? date,
    String? checkIn,
    String? checkOut,
    String? status,
  }) {
    return AttendanceEntity(
      id: id ?? this.id,
      employeeId: employeeId ?? this.employeeId,
      employeeName: employeeName ?? this.employeeName,
      date: date ?? this.date,
      checkIn: checkIn ?? this.checkIn,
      checkOut: checkOut ?? this.checkOut,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [id, employeeId, date, status];
}
