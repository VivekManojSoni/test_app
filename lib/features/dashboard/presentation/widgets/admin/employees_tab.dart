import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/core/constants/app_colors.dart';
import '../../../domain/entities/employee_entity.dart';
import '../../cubits/employee_list_cubit.dart';
import '../../cubits/employee_list_state.dart';
import 'add_employee_dialog.dart';
import 'edit_employee_dialog.dart';
import 'employee_card_widget.dart';

class EmployeesTab extends StatelessWidget {
  const EmployeesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EmployeeListCubit, EmployeeListState>(
      listener: (context, state) {
        if (state is EmployeeOperationSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors.success,
              behavior: SnackBarBehavior.floating,
            ),
          );
        } else if (state is EmployeeListError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Theme.of(context).colorScheme.error,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      },
      builder: (context, state) {
        final employees = switch (state) {
          EmployeeListLoaded(:final employees) => employees,
          EmployeeOperationSuccess(:final employees) => employees,
          _ => <EmployeeEntity>[],
        };

        return Scaffold(
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => showDialog(
              context: context,
              builder: (_) => BlocProvider.value(
                value: context.read<EmployeeListCubit>(),
                child: const AddEmployeeDialog(),
              ),
            ),
            icon: const Icon(Icons.person_add_outlined),
            label: const Text('Add Employee'),
          ),
          body: state is EmployeeListLoading
              ? const Center(child: CircularProgressIndicator())
              : employees.isEmpty && state is! EmployeeListInitial
              ? const Center(child: Text('No employees found'))
              : ListView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
                  children: [
                    Text(
                      'Employee Management (${employees.length})',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    ...employees.map(
                      (emp) => EmployeeCardWidget(
                        employee: emp,
                        onEdit: () => showDialog(
                          context: context,
                          builder: (_) => BlocProvider.value(
                            value: context.read<EmployeeListCubit>(),
                            child: EditEmployeeDialog(employee: emp),
                          ),
                        ),
                        onDelete: () => showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: const Text('Confirm Delete'),
                            content: Text(
                              'Are you sure you want to remove ${emp.name}?',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('Cancel'),
                              ),
                              FilledButton(
                                style: FilledButton.styleFrom(
                                  backgroundColor: Theme.of(
                                    context,
                                  ).colorScheme.error,
                                ),
                                onPressed: () {
                                  context
                                      .read<EmployeeListCubit>()
                                      .deleteEmployee(emp.id);
                                  Navigator.pop(context);
                                },
                                child: const Text('Delete'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
        );
      },
    );
  }
}
