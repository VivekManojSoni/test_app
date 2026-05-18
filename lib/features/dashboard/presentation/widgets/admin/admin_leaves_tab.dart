import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/core/constants/app_colors.dart';
import '../../cubits/attendance_leave_cubit.dart';
import '../../cubits/dashboard_states.dart';
import 'leave_card_widget.dart';

class AdminLeavesTab extends StatelessWidget {
  const AdminLeavesTab({super.key});

  Color _statusColor(String status) {
    return AppColors.getStatusColor(status);
  }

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
      builder: (context, state) {
        if (state is LeaveLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        final requests = switch (state) {
          LeaveLoaded(:final requests) => requests,
          LeaveOperationSuccess(:final requests) => requests,
          _ => [],
        };

        final pending = requests.where((r) => r.status == 'Pending').toList();
        final others = requests.where((r) => r.status != 'Pending').toList();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Pending Requests (${pending.length})',
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            if (pending.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Center(child: Text('No pending leave requests 🎉')),
                ),
              ),
            ...pending.map(
              (req) => LeaveCardWidget(
                request: req,
                showActions: true,
                onApprove: () =>
                    context.read<LeaveCubit>().approveLeave(req.id),
                onReject: () => context.read<LeaveCubit>().rejectLeave(req.id),
                statusColor: _statusColor(req.status),
              ),
            ),
            if (others.isNotEmpty) ...[
              const SizedBox(height: 24),
              Text(
                'Past Requests (${others.length})',
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              ...others.map(
                (req) => LeaveCardWidget(
                  request: req,
                  showActions: false,
                  statusColor: _statusColor(req.status),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}
