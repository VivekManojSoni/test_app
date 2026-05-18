import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/constants/app_constants.dart';
import '../../../domain/entities/employee_entity.dart';
import '../../cubits/employee_list_cubit.dart';
import '../../cubits/employee_list_state.dart';

class DepartmentsTab extends StatelessWidget {
  const DepartmentsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BlocBuilder<EmployeeListCubit, EmployeeListState>(
      builder: (context, state) {
        final employees = switch (state) {
          EmployeeListLoaded(:final employees) => employees,
          EmployeeOperationSuccess(:final employees) => employees,
          _ => <EmployeeEntity>[],
        };

        final deptMap = <String, int>{};
        for (final dept in AppConstants.departments) {
          deptMap[dept] = employees.where((e) => e.department == dept).length;
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Department Management', style: theme.textTheme.titleLarge),
            const SizedBox(height: 16),
            ...deptMap.entries.map(
              (entry) => Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: theme.colorScheme.secondaryContainer,
                    child: Icon(
                      Icons.domain,
                      color: theme.colorScheme.onSecondaryContainer,
                    ),
                  ),
                  title: Text(
                    entry.key,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text('${entry.value} employee(s) assigned'),
                  trailing: Chip(
                    label: Text('${entry.value}'),
                    backgroundColor: theme.colorScheme.primaryContainer,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
