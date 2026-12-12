import 'package:flutter/material.dart';
import '../data.dart';
import '../face.dart';
import '../theme.dart';

/// The two onboarding screens from the reference, on the dark
/// background: (1) "How do you feel today?" — face + mood chips,
/// (2) "What's worrying you?" — multi-select worry chips.
/// Skip and Next are always reachable; Next is disabled until a
/// mood is picked on step 1 (a Next that does nothing is a dead end).
class CheckInFlow extends StatefulWidget {
  const CheckInFlow({super.key, required this.onDone});
  final void Function(Mood mood, Set<String> worries) onDone;
  @override
  State<CheckInFlow> createState() => _CheckInFlowState();
}

class _CheckInFlowState extends State<CheckInFlow> {
  var _step = 0;
  var _mood = Mood.happy;
  final _worries = <String>{'Anxiety'};

  void _next() {
    if (_step == 0) {
      setState(() => _step = 1);
    } else {
      widget.onDone(_mood, _worries);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MoodTheme.ink,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CheckInProgress(step: _step),
              const SizedBox(height: 20),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  switchInCurve: const Cubic(0.23, 1, 0.32, 1),
                  switchOutCurve: const Cubic(0.23, 1, 0.32, 1),
                  transitionBuilder: (child, anim) =>
                      FadeTransition(opacity: anim, child: child),
                  child: _step == 0 ? _moodStep() : _worryStep(),
                ),
              ),
              Row(
                children: [
                  TextButton(
                    onPressed: () => widget.onDone(_mood, _worries),
                    child: const Text('Skip', style: TextStyle(color: Colors.white, fontSize: 15)),
                  ),
                  const SizedBox(width: 16),
                  Expanded(child: NextButton(onTap: _next)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _moodStep() {
    return Column(
      key: const ValueKey('mood'),
      children: [
        Expanded(
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(color: _mood.softColor, borderRadius: BorderRadius.circular(28)),
            child: Center(child: DoodleFace(mood: _mood, size: 240)),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 48,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: Mood.values.length,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (context, i) {
              final m = Mood.values[i];
              return Pill(
                label: m.label,
                selected: m == _mood,
                selectedColor: m.color,
                dark: true,
                onTap: () => setState(() => _mood = m),
              );
            },
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'How do you\nfeel today?',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w800, letterSpacing: -0.5, height: 1.15),
        ),
      ],
    );
  }

  Widget _worryStep() {
    return Column(
      key: const ValueKey('worry'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),
        const Text(
          "What's\nworrying you?",
          style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w800, letterSpacing: -0.5, height: 1.15),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 10,
          runSpacing: 12,
          children: [
            for (final w in worries)
              Pill(
                label: w,
                selected: _worries.contains(w),
                dark: true,
                onTap: () => setState(() {
                  _worries.contains(w) ? _worries.remove(w) : _worries.add(w);
                }),
              ),
          ],
        ),
        const Spacer(),
        Text(
          _worries.isEmpty ? 'Pick as many as apply — or skip.' : '${_worries.length} selected',
          style: TextStyle(color: Colors.white.withValues(alpha: 0.6), fontSize: 14),
        ),
      ],
    );
  }
}
