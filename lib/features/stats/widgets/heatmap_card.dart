import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/services/enhanced_stats_service.dart';
import '../../../l10n/app_localizations.dart';
import '../stats_providers.dart';
import 'stats_filter_row.dart';

class HeatmapCard extends ConsumerWidget {
  const HeatmapCard({super.key, required this.heatmapData});

  final List<HeatmapDay> heatmapData;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context);
    // The window follows the period on screen, so "Last 5 weeks" is only true
    // while the chart is on the current one.
    final offset = ref.watch(statsPeriodOffsetProvider);
    final subtitle = offset == 0 || heatmapData.isEmpty
        ? l.statsLast5Weeks
        : formatCompactRange(
            heatmapData.first.date,
            heatmapData.last.date,
            Localizations.localeOf(context).toString(),
          );

    // Organize into 7 columns (Mon-Sun) x 5 rows.
    // heatmapData is the last 35 days, ordered chronologically.
    // We need to map each day to (row, col) based on weekday.
    // Fill a 5x7 grid: rows = weeks, cols = weekdays (Mon=0, Sun=6).
    final cells = List<HeatmapDay?>.filled(35, null);

    for (var i = 0; i < heatmapData.length && i < 35; i++) {
      final day = heatmapData[i];
      // DateTime weekday: 1=Mon, 7=Sun. We want col 0=Mon, 6=Sun.
      final col = day.date.weekday - 1;
      final row = i ~/ 7;
      final idx = row * 7 + col;
      if (idx < 35) {
        cells[idx] = day;
      }
    }

    final dayLabels = [
      l.mondayShort,
      l.tuesdayShort,
      l.wednesdayShort,
      l.thursdayShort,
      l.fridayShort,
      l.saturdayShort,
      l.sundayShort,
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.statsConsistency, style: theme.textTheme.titleMedium),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            // Grid: 5 rows x 7 columns
            for (var row = 0; row < 5; row++) ...[
              Row(
                children: [
                  for (var col = 0; col < 7; col++) ...[
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(2),
                        child: AspectRatio(
                          aspectRatio: 1,
                          child: _HeatmapCell(
                            day: cells[row * 7 + col],
                            primaryColor: theme.colorScheme.primary,
                            emptyColor:
                                theme.colorScheme.surfaceContainerHighest,
                            hatchColor: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
            const SizedBox(height: 6),
            // Day labels
            Row(
              children: [
                for (final label in dayLabels)
                  Expanded(
                    child: Center(
                      child: Text(
                        label,
                        style: theme.textTheme.labelSmall?.copyWith(
                          fontSize: 9,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            if (heatmapData.any((d) => d.hasExcused)) ...[
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SizedBox(
                    width: 12,
                    height: 12,
                    child: _HeatmapCell(
                      day: HeatmapDay(
                        date: DateTime.utc(2000),
                        rate: 0,
                        hasExcused: true,
                        hasExpected: false,
                      ),
                      primaryColor: theme.colorScheme.primary,
                      emptyColor: theme.colorScheme.surfaceContainerHighest,
                      hatchColor: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    l.excusedLegend,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _HeatmapCell extends StatelessWidget {
  const _HeatmapCell({
    required this.day,
    required this.primaryColor,
    required this.emptyColor,
    required this.hatchColor,
  });

  final HeatmapDay? day;
  final Color primaryColor;
  final Color emptyColor;
  final Color hatchColor;

  @override
  Widget build(BuildContext context) {
    final rate = day?.rate;
    final color = rate == null || rate == 0
        ? emptyColor
        : primaryColor.withValues(alpha: rate * 0.8 + 0.2);

    final cell = Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(3),
      ),
    );
    if (!(day?.hasExcused ?? false)) return cell;
    final shown = Color.alphaBlend(
      color,
      Theme.of(context).colorScheme.surfaceContainerLow,
    );
    final onDark =
        ThemeData.estimateBrightnessForColor(shown) == Brightness.dark;
    return CustomPaint(
      foregroundPainter: ExcusedHatch(
        color: onDark ? Colors.white : hatchColor,
      ),
      child: cell,
    );
  }
}

/// Diagonal stripes over a day with excused amals.
class ExcusedHatch extends CustomPainter {
  const ExcusedHatch({required this.color, this.radius = 3});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.clipRRect(
      RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius)),
    );
    final paint = Paint()
      ..color = color.withValues(alpha: 0.45)
      ..strokeWidth = 1.2;
    const gap = 4.0;
    for (var x = -size.height; x < size.width; x += gap) {
      canvas.drawLine(
        Offset(x, size.height),
        Offset(x + size.height, 0),
        paint,
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(ExcusedHatch old) =>
      old.color != color || old.radius != radius;
}
