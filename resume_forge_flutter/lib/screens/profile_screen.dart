import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../features/auth_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            onPressed: () => _showComingSoon(context),
            icon: const Icon(Icons.settings),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 24),
            const CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=user'),
            ),
            const SizedBox(height: 16),
            Text(
              'Luca Rossi',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const Text('Software Engineer | luca.rossi@example.com'),
            const SizedBox(height: 32),
            _buildProfileItem(context, Icons.person_outline, 'Personal Information'),
            _buildProfileItem(context, Icons.payment_outlined, 'Subscription & Billing'),
            _buildProfileItem(context, Icons.security_outlined, 'Password & Security'),
            _buildProfileItem(context, Icons.help_outline, 'Help & Support'),
            _buildProfileItem(context, Icons.policy_outlined, 'Privacy Policy'),
            const Divider(indent: 24, endIndent: 24, height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: SizedBox(
                width: double.infinity,
                child: TextButton.icon(
                  onPressed: () => context.read<AuthProvider>().logout(),
                  icon: const Icon(Icons.logout, color: Colors.red),
                  label: const Text('Logout', style: TextStyle(color: Colors.red)),
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Version 1.0.0',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileItem(BuildContext context, IconData icon, String title) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right, size: 20),
      onTap: () => _showComingSoon(context),
      contentPadding: const EdgeInsets.symmetric(horizontal: 24),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('This profile option is coming soon.')),
    );
  }
}
