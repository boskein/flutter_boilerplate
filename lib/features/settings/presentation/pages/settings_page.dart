import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../bloc/theme_bloc.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          // Theme Section
          const _SectionHeader(title: 'Appearance'),
          BlocBuilder<ThemeBloc, ThemeState>(
            builder: (context, state) {
              return Column(
                children: [
                  RadioListTile<ThemeMode>(
                    title: const Text('Light'),
                    secondary: const Icon(Icons.light_mode),
                    value: ThemeMode.light,
                    groupValue: state.themeMode,
                    onChanged: (mode) => context.read<ThemeBloc>().add(ThemeChanged(mode!)),
                  ),
                  RadioListTile<ThemeMode>(
                    title: const Text('Dark'),
                    secondary: const Icon(Icons.dark_mode),
                    value: ThemeMode.dark,
                    groupValue: state.themeMode,
                    onChanged: (mode) => context.read<ThemeBloc>().add(ThemeChanged(mode!)),
                  ),
                  RadioListTile<ThemeMode>(
                    title: const Text('System'),
                    secondary: const Icon(Icons.settings_brightness),
                    value: ThemeMode.system,
                    groupValue: state.themeMode,
                    onChanged: (mode) => context.read<ThemeBloc>().add(ThemeChanged(mode!)),
                  ),
                ],
              );
            },
          ),
          const Divider(),

          // Account Section
          const _SectionHeader(title: 'Account'),
          BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              if (state is AuthAuthenticated) {
                return ListTile(
                  leading: state.user.photoUrl != null
                      ? CircleAvatar(backgroundImage: NetworkImage(state.user.photoUrl!))
                      : const CircleAvatar(child: Icon(Icons.person)),
                  title: Text(state.user.displayName ?? 'User'),
                  subtitle: Text(state.user.email),
                );
              }
              return const SizedBox.shrink();
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Sign Out', style: TextStyle(color: Colors.red)),
            onTap: () => context.read<AuthBloc>().add(AuthSignOutRequested()),
          ),

          const Divider(),

          // About Section
          const _SectionHeader(title: 'About'),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Version'),
            subtitle: Text('1.0.0'),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }
}
