import 'package:flutter/material.dart';

/// A rounded outline drawn in dashes, for paused rows.
class DashedBorder extends RoundedRectangleBorder {
  const DashedBorder({required this.color, super.borderRadius});

  final Color color;

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    final paint = Paint()
      ..color = color.withValues(alpha: 0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final path = getOuterPath(rect.deflate(0.5), textDirection: textDirection);
    for (final metric in path.computeMetrics()) {
      for (var d = 0.0; d < metric.length; d += 9) {
        canvas.drawPath(metric.extractPath(d, d + 5), paint);
      }
    }
  }

  @override
  bool operator ==(Object other) =>
      other is DashedBorder &&
      other.color == color &&
      other.borderRadius == borderRadius;

  @override
  int get hashCode => Object.hash(color, borderRadius);
}
