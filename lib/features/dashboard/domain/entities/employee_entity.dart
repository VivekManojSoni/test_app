import 'package:equatable/equatable.dart';

class EmployeeEntity extends Equatable {
  final String id;
  final String name;
  final String employeeId;
  final String department;
  final String role;
  final String email;
  final String phone;
  final String status;
  final String? avatarInitials;

  const EmployeeEntity({
    required this.id,
    required this.name,
    required this.employeeId,
    required this.department,
    required this.role,
    required this.email,
    required this.phone,
    required this.status,
    this.avatarInitials,
  });

  String get initials {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    return name.isNotEmpty ? name[0].toUpperCase() : '?';
  }

  EmployeeEntity copyWith({
    String? id,
    String? name,
    String? employeeId,
    String? department,
    String? role,
    String? email,
    String? phone,
    String? status,
    String? avatarInitials,
  }) {
    return EmployeeEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      employeeId: employeeId ?? this.employeeId,
      department: department ?? this.department,
      role: role ?? this.role,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      status: status ?? this.status,
      avatarInitials: avatarInitials ?? this.avatarInitials,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        employeeId,
        department,
        role,
        email,
        phone,
        status,
      ];
}
