import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/features/auth/presentation/cubits/auth_cubit.dart';
import 'package:test_app/features/auth/presentation/cubits/auth_state.dart';
import 'info_tile_widget.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    String username = 'John Doe';
    const String role = 'Software Engineer';
    final authState = context.watch<AuthCubit>().state;
    if (authState is AuthAuthenticated) {
      username = authState.user.username;
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 48,
                  backgroundColor: theme.colorScheme.primaryContainer,
                  child: Text(
                    username.isNotEmpty ? username[0].toUpperCase() : 'E',
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.onPrimaryContainer,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(username, style: theme.textTheme.headlineSmall),
                Text(
                  role,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 24),
                const Divider(),
                const InfoTileWidget(
                  icon: Icons.badge,
                  title: 'Employee ID',
                  value: 'EMP-2026-001',
                ),
                const InfoTileWidget(
                  icon: Icons.business,
                  title: 'Department',
                  value: 'Engineering',
                ),
                const InfoTileWidget(
                  icon: Icons.email_outlined,
                  title: 'Email',
                  value: 'john.doe@company.com',
                ),
                const InfoTileWidget(
                  icon: Icons.phone_outlined,
                  title: 'Phone',
                  value: '+1 234 567 8900',
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Edit profile coming soon')),
                    );
                  },
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text('Edit Profile'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
