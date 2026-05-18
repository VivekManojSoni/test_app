import '../../domain/entities/user_entity.dart';

class UserModel {
  final String id;
  final String username;
  final String email;
  final String role;
  final String employeeId;
  final String passwordHash;

  const UserModel({
    required this.id,
    required this.username,
    required this.email,
    required this.role,
    required this.employeeId,
    required this.passwordHash,
  });

  UserEntity toEntity() => UserEntity(
    id: id,
    username: username,
    email: email,
    role: role,
    employeeId: employeeId,
  );

  factory UserModel.fromMap(Map<String, dynamic> map) => UserModel(
    id: map['id'] as String,
    username: map['username'] as String,
    email: map['email'] as String,
    role: map['role'] as String,
    employeeId: map['employeeId'] as String,
    passwordHash: map['passwordHash'] as String,
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'username': username,
    'email': email,
    'role': role,
    'employeeId': employeeId,
    'passwordHash': passwordHash,
  };
}
