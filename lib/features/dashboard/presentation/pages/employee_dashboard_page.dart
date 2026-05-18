import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/attendance_leave_cubit.dart';
import '../cubits/task_payroll_cubit.dart';
import '../../../auth/presentation/cubits/auth_cubit.dart';
import '../../../auth/presentation/cubits/auth_state.dart';
import '../../../auth/presentation/pages/login_page.dart';
import '../widgets/employee/profile_tab.dart';
import '../widgets/employee/emp_attendance_tab.dart';
import '../widgets/employee/payroll_tab.dart';
import '../widgets/employee/tasks_tab.dart';

class EmployeeDashboardPage extends StatefulWidget {
  const EmployeeDashboardPage({super.key});

  @override
  State<EmployeeDashboardPage> createState() => _EmployeeDashboardPageState();
}

class _EmployeeDashboardPageState extends State<EmployeeDashboardPage> {
  int _selectedIndex = 0;
  static const _empId = 'emp-001'; // Logged-in employee ID (mock)

  static const _tabs = [
    ProfileTab(),
    EmpAttendanceTab(),
    PayrollTab(),
    TasksTab(),
  ];

  static const _navItems = [
    NavigationDestination(
      icon: Icon(Icons.person_outline),
      selectedIcon: Icon(Icons.person),
      label: 'Profile',
    ),
    NavigationDestination(
      icon: Icon(Icons.event_note_outlined),
      selectedIcon: Icon(Icons.event_note),
      label: 'Attendance',
    ),
    NavigationDestination(
      icon: Icon(Icons.payments_outlined),
      selectedIcon: Icon(Icons.payments),
      label: 'Payroll',
    ),
    NavigationDestination(
      icon: Icon(Icons.assignment_outlined),
      selectedIcon: Icon(Icons.assignment),
      label: 'Tasks',
    ),
  ];

  @override
  void initState() {
    super.initState();
    context.read<AttendanceCubit>().loadForEmployee(_empId);
    context.read<LeaveCubit>().loadForEmployee(_empId);
    context.read<TaskCubit>().loadTasks(_empId);
    context.read<PayrollCubit>().loadPayroll(_empId);
  }

  void _logout() {
    context.read<AuthCubit>().logout();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    String username = 'Employee';
    final authState = context.watch<AuthCubit>().state;
    if (authState is AuthAuthenticated) username = authState.user.username;

    return Scaffold(
      appBar: AppBar(
        title: Text('Hello, $username 👋'),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            onPressed: _logout,
            tooltip: 'Logout',
          ),
        ],
      ),
      body: _tabs[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (i) => setState(() => _selectedIndex = i),
        destinations: _navItems,
      ),
    );
  }
}
