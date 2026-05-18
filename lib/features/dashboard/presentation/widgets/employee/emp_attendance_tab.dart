import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cubits/attendance_leave_cubit.dart';
import '../../cubits/dashboard_states.dart';
import 'leave_request_dialog.dart';
import 'package:test_app/core/constants/app_colors.dart';

class EmpAttendanceTab extends StatelessWidget {
  const EmpAttendanceTab({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocConsumer<LeaveCubit, LeaveState>(
      listener: (context, state) {
        if (state is LeaveOperationSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors.success,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      },
      builder: (context, leaveState) {
        final leaveRequests = switch (leaveState) {
          LeaveLoaded(:final requests) => requests,
          LeaveOperationSuccess(:final requests) => requests,
          _ => [],
        };

        final approved =
            leaveRequests.where((r) => r.status == 'Approved').length;
        final remaining = 14 - approved;

        return BlocBuilder<AttendanceCubit, AttendanceState>(
          builder: (context, attState) {
            final records = switch (attState) {
              AttendanceLoaded(:final records) => records,
              AttendanceUpdateSuccess(:final records) => records,
              _ => [],
            };

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Leave balance card
                Card(
                  color: theme.colorScheme.primaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Icon(
                          Icons.beach_access,
                          size: 36,
                          color: theme.colorScheme.onPrimaryContainer,
                        ),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Leave Balance',
                              style: theme.textTheme.titleMedium?.copyWith(
                                  color: theme.colorScheme.onPrimaryContainer),
                            ),
                            Text(
                              '$remaining Days Remaining',
                              style: theme.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: theme.colorScheme.onPrimaryContainer,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: () => showDialog(
                    context: context,
                    builder: (_) => BlocProvider.value(
                      value: context.read<LeaveCubit>(),
                      child: const LeaveRequestDialog(),
                    ),
                  ),
                  icon: const Icon(Icons.add_circle_outline),
                  label: const Text('Request Leave'),
                ),
                const SizedBox(height: 24),
                Text('My Leave Requests', style: theme.textTheme.titleLarge),
                const SizedBox(height: 8),
                if (leaveRequests.isEmpty)
                  const Card(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Text('No leave requests yet'),
                    ),
                  ),
                ...leaveRequests.map((req) {
                  final Color c = AppColors.getStatusColor(req.status);
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: Icon(Icons.event_busy, color: c),
                      title: Text(req.leaveType),
                      subtitle: Text(
                        '${req.startDate.day}/${req.startDate.month} → ${req.endDate.day}/${req.endDate.month}  •  ${req.reason}',
                      ),
                      trailing: Chip(
                        label: Text(req.status,
                            style: const TextStyle(fontSize: 11)),
                        backgroundColor: c.withValues(alpha: 0.12),
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 24),
                Text('Attendance History', style: theme.textTheme.titleLarge),
                const SizedBox(height: 8),
                if (attState is AttendanceLoading)
                  const Center(child: CircularProgressIndicator()),
                ...records.map((r) {
                  final Color c = AppColors.getStatusColor(r.status);
                  return ListTile(
                    dense: true,
                    leading: Icon(Icons.circle, color: c, size: 12),
                    title: Text(
                        '${r.date.day}/${r.date.month}/${r.date.year}'),
                    subtitle:
                        Text('${r.checkIn ?? "--"} → ${r.checkOut ?? "--"}'),
                    trailing: Chip(
                      label: Text(r.status,
                          style: const TextStyle(fontSize: 11)),
                      backgroundColor: c.withValues(alpha: 0.12),
                      visualDensity: VisualDensity.compact,
                    ),
                  );
                }),
              ],
            );
          },
        );
      },
    );
  }
}
