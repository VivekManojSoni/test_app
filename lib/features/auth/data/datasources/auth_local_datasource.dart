import 'package:uuid/uuid.dart';
import '../models/user_model.dart';

/// In-memory mock data source simulating a backend.
/// In a real app, this would be replaced by an HTTP/Supabase/Firebase datasource.
class AuthLocalDataSource {
  static const _uuid = Uuid();

  // Seeded mock users
  final List<UserModel> _users = [
    const UserModel(
      id: 'user-admin-001',
      username: 'admin',
      email: 'admin@company.com',
      role: 'Admin',
      employeeId: 'EMP-ADMIN',
      passwordHash: 'admin123',
    ),
    const UserModel(
      id: 'user-emp-001',
      username: 'john.doe',
      email: 'john.doe@company.com',
      role: 'Employee',
      employeeId: 'EMP-2026-001',
      passwordHash: 'emp123',
    ),
    const UserModel(
      id: 'user-emp-002',
      username: 'jane.smith',
      email: 'jane.smith@company.com',
      role: 'Manager',
      employeeId: 'EMP-2026-002',
      passwordHash: 'emp123',
    ),
  ];

  Future<UserModel> login(String username, String password) async {
    await Future.delayed(const Duration(milliseconds: 600));
    try {
      return _users.firstWhere(
        (u) => u.username == username && u.passwordHash == password,
      );
    } catch (_) {
      throw Exception('Invalid username or password');
    }
  }

  Future<UserModel> register({
    required String username,
    required String password,
    required String email,
    required String employeeId,
    required String department,
  }) async {
    await Future.delayed(const Duration(milliseconds: 600));

    final exists = _users.any(
      (u) => u.username == username || u.email == email,
    );
    if (exists) {
      throw Exception('Username or email already exists');
    }

    final newUser = UserModel(
      id: _uuid.v4(),
      username: username,
      email: email,
      role: 'Employee',
      employeeId: employeeId,
      passwordHash: password,
    );
    _users.add(newUser);
    return newUser;
  }
}
