import 'package:equatable/equatable.dart';

class PayrollEntity extends Equatable {
  final String id;
  final String employeeId;
  final String month;
  final double grossSalary;
  final double deductions;
  final double netSalary;

  const PayrollEntity({
    required this.id,
    required this.employeeId,
    required this.month,
    required this.grossSalary,
    required this.deductions,
    required this.netSalary,
  });

  @override
  List<Object?> get props => [id, employeeId, month];
}
