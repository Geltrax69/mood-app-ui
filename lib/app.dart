import 'package:flutter/material.dart';
import 'data.dart';
import 'screens/checkin.dart';
import 'screens/home.dart';
import 'screens/profile.dart';
import 'theme.dart';

/// Shell: check-in flow first (mood → worries), then the tabbed app.
/// Bottom-nav switches are instant — no animation for a control
/// tapped dozens of times a day (emil-design-eng decision framework).
/// Screen changes (check-in → home, play) use a 250ms ease-out.
class MoodApp extends StatefulWidget {
  const MoodApp({super.key});
  @override
  State<MoodApp> createState() => _MoodAppState();
}

class _MoodAppState extends State<MoodApp> {
  var _checkedIn = false;
  var _mood = Mood.happy;
  var _tab = 0;
  String? _playing;

  void _finishCheckIn(Mood mood, Set<String> worries) {
    setState(() {
      _mood = mood;
      _checkedIn = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!_checkedIn) {
      return CheckInFlow(onDone: _finishCheckIn);
    }
    final pages = [
      HomeScreen(mood: _mood, onPlay: (title) => setState(() => _playing = title)),
      const _Placeholder(title: 'Sessions', icon: Icons.play_circle_outline),
      const _Placeholder(title: 'Journal', icon: Icons.menu_book_outlined),
      ProfileScreen(mood: _mood),
    ];
    return Scaffold(
      body: SafeArea(child: pages[_tab]),
      bottomNavigationBar: BottomNavigationBar(
        elevation: 0, // flat, as in the reference — the default shadow
        // renders as a solid black bar above the nav in goldens
        // and is not in the design.
        currentIndex: _tab,
        onTap: (i) => setState(() => _tab = i),
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: MoodTheme.ink,
        unselectedItemColor: MoodTheme.muted,
        selectedLabelStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
        unselectedLabelStyle: const TextStyle(fontSize: 11),
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home_outlined),
            activeIcon: _activeIcon(Icons.home, 'Home'),
            label: 'Home',
          ),
          const BottomNavigationBarItem(icon: Icon(Icons.play_arrow_outlined), label: ''),
          const BottomNavigationBarItem(icon: Icon(Icons.menu_book_outlined), label: ''),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person_outline),
            activeIcon: _activeIcon(Icons.person, 'Profile'),
            label: 'Profile',
          ),
        ],
      ),
      bottomSheet: _playing == null
          ? null
          : Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
              decoration: const BoxDecoration(
                color: MoodTheme.ink,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(color: MoodTheme.sky, shape: BoxShape.circle),
                    child: const Icon(Icons.play_arrow, color: MoodTheme.ink),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Playing — $_playing',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
                    ),
                  ),
                  IconButton(
                    onPressed: () => setState(() => _playing = null),
                    icon: const Icon(Icons.close, color: Colors.white),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _activeIcon(IconData icon, String label) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(color: MoodTheme.skySoft, borderRadius: BorderRadius.circular(12)),
        child: Icon(icon, size: 22),
      );
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({required this.title, required this.icon});
  final String title;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 48, color: MoodTheme.muted),
          const SizedBox(height: 12),
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 4),
          const Text('Coming soon in this UI build.', style: TextStyle(color: MoodTheme.muted)),
        ],
      ),
    );
  }
}
