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
import 'today_builder.dart' show PeriodCompletionsLookup;

/// Per-amal rolled-up stats over the current week and month plus streak.
/// The streak "unit" matches the amal's natural cadence:
///   daily → days, weekly → weeks, monthly → months.
@immutable
class AmalStats {
  const AmalStats({
    required this.amalId,
    required this.title,
    required this.frequency,
    required this.currentStreak,
    required this.longestStreak,
    required this.weeklyCompleted,
    required this.weeklyExpected,
    required this.monthlyCompleted,
    required this.monthlyExpected,
  });

  final int amalId;
  final String title;
  final Frequency frequency;

  /// Current back-to-back completion run (in the amal's unit). `0` means the
  /// user has not completed the amal recently — not necessarily today.
  final int currentStreak;

  /// Longest run observed within the look-back window.
  final int longestStreak;

  final int weeklyCompleted;
  final int weeklyExpected;
  final int monthlyCompleted;
  final int monthlyExpected;

  double get weeklyRate =>
      weeklyExpected == 0 ? 0 : weeklyCompleted / weeklyExpected;
  double get monthlyRate =>
      monthlyExpected == 0 ? 0 : monthlyCompleted / monthlyExpected;
}

/// Aggregate metrics across all amal for the current week / month.
@immutable
class GlobalStats {
  const GlobalStats({
    required this.weekTotalCompletions,
    required this.monthTotalCompletions,
  });

  final int weekTotalCompletions;
  final int monthTotalCompletions;
}

@immutable
class StatsSnapshot {
  const StatsSnapshot({required this.perAmal, required this.global});

  final List<AmalStats> perAmal;
  final GlobalStats global;
}

/// Computes stats from the raw amal list + a completions lookup. Pure domain
/// logic — no Flutter, no database handles — so it's trivial to unit-test
/// with an in-memory stub for `PeriodCompletionsLookup`.
class StatsService {
  const StatsService();

  Future<StatsSnapshot> compute({
    required DateTime muhasabaDate,
    required AppSettings settings,
    required List<AmalRow> amals,
    required PeriodCompletionsLookup periodCompletionsOf,
    ExcusedDays? excused,
  }) async {
    final ex = excused ?? ExcusedDays.none;
    final week = weekPeriodOf(muhasabaDate, settings.startOfWeek);
    final month = monthPeriodOf(muhasabaDate, settings.startOfMonth);

    final perAmal = <AmalStats>[];
    var weekTotal = 0;
    var monthTotal = 0;

    for (final amal in amals) {
      final weekRows = await periodCompletionsOf(
        amal.id,
        week.start,
        week.endExclusive,
      );
      final monthRows = await periodCompletionsOf(
        amal.id,
        month.start,
        month.endExclusive,
      );

      final weekComplete = weekRows.where((r) => amal.meets(r.progress)).length;
      final monthComplete = monthRows
          .where((r) => amal.meets(r.progress))
          .length;

      weekTotal += weekComplete;
      monthTotal += monthComplete;

      final added = muhasabaDateOf(amal.createdAt, settings.rolloverHour);
      final weekExpected = expectedInPeriod(
        amal: amal,
        period: week,
        excused: ex,
        isDone: doneLookup(amal, weekRows),
        added: added,
      );
      final monthExpected = expectedInPeriod(
        amal: amal,
        period: month,
        excused: ex,
        isDone: doneLookup(amal, monthRows),
        added: added,
      );

      final streaks = await computeAmalStreak(
        amal: amal,
        today: muhasabaDate,
        settings: settings,
        periodCompletionsOf: periodCompletionsOf,
        excused: ex,
      );

      perAmal.add(
        AmalStats(
          amalId: amal.id,
          title: amal.title,
          frequency: amal.frequency,
          currentStreak: streaks.current,
          longestStreak: streaks.longest,
          weeklyCompleted: weekComplete.clamp(0, weekExpected),
          weeklyExpected: weekExpected,
          monthlyCompleted: monthComplete.clamp(0, monthExpected),
          monthlyExpected: monthExpected,
        ),
      );
    }

    return StatsSnapshot(
      perAmal: perAmal,
      global: GlobalStats(
        weekTotalCompletions: weekTotal,
        monthTotalCompletions: monthTotal,
      ),
    );
  }

  /// How many completions *should* exist within `period` for this amal, given
  /// its frequency rule, leaving out its excused days. Used as the denominator
  /// for percentage displays.
  static int expectedInPeriod({
    required AmalRow amal,
    required Period period,
    required ExcusedDays excused,
    required bool Function(DateTime day) isDone,
    DateTime? added,
  }) {
    bool counts(DateTime d) => !excused.amalExcusedOn(amal, d, done: isDone(d));
    final days = period.endExclusive.difference(period.start).inDays;
    switch (amal.frequency) {
      case Frequency.daily:
        return _countDays(period, counts);
      case Frequency.weekly:
        final weekdays = parseWeeklyDays(amal.weeklyDays);
        if (weekdays.isNotEmpty) {
          return _countDays(
            period,
            (d) => weekdays.contains(d.weekday) && counts(d),
          );
        }
        // Floating: `periodTarget` expected per 7-day slice, min one slice.
        final weeks = (days / 7).round();
        final expected = amal.periodTarget * (weeks < 1 ? 1 : weeks);
        return ExcusedDays.scaleTarget(
          expected > days ? days : expected,
          days,
          excused.excusedDaysIn(amal, period, isDone, from: added),
        );
      case Frequency.monthly:
        final dates = parseMonthlyDates(amal.monthlyDates);
        if (dates.isNotEmpty) {
          return _countDays(
            period,
            (d) => isScheduledMonthDate(dates, d) && counts(d),
          );
        }
        if (days < 21) return 0;
        return ExcusedDays.scaleTarget(
          amal.periodTarget > days ? days : amal.periodTarget,
          days,
          excused.excusedDaysIn(amal, period, isDone, from: added),
        );
    }
  }

  static int _countDays(Period period, bool Function(DateTime d) test) {
    var count = 0;
    for (
      var d = period.start;
      d.isBefore(period.endExclusive);
      d = d.add(const Duration(days: 1))
    ) {
      if (test(d)) count++;
    }
    return count;
  }
}

/// Whether [amal] met its goal on a day, from that amal's [rows].
bool Function(DateTime day) doneLookup(AmalRow amal, List<CompletionRow> rows) {
  final done = {
    for (final r in rows)
      if (amal.meets(r.progress)) ExcusedDays.dayKey(r.muhasabaDate),
  };
  return (d) => done.contains(ExcusedDays.dayKey(d));
}

/// How far back each streak looks: daily amal by day, floating ones by period.
const int _dailyLookbackDays = 365;
const int _weeklyLookbackWeeks = 52;
const int _monthlyLookbackMonths = 24;

/// ~24 months of daily granularity, matching `_monthlyLookbackMonths` so
/// pinned-date monthly streaks aren't capped shorter than floating ones.
const int _monthlyPinnedLookbackDays = 744;

enum _Mark { done, skipped, missed }

/// Current and longest streak in [amal]'s own unit: days, set days, or weeks
/// and months for a floating amal. Excused days and periods are skipped:
/// they neither break a streak nor add to it. A paused amal done anyway adds
/// as usual. Today (or this period) not yet done doesn't break the streak.
Future<({int current, int longest})> computeAmalStreak({
  required AmalRow amal,
  required DateTime today,
  required AppSettings settings,
  required PeriodCompletionsLookup periodCompletionsOf,
  required ExcusedDays excused,
}) async {
  switch (amal.frequency) {
    case Frequency.daily:
      final start = today.subtract(const Duration(days: _dailyLookbackDays));
      final isDone = doneLookup(
        amal,
        await periodCompletionsOf(
          amal.id,
          start,
          today.add(const Duration(days: 1)),
        ),
      );
      final marks = <_Mark>[
        for (
          var d = today;
          !d.isBefore(start);
          d = d.subtract(const Duration(days: 1))
        )
          isDone(d)
              ? _Mark.done
              : excused.amalPausedOn(amal.id, d)
              ? _Mark.skipped
              : _Mark.missed,
      ];
      return _streakOf(marks);
    case Frequency.weekly:
      final days = parseWeeklyDays(amal.weeklyDays);
      if (days.isNotEmpty) {
        return _pinnedStreak(
          amal,
          today,
          _dailyLookbackDays,
          (d) => days.contains(d.weekday),
          periodCompletionsOf,
          excused,
        );
      }
      final added = muhasabaDateOf(amal.createdAt, settings.rolloverHour);
      final marks = <_Mark>[];
      var week = weekPeriodOf(today, settings.startOfWeek);
      for (var i = 0; i < _weeklyLookbackWeeks; i++) {
        marks.add(
          await _periodMark(amal, week, added, periodCompletionsOf, excused),
        );
        week = weekPeriodOf(
          week.start.subtract(const Duration(days: 1)),
          settings.startOfWeek,
        );
      }
      return _streakOf(marks);
    case Frequency.monthly:
      final dates = parseMonthlyDates(amal.monthlyDates);
      if (dates.isNotEmpty) {
        return _pinnedStreak(
          amal,
          today,
          _monthlyPinnedLookbackDays,
          (d) => isScheduledMonthDate(dates, d),
          periodCompletionsOf,
          excused,
        );
      }
      final added = muhasabaDateOf(amal.createdAt, settings.rolloverHour);
      final marks = <_Mark>[];
      var month = monthPeriodOf(today, settings.startOfMonth);
      for (var i = 0; i < _monthlyLookbackMonths; i++) {
        marks.add(
          await _periodMark(amal, month, added, periodCompletionsOf, excused),
        );
        month = monthPeriodOf(
          month.start.subtract(const Duration(days: 1)),
          settings.startOfMonth,
        );
      }
      return _streakOf(marks);
  }
}

/// A floating amal's period is done once its days reach the target, scaled to
/// the days that weren't excused; a period with every day excused is skipped.
Future<_Mark> _periodMark(
  AmalRow amal,
  Period period,
  DateTime added,
  PeriodCompletionsLookup lookup,
  ExcusedDays excused,
) async {
  final rows = await lookup(amal.id, period.start, period.endExclusive);
  final done = rows.where((r) => amal.meets(r.progress)).length;
  final target = excused.floatingTarget(
    amal,
    period,
    doneLookup(amal, rows),
    from: added,
  );
  if (target <= 0) return _Mark.skipped;
  return done >= target ? _Mark.done : _Mark.missed;
}

/// Per-occurrence streak for an amal pinned to set days. An excused
/// occurrence drops out of the schedule.
Future<({int current, int longest})> _pinnedStreak(
  AmalRow amal,
  DateTime today,
  int lookbackDays,
  bool Function(DateTime d) isScheduled,
  PeriodCompletionsLookup lookup,
  ExcusedDays excused,
) async {
  final start = today.subtract(Duration(days: lookbackDays));
  final isDone = doneLookup(
    amal,
    await lookup(amal.id, start, today.add(const Duration(days: 1))),
  );
  return occurrenceStreak(
    isScheduled: (d) =>
        isScheduled(d) && (isDone(d) || !excused.amalPausedOn(amal.id, d)),
    isCompleted: isDone,
    today: today,
    lookbackDays: lookbackDays,
  );
}

/// [marks] runs newest first; the first one may still be open.
({int current, int longest}) _streakOf(List<_Mark> marks) {
  var current = 0;
  var i = marks.isNotEmpty && marks.first == _Mark.missed ? 1 : 0;
  for (; i < marks.length; i++) {
    if (marks[i] == _Mark.missed) break;
    if (marks[i] == _Mark.done) current++;
  }

  var longest = 0;
  var run = 0;
  for (final m in marks.reversed) {
    if (m == _Mark.done) {
      run++;
      if (run > longest) longest = run;
    } else if (m == _Mark.missed) {
      run = 0;
    }
  }
  if (current > longest) longest = current;
  return (current: current, longest: longest);
}
