import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/attendance_leave_cubit.dart';
import '../cubits/employee_list_cubit.dart';
import '../../../auth/presentation/cubits/auth_cubit.dart';
import '../../../auth/presentation/pages/login_page.dart';
import '../widgets/admin/employees_tab.dart';
import '../widgets/admin/departments_tab.dart';
import '../widgets/admin/admin_attendance_tab.dart';
import '../widgets/admin/admin_leaves_tab.dart';

class AdminDashboardPage extends StatefulWidget {
  const AdminDashboardPage({super.key});

  @override
  State<AdminDashboardPage> createState() => _AdminDashboardPageState();
}

class _AdminDashboardPageState extends State<AdminDashboardPage> {
  int _selectedIndex = 0;

  static const _tabs = [
    EmployeesTab(),
    DepartmentsTab(),
    AdminAttendanceTab(),
    AdminLeavesTab(),
  ];

  static const _navItems = [
    NavigationDestination(
      icon: Icon(Icons.people_outline),
      selectedIcon: Icon(Icons.people),
      label: 'Employees',
    ),
    NavigationDestination(
      icon: Icon(Icons.domain_outlined),
      selectedIcon: Icon(Icons.domain),
      label: 'Departments',
    ),
    NavigationDestination(
      icon: Icon(Icons.co_present_outlined),
      selectedIcon: Icon(Icons.co_present),
      label: 'Attendance',
    ),
    NavigationDestination(
      icon: Icon(Icons.fact_check_outlined),
      selectedIcon: Icon(Icons.fact_check),
      label: 'Leaves',
    ),
  ];

  @override
  void initState() {
    super.initState();
    context.read<EmployeeListCubit>().loadEmployees();
    context.read<AttendanceCubit>().loadAll();
    context.read<LeaveCubit>().loadAll();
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
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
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
