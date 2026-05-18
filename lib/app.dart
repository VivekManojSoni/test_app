import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'dependency_injection/dependency_injection.dart';
import 'features/auth/presentation/cubits/auth_cubit.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/dashboard/presentation/cubits/attendance_leave_cubit.dart';
import 'features/dashboard/presentation/cubits/employee_list_cubit.dart';
import 'features/dashboard/presentation/cubits/task_payroll_cubit.dart';
import 'features/dashboard/presentation/pages/admin_dashboard_page.dart';
import 'features/dashboard/presentation/pages/employee_dashboard_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(create: (_) => sl<AuthCubit>()),
        BlocProvider<EmployeeListCubit>(create: (_) => sl<EmployeeListCubit>()),
        BlocProvider<AttendanceCubit>(create: (_) => sl<AttendanceCubit>()),
        BlocProvider<LeaveCubit>(create: (_) => sl<LeaveCubit>()),
        BlocProvider<TaskCubit>(create: (_) => sl<TaskCubit>()),
        BlocProvider<PayrollCubit>(create: (_) => sl<PayrollCubit>()),
      ],
      child: MaterialApp(
        title: 'Employee Management System',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: ThemeMode.system,
        initialRoute: AppRoutes.login,
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case AppRoutes.login:
              return MaterialPageRoute(builder: (_) => const LoginPage());
            case AppRoutes.adminDashboard:
              return MaterialPageRoute(
                  builder: (_) => const AdminDashboardPage());
            case AppRoutes.employeeDashboard:
              return MaterialPageRoute(
                  builder: (_) => const EmployeeDashboardPage());
            default:
              return MaterialPageRoute(builder: (_) => const LoginPage());
          }
        },
      ),
    );
  }
}
