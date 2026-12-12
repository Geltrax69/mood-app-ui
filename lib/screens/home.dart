import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';

/// Home from the reference: "Hello, Paul 👋", search, the two
/// featured cards (Emotional Balance — black; Calm Relaxation —
/// white), "Special for you" list, and the 4-icon bottom nav.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.mood, required this.onPlay});
  final Mood mood;
  final void Function(String title) onPlay;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Hello, ${Profile.greeting} 👋',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(fontSize: 28),
              ),
            ),
            Pressable(
              onTap: () {},
              child: Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(color: MoodTheme.ink, shape: BoxShape.circle),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    const Icon(Icons.notifications_none, color: Colors.white, size: 22),
                    Positioned(
                      top: 11,
                      right: 11,
                      child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: MoodTheme.sky, shape: BoxShape.circle)),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          height: 52,
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(26)),
          child: const Row(
            children: [
              SizedBox(width: 16),
              Icon(Icons.search, color: MoodTheme.muted),
              SizedBox(width: 8),
              Expanded(child: Text('Search...', style: TextStyle(color: MoodTheme.muted, fontSize: 15))),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _featured(context, featuredSessions[0], height: 168)),
            const SizedBox(width: 12),
            Expanded(child: _featured(context, featuredSessions[1], height: 168)),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(child: Text('Special for you', style: Theme.of(context).textTheme.titleLarge)),
            TextButton(
              onPressed: () {},
              child: const Row(
                children: [Text('See all', style: TextStyle(color: MoodTheme.muted)), Icon(Icons.chevron_right, size: 18, color: MoodTheme.muted)],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        for (final s in specialSessions) ...[
          _special(context, s),
          const SizedBox(height: 12),
        ],
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: mood.softColor, borderRadius: BorderRadius.circular(20)),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  "Today you're feeling ${mood.label.toLowerCase()} — ${mood == Mood.calm ? 'keep it going' : 'a short session can help'}.",
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(width: 12),
              Pressable(
                onTap: () => onPlay('Calm Relaxation'),
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: const BoxDecoration(color: MoodTheme.ink, shape: BoxShape.circle),
                  child: const Icon(Icons.play_arrow, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _featured(BuildContext context, Session s, {required double height}) {
    return Pressable(
      onTap: () => onPlay(s.title.replaceAll('\n', ' ')),
      child: Container(
        height: height,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: s.dark ? MoodTheme.ink : Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                s.title,
                style: TextStyle(color: s.dark ? Colors.white : MoodTheme.ink, fontSize: 19, fontWeight: FontWeight.w800, letterSpacing: -0.3, height: 1.15),
              ),
            ),
            // At 320px a featured card is only ~134px wide, so the
            // duration tag + play button must share that width — the
            // old Row (tag + Spacer + 36px button) overflowed by 28px.
            Row(
              children: [
                Flexible(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                    decoration: BoxDecoration(
                      color: s.dark ? Colors.white.withValues(alpha: 0.15) : MoodTheme.background,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text('${s.minutes} min', maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: s.dark ? Colors.white : MoodTheme.ink, fontSize: 12, fontWeight: FontWeight.w600)),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 32,
                  height: 32,
                  decoration: const BoxDecoration(color: MoodTheme.sky, shape: BoxShape.circle),
                  child: const Icon(Icons.play_arrow, color: MoodTheme.ink, size: 18),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _special(BuildContext context, Session s) {
    final isBlue = s.tint == MoodTheme.skySoft;
    return Pressable(
      onTap: () => onPlay(s.title),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: isBlue ? MoodTheme.skySoft : Colors.white, borderRadius: BorderRadius.circular(20)),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(s.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _tag('${s.minutes} min'),
                      const SizedBox(width: 8),
                      _tag(s.tag),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(color: isBlue ? Colors.white : MoodTheme.sky, shape: BoxShape.circle),
              child: const Icon(Icons.play_arrow, color: MoodTheme.ink),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tag(String label) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.85), borderRadius: BorderRadius.circular(12)),
        child: Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
      );
}
