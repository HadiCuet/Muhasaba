import 'package:flutter/foundation.dart';

import '../../core/time/day_boundary.dart';
import '../../core/time/period.dart';
import '../../data/db/database.dart';
import '../models/amal_goal.dart';
import '../models/app_settings.dart';
import '../models/frequency.dart';
import '../utils/monthly_dates.dart';
import '../utils/weekly_days.dart';
import 'excused_days.dart';

/// View-model for a single amal row in the Today / History list.
@immutable
class TodayRow {
  const TodayRow({
    required this.amal,
    required this.progress,
    required this.note,
    this.optionItemId,
    this.paused = false,
  });

  final AmalRow amal;
  final int progress;
  final String? note;
  final int? optionItemId;

  /// Due on an excused day and on the stretch's pause list. It sits in the
  /// Paused group whether or not it was done.
  final bool paused;

  bool get isCompleted => amal.meets(progress);

  /// A paused amal done anyway: it counts like a normal day.
  bool get isCounted => paused && isCompleted;

  /// A paused amal with nothing logged, which shows "Did it".
  bool get isPausedIdle => paused && progress == 0;

  double get fraction {
    if (amal.isOpenEnded) return progress > 0 ? 1 : 0;
    if (amal.target <= 0) return 0;
    final f = progress / amal.target;
    return f < 0 ? 0 : (f > 1 ? 1 : f);
  }
}

/// A group of amal rows belonging to the same category, for the grouped view.
@immutable
class TodayGroup {
  const TodayGroup({required this.categoryName, required this.rows});

  /// `null` means "Other" (uncategorized amal).
  final String? categoryName;
  final List<TodayRow> rows;

  int get completedCount => rows.where((r) => r.isCompleted).length;
  int get totalCount => rows.length;
}

/// Callback used by `TodayBuilder` to look up completions for a given amal
/// within a period. Pulled out as a function so tests can stub it without
/// spinning up a database.
typedef PeriodCompletionsLookup =
    Future<List<CompletionRow>> Function(
      int amalId,
      DateTime start,
      DateTime endExclusive,
    );

/// Given a muhasaba date, the user's settings, the list of active amal, and
/// the completions + hidden-day rows for that single date, produces the
/// ordered list of `TodayRow`s that should be rendered.
///
/// This class implements the core visibility rules documented in the plan
/// (weekly/monthly "show until completed once, then hide until next period",
/// per-day removal, default-checked flag, etc.).
class TodayBuilder {
  const TodayBuilder();

  /// Partitions already-built [rows] into [TodayGroup]s by category.
  /// Categories are ordered by [categoryOrder]; uncategorized rows go last
  /// under a `null` group name ("Other" in the UI).
  static List<TodayGroup> groupRows(
    List<TodayRow> rows,
    List<CategoryRow> categoryOrder,
  ) {
    final catIndex = <String, int>{
      for (var i = 0; i < categoryOrder.length; i++) categoryOrder[i].name: i,
    };
    final buckets = <String?, List<TodayRow>>{};
    for (final row in rows) {
      final cat = row.amal.category;
      (buckets[cat] ??= []).add(row);
    }
    final groups = <TodayGroup>[];
    // Named categories first, in DB sort order.
    final sortedCats = buckets.keys.where((k) => k != null).toList()
      ..sort((a, b) => (catIndex[a!] ?? 999).compareTo(catIndex[b!] ?? 999));
    for (final cat in sortedCats) {
      groups.add(TodayGroup(categoryName: cat, rows: buckets[cat]!));
    }
    // Uncategorized last.
    if (buckets.containsKey(null)) {
      groups.add(TodayGroup(categoryName: null, rows: buckets[null]!));
    }
    return groups;
  }

  Future<List<TodayRow>> build({
    required DateTime muhasabaDate,
    required AppSettings settings,
    required List<AmalRow> amals,
    required List<CompletionRow> completionsForDate,
    required List<HiddenDayRow> hiddenForDate,
    required PeriodCompletionsLookup periodCompletionsOf,
    ExcusedDays? excused,
  }) async {
    final ex = excused ?? ExcusedDays.none;
    final hiddenIds = {for (final h in hiddenForDate) h.amalId};
    final todayByAmal = <int, CompletionRow>{
      for (final c in completionsForDate) c.amalId: c,
    };

    final rows = <TodayRow>[];
    for (final amal in amals) {
      if (hiddenIds.contains(amal.id)) continue;

      final visible = await _isVisible(
        amal: amal,
        date: muhasabaDate,
        settings: settings,
        periodCompletionsOf: periodCompletionsOf,
        excused: ex,
      );
      if (!visible) continue;

      final paused = ex.amalPausedOn(amal.id, muhasabaDate);
      final todayRow = todayByAmal[amal.id];
      // A pre-checked amal must still wait for its required choice before it
      // can count as done, and a paused one only counts once it is counted.
      final requiresChoice =
          amal.optionSetId != null &&
          amal.requireChoice &&
          todayRow?.optionItemId == null;
      final progress = todayRow != null
          ? todayRow.progress
          : (amal.defaultChecked && !requiresChoice && !paused
                ? amal.target
                : 0);

      rows.add(
        TodayRow(
          amal: amal,
          progress: progress,
          note: todayRow?.note,
          optionItemId: todayRow?.optionItemId,
          paused: paused,
        ),
      );
    }
    return rows;
  }

  Future<bool> _isVisible({
    required AmalRow amal,
    required DateTime date,
    required AppSettings settings,
    required PeriodCompletionsLookup periodCompletionsOf,
    required ExcusedDays excused,
  }) async {
    // Don't show amals on dates before they were created.
    final created = muhasabaDateOf(amal.createdAt, settings.rolloverHour);
    if (date.isBefore(created)) return false;

    switch (amal.frequency) {
      case Frequency.daily:
        return true;

      case Frequency.weekly:
        final days = parseWeeklyDays(amal.weeklyDays);
        if (days.isNotEmpty) {
          return days.contains(date.weekday);
        }
        // Floating: visible until the week's day quota is met. The lookup ends
        // at `date` (exclusive) so today's own completion keeps it visible for
        // the rest of today, and it hides from tomorrow.
        final week = weekPeriodOf(date, settings.startOfWeek);
        final inWeek = await periodCompletionsOf(amal.id, week.start, date);
        return _doneDays(inWeek, amal) <
            await _target(amal, week, created, excused, periodCompletionsOf);

      case Frequency.monthly:
        final dates = parseMonthlyDates(amal.monthlyDates);
        if (dates.isNotEmpty) {
          return isScheduledMonthDate(dates, date);
        }
        final month = monthPeriodOf(date, settings.startOfMonth);
        final inMonth = await periodCompletionsOf(amal.id, month.start, date);
        return _doneDays(inMonth, amal) <
            await _target(amal, month, created, excused, periodCompletionsOf);
    }
  }

  /// A floating amal's count for [period], lowered for its excused days. At
  /// least one, so an amal paused for the whole period still shows in the
  /// Paused group until it is done or the period ends.
  Future<int> _target(
    AmalRow amal,
    Period period,
    DateTime added,
    ExcusedDays excused,
    PeriodCompletionsLookup periodCompletionsOf,
  ) async {
    if (!excused.touches(period)) return amal.periodTarget;
    final rows = await periodCompletionsOf(
      amal.id,
      period.start,
      period.endExclusive,
    );
    final done = {
      for (final r in rows)
        if (amal.meets(r.progress)) ExcusedDays.dayKey(r.muhasabaDate),
    };
    final target = excused.floatingTarget(
      amal,
      period,
      (d) => done.contains(ExcusedDays.dayKey(d)),
      from: added,
    );
    return target < 1 ? 1 : target;
  }

  /// Number of days in [rows] that count for [amal]. `Completions` is unique
  /// per (amalId, muhasabaDate), so one row is one day.
  int _doneDays(List<CompletionRow> rows, AmalRow amal) =>
      rows.where((r) => amal.meets(r.progress)).length;
}
