import 'package:flutter/material.dart';
import '../chart.dart';
import '../data.dart';
import '../theme.dart';

/// Profile from the reference: avatar + name, Mon–Sun mood chart
/// with Calm/Happy tags, the quote card, and Settings / Language /
/// FAQ rows.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.mood});
  final Mood mood;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
      children: [
        Center(
          child: Column(
            children: [
              Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  color: mood.softColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3),
                ),
                alignment: Alignment.center,
                child: const Text('PW', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
              ),
              const SizedBox(height: 12),
              Text(Profile.name, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 4),
              Text('Feeling ${mood.label.toLowerCase()} today', style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Your week', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                const SizedBox(height: 14),
                const MoodChart(),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: MoodTheme.ink, borderRadius: BorderRadius.circular(20)),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(color: MoodTheme.sky, borderRadius: BorderRadius.circular(12)),
                alignment: Alignment.center,
                child: const Text('”', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, height: 1)),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  Profile.quote,
                  style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600, height: 1.35),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Column(
            children: [
              _row(Icons.settings_outlined, 'Settings'),
              _divider(),
              _row(Icons.language_outlined, 'Language'),
              _divider(),
              _row(Icons.help_outline, 'FAQ'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _row(IconData icon, String label) => Pressable(
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Icon(icon, size: 22),
              const SizedBox(width: 12),
              Expanded(child: Text(label, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600))),
              const Icon(Icons.chevron_right, color: MoodTheme.muted),
            ],
          ),
        ),
      );

  Widget _divider() => Divider(height: 1, indent: 50, color: Colors.grey.shade200);
}
