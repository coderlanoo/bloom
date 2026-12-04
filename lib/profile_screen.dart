import 'package:flutter/material.dart';

const _bgColor = Color(0xFFF5F0E6);
const _greenColor = Color(0xFF526344);
const _greyColor = Color(0xFF777568);
const _avatarBg = Color(0xFFE5E8D9);

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const String _userName = 'Bloom Gardener';
  static const String _email = 'gardener@bloom.app';
  static const String _memberSince = 'December 2026';
  static const String _plantsCount = '3 plants';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      appBar: AppBar(
        backgroundColor: _bgColor,
        foregroundColor: _greenColor,
        title: const Text('Profile'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Center(
            child: CircleAvatar(
              radius: 55,
              backgroundColor: _avatarBg,
              child: Text('🌿', style: TextStyle(fontSize: 50)),
            ),
          ),
          const SizedBox(height: 16),
          const Center(
            child: Text(
              _userName,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: _greenColor,
              ),
            ),
          ),
          const SizedBox(height: 6),
          const Center(
            child: Text(
              'Plant lover',
              style: TextStyle(fontSize: 14, color: _greyColor),
            ),
          ),
          const SizedBox(height: 32),
          Text(
            'Account information',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          const _InfoCard(
            icon: Icons.email_outlined,
            title: 'Email',
            value: _email,
          ),
          const _InfoCard(
            icon: Icons.calendar_today_outlined,
            title: 'Member since',
            value: _memberSince,
          ),
          const _InfoCard(
            icon: Icons.local_florist_outlined,
            title: 'My plants',
            value: _plantsCount,
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(value),
      ),
    );
  }
} 