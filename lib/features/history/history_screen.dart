import 'dart:math' as math;

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/providers.dart';
import '../../app/widgets/max_width_body.dart';
import '../../domain/models/amal_goal.dart';
import '../../domain/services/today_builder.dart';
import '../../domain/utils/localized_amal_title.dart';
import '../../domain/utils/localized_number.dart';
import '../stats/stats_providers.dart';
import '../today/completion_actions.dart';
import '../today/widgets/amal_row.dart';
import '../today/widgets/paused_group.dart';
import '../today/widgets/remove_sheet.dart';

/// History view: horizontal date strip + the same amal list as Today,
/// parameterized by the selected muhasaba date. All edits flow through the
/// same repositories, so Today/Stats stay consistent automatically.
class HistoryScreen extends ConsumerStatefulWidget {
  const HistoryScreen({super.key});

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final today = ref.watch(currentMuhasabaDateProvider);
    final floor = ref.watch(historyFloorDateProvider);
    final selected = ref.watch(historySelectedDateProvider) ?? today;
    final rowsAsync = ref.watch(historyRowsProvider(selected));
    final streaksAsync = ref.watch(currentStreaksProvider);
    final streaks = streaksAsync.value ?? const {};

    final l = AppLocalizations.of(context);
    return MaxWidthBody(
      child: Column(
        children: [
          _DateStrip(
            selected: selected,
            today: today,
            floor: floor,
            onSelected: (d) {
              ref.read(historySelectedDateProvider.notifier).select(d);
              final daysBack = DateTime.utc(
                today.year,
                today.month,
                today.day,
              ).difference(DateTime.utc(d.year, d.month, d.day)).inDays;
              FirebaseAnalytics.instance.logEvent(
                name: 'history_day_selected',
                parameters: {'days_back': daysBack},
              );
            },
          ),
          const Divider(height: 1),
          Expanded(
            child: rowsAsync.when(
              skipLoadingOnReload: true,
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) =>
                  Center(child: Text(l.errorGeneric(e.toString()))),
              data: (rows) {
                if (rows.isNotEmpty) {
                  return _buildRowsList(rows, selected, streaks);
                }
                // Empty day → fall back to currently-active amals in
                // incomplete state so the user still has a tracker to
                // interact with.
                final fallbackAsync = ref.watch(
                  historyFallbackRowsProvider(selected),
                );
                return fallbackAsync.when(
                  skipLoadingOnReload: true,
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (e, _) =>
                      Center(child: Text(l.errorGeneric(e.toString()))),
                  data: (fallbackRows) {
                    if (fallbackRows.isEmpty) {
                      return _EmptyDay(date: selected);
                    }
                    return _buildRowsList(fallbackRows, selected, streaks);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRowsList(
    List<TodayRow> all,
    DateTime selected,
    Map<int, int> streaks,
  ) {
    final rows = [
      for (final r in all)
        if (!r.paused) r,
    ];
    final paused = [
      for (final r in all)
        if (r.paused) r,
    ];
    final excusedDay =
        ref.watch(excusedDaysProvider).value?.spanOn(selected) != null;
    Widget tile(TodayRow row) => AmalRowTile(
      row: row,
      streak: streaks[row.amal.id],
      pastDay: true,
      onProgressChanged: (progress) => _setProgress(row, selected, progress),
      onRemove: () => _openRemoveSheet(context, row, selected),
      onEdit: () => context.push('/amal/${row.amal.id}'),
      onNoteChanged: (note) => _setNote(row, selected, note),
      onChoiceChanged: (itemId) => setChoice(ref, row, selected, itemId),
      onCount: (itemId) => countPausedAmal(
        ProviderScope.containerOf(context, listen: false),
        row,
        selected,
        itemId: itemId,
        logEvents: false,
      ),
    );
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
      children: [
        _DaySummary(
          date: selected,
          rows: [
            for (final r in all)
              if (!r.paused || r.isCompleted) r,
          ],
        ),
        if (excusedDay)
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(4, 0, 4, 10),
            child: Row(
              children: [
                Icon(
                  Icons.pause_circle_outline_rounded,
                  size: 16,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 6),
                Text(
                  AppLocalizations.of(context).excusedDayLine,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        for (final row in rows)
          Padding(
            key: ValueKey(row.amal.id),
            padding: const EdgeInsets.only(bottom: 8),
            child: tile(row),
          ),
        if (paused.isNotEmpty) PausedGroup(rows: paused, rowBuilder: tile),
      ],
    );
  }

  Future<void> _setNote(TodayRow row, DateTime date, String? note) async {
    await ref
        .read(completionRepositoryProvider)
        .setNote(amalId: row.amal.id, muhasabaDate: date, note: note);
  }

  Future<void> _setProgress(TodayRow row, DateTime date, int progress) async {
    await ref
        .read(completionRepositoryProvider)
        .setProgress(
          amalId: row.amal.id,
          muhasabaDate: date,
          progress: progress,
          completed: row.amal.meets(progress),
        );
    ref.invalidate(statsSnapshotProvider);
    ref.invalidate(currentStreaksProvider);
    ref.invalidate(enhancedStatsProvider);
    ref.invalidate(dailyBreakdownProvider);
    ref.invalidate(optionDetailProvider);
  }

  Future<void> _openRemoveSheet(
    BuildContext context,
    TodayRow row,
    DateTime date,
  ) async {
    final choice = await showRemoveSheet(
      context,
      amalTitle: localizedAmalTitle(
        row.amal.title,
        AppLocalizations.of(context),
      ),
    );
    switch (choice) {
      case RemoveChoice.today:
        await ref
            .read(completionRepositoryProvider)
            .removeFromDay(row.amal.id, date);
      case RemoveChoice.tracking:
        await ref.read(amalRepositoryProvider).removeFromTracking(row.amal.id);
      case RemoveChoice.cancel:
        return;
    }
    ref.invalidate(statsSnapshotProvider);
    ref.invalidate(currentStreaksProvider);
  }
}

/// Horizontal strip of the last 14 days ending at `today`. The selected day
/// is highlighted. Scroll position auto-anchors to the right (most recent).
class _DateStrip extends StatelessWidget {
  const _DateStrip({
    required this.selected,
    required this.today,
    required this.floor,
    required this.onSelected,
  });

  final DateTime selected;
  final DateTime today;
  final DateTime floor;
  final ValueChanged<DateTime> onSelected;

  static const _windowDays = 30;

  @override
  Widget build(BuildContext context) {
    final todayUtc = DateTime.utc(today.year, today.month, today.day);
    return SizedBox(
      height: 78,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        // Reverse so the newest days live on the right and the strip opens
        // anchored to `today` — same mental model as iOS Calendar's date row.
        reverse: true,
        itemCount: _windowDays,
        itemBuilder: (context, i) {
          // With reverse=true, index 0 is the rightmost (newest = today).
          final date = todayUtc.subtract(Duration(days: i));
          final enabled = !date.isBefore(floor);
          return _DateChip(
            date: date,
            selected: _sameDay(date, selected),
            isToday: _sameDay(date, today),
            enabled: enabled,
            onTap: () => onSelected(date),
          );
        },
      ),
    );
  }

  static bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}

class _DateChip extends StatelessWidget {
  const _DateChip({
    required this.date,
    required this.selected,
    required this.isToday,
    required this.enabled,
    required this.onTap,
  });

  final DateTime date;
  final bool selected;
  final bool isToday;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final bg = selected ? scheme.primary : scheme.surfaceContainerHighest;
    final fg = selected ? scheme.onPrimary : scheme.onSurface;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Opacity(
        opacity: enabled ? 1.0 : 0.35,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: enabled ? onTap : null,
          child: Container(
            width: 56,
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(14),
              border: isToday && !selected
                  ? Border.all(color: scheme.primary, width: 1.5)
                  : null,
            ),
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  localizeDigits(
                    context,
                    safeDateFormat(
                      'EEE',
                      Localizations.localeOf(context).toString(),
                    ).format(date.toLocal()).toUpperCase(),
                  ),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: fg.withValues(alpha: 0.75),
                    letterSpacing: 0.6,
                    fontSize: 9,
                    height: 1,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  localizeDigits(
                    context,
                    safeDateFormat(
                      'd',
                      Localizations.localeOf(context).toString(),
                    ).format(date.toLocal()),
                  ),
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: fg,
                    fontWeight: FontWeight.w600,
                    height: 1,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  localizeDigits(
                    context,
                    safeDateFormat(
                      'MMM',
                      Localizations.localeOf(context).toString(),
                    ).format(date.toLocal()),
                  ),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: fg.withValues(alpha: 0.75),
                    fontSize: 9,
                    height: 1,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Day summary header with completion ring
// ---------------------------------------------------------------------------

class _DaySummary extends StatelessWidget {
  const _DaySummary({required this.date, required this.rows});

  final DateTime date;
  final List<TodayRow> rows;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();

    final completed = rows.where((r) => r.isCompleted).length;
    final total = rows.length;
    final rate = total > 0 ? completed / total : 0.0;

    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 4, 8),
      child: Row(
        children: [
          // Mini completion ring.
          SizedBox(
            width: 44,
            height: 44,
            child: CustomPaint(
              painter: _MiniRingPainter(
                rate: rate,
                fillColor: theme.colorScheme.primary,
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
              ),
              child: Center(
                child: Text(
                  lpct(context, (rate * 100).round()),
                  style: theme.textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  localizeDigits(
                    context,
                    safeDateFormat(
                      'EEEE, MMM d',
                      locale,
                    ).format(date.toLocal()),
                  ),
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  l.historyDayCompleted(
                    lnum(context, completed),
                    lnum(context, total),
                  ),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniRingPainter extends CustomPainter {
  _MiniRingPainter({
    required this.rate,
    required this.fillColor,
    required this.backgroundColor,
  });

  final double rate;
  final Color fillColor;
  final Color backgroundColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.shortestSide / 2) - 3;
    const strokeWidth = 4.0;

    // Background track.
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = backgroundColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth,
    );

    // Filled arc.
    if (rate > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi / 2,
        2 * math.pi * rate.clamp(0.0, 1.0),
        false,
        Paint()
          ..color = fillColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(_MiniRingPainter oldDelegate) =>
      rate != oldDelegate.rate ||
      fillColor != oldDelegate.fillColor ||
      backgroundColor != oldDelegate.backgroundColor;
}

// ---------------------------------------------------------------------------
// Empty day — motivational hadith
// ---------------------------------------------------------------------------

// Numbering is intentionally sparse — 25 entries were removed after an
// authenticity audit (see HADITH_AUDIT.md). Remaining 75 all match authentic
// narrations in Bukhari, Muslim, Tirmidhi, Abu Dawud, Nasa'i, Ibn Majah,
// Ahmad, or other standard collections, with correct attribution.
List<String> _hadiths(AppLocalizations l) => [
  l.hadith0,
  l.hadith2,
  l.hadith3,
  l.hadith4,
  l.hadith6,
  l.hadith7,
  l.hadith8,
  l.hadith9,
  l.hadith10,
  l.hadith12,
  l.hadith13,
  l.hadith14,
  l.hadith15,
  l.hadith16,
  l.hadith17,
  l.hadith18,
  l.hadith19,
  l.hadith20,
  l.hadith22,
  l.hadith23,
  l.hadith24,
  l.hadith25,
  l.hadith26,
  l.hadith27,
  l.hadith29,
  l.hadith30,
  l.hadith32,
  l.hadith34,
  l.hadith36,
  l.hadith37,
  l.hadith38,
  l.hadith40,
  l.hadith41,
  l.hadith42,
  l.hadith43,
  l.hadith44,
  l.hadith45,
  l.hadith46,
  l.hadith47,
  l.hadith49,
  l.hadith53,
  l.hadith54,
  l.hadith55,
  l.hadith56,
  l.hadith57,
  l.hadith58,
  l.hadith65,
  l.hadith66,
  l.hadith67,
  l.hadith68,
  l.hadith69,
  l.hadith70,
  l.hadith71,
  l.hadith72,
  l.hadith73,
  l.hadith74,
  l.hadith75,
  l.hadith77,
  l.hadith78,
  l.hadith79,
  l.hadith80,
  l.hadith81,
  l.hadith82,
  l.hadith85,
  l.hadith86,
  l.hadith87,
  l.hadith88,
  l.hadith89,
  l.hadith90,
  l.hadith93,
  l.hadith94,
  l.hadith95,
  l.hadith96,
  l.hadith97,
  l.hadith98,
];

class _EmptyDay extends StatelessWidget {
  const _EmptyDay({required this.date});

  final DateTime date;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final dayOfYear = date.difference(DateTime(date.year)).inDays;
    final quotes = _hadiths(l);
    final hadith = quotes[dayOfYear % quotes.length];

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.history_toggle_off,
              size: 48,
              color: theme.colorScheme.primary.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 16),
            Text(
              l.historyEmptyDay(
                localizeDigits(
                  context,
                  safeDateFormat('EEEE, MMM d', locale).format(date.toLocal()),
                ),
              ),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            Text(
              hadith,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge?.copyWith(
                fontStyle: FontStyle.italic,
                color: theme.colorScheme.onSurfaceVariant,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
