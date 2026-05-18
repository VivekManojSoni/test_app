import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/core/constants/app_colors.dart';
import '../../../domain/entities/task_entity.dart';
import '../../cubits/task_payroll_cubit.dart';

class TasksTab extends StatelessWidget {
  const TasksTab({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BlocBuilder<TaskCubit, TaskState>(
      builder: (context, state) {
        if (state is TaskLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is TaskError) {
          return Center(child: Text(state.message));
        }
        final tasks = switch (state) {
          TaskLoaded(:final tasks) => tasks,
          TaskUpdateSuccess(:final tasks) => tasks,
          _ => <TaskEntity>[],
        };

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'My Tasks (${tasks.length})',
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            ...tasks.map((task) => _TaskCard(task: task)),
          ],
        );
      },
    );
  }
}

class _TaskCard extends StatelessWidget {
  final TaskEntity task;
  const _TaskCard({required this.task});

  Color _statusColor(String s) => AppColors.getStatusColor(s);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    task.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _statusColor(task.status).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    task.status,
                    style: TextStyle(
                      color: _statusColor(task.status),
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              task.description,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.schedule, size: 14, color: AppColors.grey500),
                const SizedBox(width: 4),
                Text(
                  'Deadline: ${task.deadline}',
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: LinearProgressIndicator(
                    value: task.progress,
                    borderRadius: BorderRadius.circular(4),
                    backgroundColor: theme.colorScheme.surfaceContainerHighest,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '${(task.progress * 100).toInt()}%',
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  if (task.status != 'Completed') {
                    context.read<TaskCubit>().updateTask(
                      task.copyWith(
                        status: task.status == 'Pending'
                            ? 'In Progress'
                            : 'Completed',
                        progress: task.status == 'Pending' ? 0.5 : 1.0,
                      ),
                    );
                  }
                },
                child: Text(
                  task.status == 'Completed'
                      ? '✓ Done'
                      : task.status == 'Pending'
                      ? 'Start Task'
                      : 'Mark Complete',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
