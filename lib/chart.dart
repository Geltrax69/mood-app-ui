import 'package:flutter/material.dart';
import 'data.dart';
import 'theme.dart';

/// The Mon–Sun mood line from the profile screen: a smooth sky-blue
/// curve, soft fill underneath, dotted gridlines, and the two mood
/// tags the reference pins on the line — Calm on Thu, Happy on Sun.
class MoodChart extends StatelessWidget {
  const MoodChart({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 150,
          child: Stack(
            children: [
              CustomPaint(size: const Size(double.infinity, 150), painter: _ChartPainter()),
              // Thu = Calm, Sun = Happy (indices 3 and 6).
              Positioned(
                left: 150,
                top: 38,
                child: _tag('Calm', MoodTheme.mint),
              ),
              const Positioned(
                right: 6,
                top: 8,
                child: _MoodTag(label: 'Happy', color: MoodTheme.pink),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [for (final d in weekDays) Text(d, style: Theme.of(context).textTheme.bodySmall)],
        ),
      ],
    );
  }

  static Widget _tag(String label, Color color) => _MoodTag(label: label, color: color);
}

class _MoodTag extends StatelessWidget {
  const _MoodTag({required this.label, required this.color});
  final String label;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _ChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final points = List<Offset>.generate(weekMood.length, (i) {
      final x = size.width * (i / (weekMood.length - 1));
      final y = size.height * (0.92 - weekMood[i] * 0.8);
      return Offset(x, y);
    });

    // Dotted gridlines.
    final grid = Paint()
      ..color = Colors.grey.shade300
      ..strokeWidth = 1;
    for (var i = 1; i <= 3; i++) {
      final y = size.height * i / 4;
      for (var x = 0.0; x < size.width; x += 8) {
        canvas.drawLine(Offset(x, y), Offset(x + 4, y), grid);
      }
    }

    // Smooth curve through the points (Catmull-Rom → bezier).
    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (var i = 0; i < points.length - 1; i++) {
      final p0 = i == 0 ? points[i] : points[i - 1];
      final p1 = points[i];
      final p2 = points[i + 1];
      final p3 = i + 2 < points.length ? points[i + 2] : p2;
      final c1 = Offset(p1.dx + (p2.dx - p0.dx) / 6, p1.dy + (p2.dy - p0.dy) / 6);
      final c2 = Offset(p2.dx - (p3.dx - p1.dx) / 6, p2.dy - (p3.dy - p1.dy) / 6);
      path.cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, p2.dx, p2.dy);
    }

    // Fill under the curve.
    final fill = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(
      fill,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [MoodTheme.sky.withValues(alpha: 0.25), MoodTheme.sky.withValues(alpha: 0.0)],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height)),
    );
    canvas.drawPath(
      path,
      Paint()
        ..color = MoodTheme.sky
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round,
    );

    // Dots on Thu and Sun, where the tags sit.
    for (final i in [3, 6]) {
      canvas.drawCircle(points[i], 5, Paint()..color = Colors.white);
      canvas.drawCircle(points[i], 5, Paint()
        ..color = MoodTheme.sky
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
