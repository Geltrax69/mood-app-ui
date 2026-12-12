import 'package:flutter/material.dart';

/// Design tokens taken from the supplied reference images.
///
/// Font: **Zona Pro** in the reference. Zona Pro is a commercial font
/// and is not bundled here, so headings use the system grotesque at
/// w800 with tight tracking (-0.5) — the closest honest stand-in.
/// Swap in Zona Pro files under `assets/fonts/` when licensed.
///
/// Colours: the reference's second swatch is mint green but its label
/// in the image reads `#000000`, which is wrong for the swatch shown.
/// Mint below is sampled from the swatch itself (~#7CE8C0).
class MoodTheme {
  static const Color sky = Color(0xFF49CBEB);
  static const Color skySoft = Color(0xFFD6F3FB);
  static const Color mint = Color(0xFF7CE8C0);
  static const Color mintSoft = Color(0xFFD9F8EC);
  static const Color pink = Color(0xFFF9A8D4);
  static const Color pinkSoft = Color(0xFFFCE7F1);
  static const Color ink = Color(0xFF111418);
  static const Color background = Color(0xFFF4F5F6);
  static const Color muted = Color(0xFF6B7280);

  static ThemeData light() {
    const base = TextStyle(fontFamily: null, color: ink, height: 1.2);
    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme.light(
        primary: sky,
        secondary: mint,
        surface: Colors.white,
        onSurface: ink,
      ),
      scaffoldBackgroundColor: background,
      textTheme: TextTheme(
        displaySmall: base.copyWith(fontSize: 32, fontWeight: FontWeight.w800, letterSpacing: -0.5),
        titleLarge: base.copyWith(fontSize: 22, fontWeight: FontWeight.w800, letterSpacing: -0.5),
        titleMedium: base.copyWith(fontSize: 17, fontWeight: FontWeight.w700, letterSpacing: -0.2),
        bodyLarge: base.copyWith(fontSize: 16, fontWeight: FontWeight.w500, height: 1.4),
        bodyMedium: base.copyWith(fontSize: 14, fontWeight: FontWeight.w500, height: 1.4),
        bodySmall: base.copyWith(fontSize: 12, fontWeight: FontWeight.w500, color: muted, height: 1.35),
        labelLarge: base.copyWith(fontSize: 15, fontWeight: FontWeight.w700),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}

/// Emil Kowalski (emil-design-eng) press feedback, applied everywhere
/// a tap should feel heard: scale to 0.97 while pressed, back in
/// 150ms on release, strong ease-out (cubic 0.23, 1, 0.32, 1).
/// No animation for the bottom nav — it is tapped dozens of times a
/// day, and per the skill's decision framework frequent actions get
/// none.
class Pressable extends StatefulWidget {
  const Pressable({super.key, required this.onTap, required this.child});
  final VoidCallback onTap;
  final Widget child;
  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  var _pressed = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 150),
        curve: const Cubic(0.23, 1, 0.32, 1),
        child: widget.child,
      ),
    );
  }
}

/// Pill chip, as in the mood / worry pickers. Selected state is the
/// mood's own colour (pink for Happy, mint for Calm, sky for the
/// multi-select worries); unselected is dark grey on the dark screens,
/// white/grey on the light ones.
class Pill extends StatelessWidget {
  const Pill({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.selectedColor = MoodTheme.sky,
    this.dark = false,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Color selectedColor;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    final bg = selected
        ? selectedColor
        : (dark ? const Color(0xFF2A2D31) : Colors.white);
    final fg = selected ? MoodTheme.ink : (dark ? Colors.white : MoodTheme.ink);
    return Pressable(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: const Cubic(0.23, 1, 0.32, 1),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(24),
          border: selected || dark ? null : Border.all(color: Colors.grey.shade200),
        ),
        child: Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: fg)),
      ),
    );
  }
}

/// The wide white "Next >" button and the plain "Skip" of the
/// onboarding screens.
class NextButton extends StatelessWidget {
  const NextButton({super.key, required this.onTap, this.label = 'Next'});
  final VoidCallback onTap;
  final String label;
  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      child: Container(
        height: 56,
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(28)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: MoodTheme.ink)),
            const SizedBox(width: 6),
            const Icon(Icons.chevron_right, color: MoodTheme.ink),
          ],
        ),
      ),
    );
  }
}

/// The 3-segment progress bar at the top of the check-in screens.
class CheckInProgress extends StatelessWidget {
  const CheckInProgress({super.key, required this.step});
  final int step; // 0-based, of 3
  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(3, (i) {
        return Expanded(
          child: Container(
            height: 4,
            margin: EdgeInsets.only(right: i < 2 ? 8 : 0),
            decoration: BoxDecoration(
              color: i <= step ? Colors.white : Colors.white.withValues(alpha: 0.35),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        );
      }),
    );
  }
}
