import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'data.dart';

/// The hand-drawn doodle face from the reference: a coloured circle
/// with a single black line drawing — dot eyes, a curved nose, a big
/// smile, and the loop of hair on top. Drawn with [CustomPainter]
/// (no image asset), so it scales cleanly at any size and recolors
/// per mood. Calm closes the eyes and softens the smile.
class DoodleFace extends StatelessWidget {
  const DoodleFace({super.key, required this.mood, this.size = 260});
  final Mood mood;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _FacePainter(mood)),
    );
  }
}

class _FacePainter extends CustomPainter {
  _FacePainter(this.mood);
  final Mood mood;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final r = size.width * 0.42;
    final line = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.022
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final dot = Paint()..color = Colors.black;

    // Circle.
    canvas.drawCircle(Offset(cx, cy + size.height * 0.04), r, Paint()..color = mood.color);

    // Hair loop on top: a cursive loop with a tail swooping right,
    // as in the reference (the first version drew too narrow a loop).
    final hair = Path()
      ..moveTo(cx - r * 0.30, cy - r * 0.90)
      ..cubicTo(cx - r * 0.62, cy - r * 1.38, cx - r * 0.08, cy - r * 1.62, cx + r * 0.10, cy - r * 1.12)
      ..cubicTo(cx + r * 0.22, cy - r * 0.78, cx + r * 0.05, cy - r * 0.72, cx - r * 0.18, cy - r * 0.86)
      ..cubicTo(cx - r * 0.38, cy - r * 0.98, cx - r * 0.34, cy - r * 0.92, cx - r * 0.30, cy - r * 0.90);
    canvas.drawPath(hair, line);
    // Swoosh tail to the right.
    final swoosh = Path()
      ..moveTo(cx + r * 0.10, cy - r * 1.12)
      ..cubicTo(cx + r * 0.45, cy - r * 1.05, cx + r * 0.72, cy - r * 0.88, cx + r * 0.88, cy - r * 0.62);
    canvas.drawPath(swoosh, line);

    if (mood == Mood.calm) {
      // Closed eyes: two short downward curves. Brow line above.
      canvas.drawArc(Rect.fromCircle(center: Offset(cx, cy - r * 0.42), radius: r * 0.55),
          math.pi * 1.15, math.pi * 0.7, false, line);
      for (final ex in [cx - r * 0.38, cx + r * 0.38]) {
        canvas.drawArc(Rect.fromCircle(center: Offset(ex, cy - r * 0.08), radius: r * 0.16),
            math.pi * 0.15, math.pi * 0.7, false, line);
      }
      // Small smile.
      canvas.drawArc(Rect.fromCircle(center: Offset(cx + r * 0.05, cy + r * 0.28), radius: r * 0.32),
          math.pi * 0.15, math.pi * 0.7, false, line);
    } else {
      // Dot eyes.
      canvas.drawCircle(Offset(cx - r * 0.38, cy - r * 0.12), r * 0.07, dot);
      canvas.drawCircle(Offset(cx + r * 0.38, cy - r * 0.12), r * 0.07, dot);
      // Nose: a single curved line.
      final nose = Path()
        ..moveTo(cx + r * 0.05, cy - r * 0.08)
        ..cubicTo(cx + r * 0.18, cy + r * 0.18, cx - r * 0.05, cy + r * 0.28, cx - r * 0.18, cy + r * 0.32);
      canvas.drawPath(nose, line);
      // Big smile.
      canvas.drawArc(Rect.fromCircle(center: Offset(cx, cy + r * 0.05), radius: r * 0.62),
          math.pi * 0.15, math.pi * 0.7, false, line);
    }
  }

  @override
  bool shouldRepaint(_FacePainter old) => old.mood != mood;
}
