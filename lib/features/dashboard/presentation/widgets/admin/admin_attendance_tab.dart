import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/core/constants/app_colors.dart';
import '../../cubits/attendance_leave_cubit.dart';
import '../../cubits/dashboard_states.dart';

class AdminAttendanceTab extends StatelessWidget {
  const AdminAttendanceTab({super.key});

  Color _statusColor(String status) {
    return AppColors.getStatusColor(status);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BlocBuilder<AttendanceCubit, AttendanceState>(
      builder: (context, state) {
        if (state is AttendanceLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is AttendanceError) {
          return Center(child: Text(state.message));
        }

        final records = switch (state) {
          AttendanceLoaded(:final records) => records,
          AttendanceUpdateSuccess(:final records) => records,
          _ => [],
        };

        final today = DateTime.now();
        final todayRecords = records
            .where(
              (r) =>
                  r.date.year == today.year &&
                  r.date.month == today.month &&
                  r.date.day == today.day,
            )
            .toList();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Today's Attendance", style: theme.textTheme.titleLarge),
                Text(
                  '${todayRecords.length} records',
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Card(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  headingRowColor: WidgetStateProperty.all(
                    theme.colorScheme.primaryContainer.withValues(alpha: 0.3),
                  ),
                  columns: const [
                    DataColumn(label: Text('Employee')),
                    DataColumn(label: Text('Check In')),
                    DataColumn(label: Text('Check Out')),
                    DataColumn(label: Text('Status')),
                    DataColumn(label: Text('Action')),
                  ],
                  rows: todayRecords.map((r) {
                    return DataRow(
                      cells: [
                        DataCell(Text(r.employeeName)),
                        DataCell(Text(r.checkIn ?? '--:--')),
                        DataCell(Text(r.checkOut ?? '--:--')),
                        DataCell(
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: _statusColor(
                                r.status,
                              ).withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              r.status,
                              style: TextStyle(
                                color: _statusColor(r.status),
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                        DataCell(
                          TextButton(
                            onPressed: () {
                              const statuses = [
                                'Present',
                                'Absent',
                                'Late',
                                'On Leave',
                              ];
                              final nextIdx =
                                  (statuses.indexOf(r.status) + 1) %
                                  statuses.length;
                              context.read<AttendanceCubit>().updateRecord(
                                r.copyWith(status: statuses[nextIdx]),
                              );
                            },
                            child: const Text('Edit'),
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'All Records (${records.length})',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            ...records.map(
              (r) => ListTile(
                dense: true,
                leading: Icon(
                  Icons.circle,
                  color: _statusColor(r.status),
                  size: 12,
                ),
                title: Text(r.employeeName),
                subtitle: Text(
                  '${r.date.day}/${r.date.month}/${r.date.year}  •  ${r.checkIn ?? "--"} → ${r.checkOut ?? "--"}',
                ),
                trailing: Chip(
                  label: Text(r.status, style: const TextStyle(fontSize: 11)),
                  backgroundColor: _statusColor(
                    r.status,
                  ).withValues(alpha: 0.12),
                  visualDensity: VisualDensity.compact,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
