import 'package:flutter/material.dart';

const _bgColor = Color(0xFFF5F0E6);
const _greenColor = Color(0xFF526344);
const _greyColor = Color(0xFF777568);
const _avatarBg = Color(0xFFE5E8D9);

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _userName = 'Bloom Gardener';

  static const String _email = 'gardener@bloom.app';
  static const String _memberSince = 'December 2026';
  static const String _plantsCount = '3 plants';

  Future<void> _editName() async {
    final controller = TextEditingController(text: _userName);
    final newName = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: _bgColor,
        title: const Text('Edit name'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Enter your name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () =>
                Navigator.pop(dialogContext, controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (newName != null && newName.isNotEmpty) {
      setState(() => _userName = newName);
    }
  }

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
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  _userName,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: _greenColor,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.edit_outlined, color: _greenColor),
                onPressed: _editName,
              ),
            ],
          ),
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