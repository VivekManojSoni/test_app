import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cubits/task_payroll_cubit.dart';

class PayrollTab extends StatelessWidget {
  const PayrollTab({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BlocBuilder<PayrollCubit, PayrollState>(
      builder: (context, state) {
        if (state is PayrollLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is PayrollError) {
          return Center(child: Text(state.message));
        }
        final records = state is PayrollLoaded ? state.records : [];

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (records.isNotEmpty) ...[
              Card(
                color: theme.colorScheme.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Last Paycheck',
                        style: theme.textTheme.titleMedium?.copyWith(
                            color: theme.colorScheme.onPrimaryContainer),
                      ),
                      Text(
                        records.first.month,
                        style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onPrimaryContainer
                                .withValues(alpha: 0.7)),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '\$${records.first.netSalary.toStringAsFixed(2)}',
                        style: theme.textTheme.displaySmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: theme.colorScheme.onPrimaryContainer,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Gross: \$${records.first.grossSalary.toStringAsFixed(2)}  •  Deductions: \$${records.first.deductions.toStringAsFixed(2)}',
                        style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onPrimaryContainer
                                .withValues(alpha: 0.8)),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text('Payment History', style: theme.textTheme.titleLarge),
              const SizedBox(height: 8),
            ],
            ...records.map(
              (p) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: theme.colorScheme.secondaryContainer,
                    child: const Icon(Icons.receipt_long_outlined),
                  ),
                  title: Text(p.month),
                  subtitle: Text(
                      'Net: \$${p.netSalary.toStringAsFixed(2)}  •  Deductions: \$${p.deductions.toStringAsFixed(2)}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.download_outlined),
                    onPressed: () =>
                        ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Downloading ${p.month} pay stub...'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    ),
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
