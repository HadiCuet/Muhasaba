import 'dart:math' as math;

import 'package:drift/drift.dart' show Value;
import 'package:flutter/foundation.dart';

import '../../core/time/period.dart';
import '../../data/db/database.dart';
import '../models/excuse.dart';
import '../models/frequency.dart';
import '../utils/monthly_dates.dart';
import '../utils/weekly_days.dart';
import 'excuse_rules.dart';

/// Everything stored about excused days, loaded in one go.
@immutable
class ExcuseData {
  const ExcuseData({
    this.reasons = const [],
    this.spans = const [],
    this.amalPauses = const {},
    this.challengePauses = const {},
    this.lastDayAmals = const {},
    this.prayerAmalIds = const {},
  });

  /// Every reason, deleted ones included, in display order.
  final List<ExcuseReasonRow> reasons;

  /// Every stretch, oldest first.
  final List<ExcusedSpanRow> spans;

  /// reason id → paused amal ids.
  final Map<int, Set<int>> amalPauses;

  /// reason id → paused challenge ids.
  final Map<int, Set<int>> challengePauses;

  /// stretch id → amals still excused on its last day.
  final Map<int, Set<int>> lastDayAmals;

  /// Amals titled as one of the five daily prayers ([kFivePrayerTitles]).
  final Set<int> prayerAmalIds;
}

/// What excused days do to one challenge (§9).
@immutable
class ChallengeExcuse {
  const ChallengeExcuse({
    required this.endExclusive,
    required this.target,
    this.addedDays = 0,
    this.cutFromTarget = 0,
    this.excusedDays = 0,
    this.excusedBeforeToday = 0,
    this.pausedToday = false,
    this.countedToday = false,
    this.allExcused = false,
  });

  /// The deadline after moving it back; the stored one for date-bound
  /// challenges.
  final DateTime? endExclusive;

  /// The target after date-bound excused days came off it.
  final int target;

  final int addedDays;
  final int cutFromTarget;

  /// Excused days inside the window, up to today.
  final int excusedDays;
  final int excusedBeforeToday;

  /// Today is excused for the challenge and nothing is logged.
  final bool pausedToday;

  /// Today would be excused, but progress was logged.
  final bool countedToday;

  /// Every day of a date-bound window was excused and nothing was logged, so
  /// once it closes it ends quietly: neither missed nor finished.
  final bool allExcused;
}

/// The one rule for what is excused (§6), shared by Today, every stat,
/// challenge pace and the reminders so no two numbers can disagree.
///
/// An ongoing stretch covers its first day through [today]; later days count
/// as not excused until they arrive, so a planned stretch covers nothing yet.
class ExcusedDays {
  ExcusedDays(this.data, {required this.today}) {
    for (final span in data.spans) {
      final last = span.lastDayAsOf(today);
      for (
        var d = span.firstDay;
        !d.isAfter(last);
        d = d.add(const Duration(days: 1))
      ) {
        _spanByDay[dayKey(d)] = span;
      }
    }
    for (final r in data.reasons) {
      _reasons[r.id] = r;
    }
  }

  static final none = ExcusedDays(
    const ExcuseData(),
    today: DateTime.utc(1970),
  );

  final ExcuseData data;
  final DateTime today;
  final _spanByDay = <int, ExcusedSpanRow>{};
  final _reasons = <int, ExcuseReasonRow>{};

  bool get isEmpty => data.spans.isEmpty;

  /// The stretch running today; a planned one isn't ongoing yet.
  ExcusedSpanRow? get ongoing {
    for (final s in data.spans) {
      if (s.isOngoing && !s.isPlannedAsOf(today)) return s;
    }
    return null;
  }

  /// Only one stretch is open at a time, so this never coexists with
  /// [ongoing].
  ExcusedSpanRow? get planned {
    for (final s in data.spans) {
      if (s.isPlannedAsOf(today)) return s;
    }
    return null;
  }

  /// The amals [span] pauses on a day it fully covers: its reason's list,
  /// without the five daily prayers unless the reason can pause them.
  Set<int> amalsPausedBy(ExcusedSpanRow span) {
    final prayersToo = reason(span.reasonId)?.canPausePrayers ?? false;
    return {
      for (final id in data.amalPauses[span.reasonId] ?? const <int>{})
        if (prayersToo || !data.prayerAmalIds.contains(id)) id,
    };
  }

  ExcusedSpanRow? spanOn(DateTime day) => _spanByDay[dayKey(day)];

  /// Whether any stretch covers a day of [period] up to today.
  bool touches(Period period) {
    if (isEmpty) return false;
    for (
      var d = period.start;
      d.isBefore(period.endExclusive) && !d.isAfter(today);
      d = d.add(const Duration(days: 1))
    ) {
      if (_spanByDay.containsKey(dayKey(d))) return true;
    }
    return false;
  }

  ExcuseReasonRow? reason(int id) => _reasons[id];

  /// [amalId] is on the list of the stretch covering [day], and on that
  /// stretch's last day it was ticked as still excused. Says nothing about
  /// whether the amal was due or done; see [amalExcusedOn].
  bool amalPausedOn(int amalId, DateTime day) {
    final span = spanOn(day);
    if (span == null) return false;
    if (!(data.amalPauses[span.reasonId]?.contains(amalId) ?? false)) {
      return false;
    }
    if (data.prayerAmalIds.contains(amalId) &&
        !(reason(span.reasonId)?.canPausePrayers ?? false)) {
      return false;
    }
    final last = span.lastDay;
    if (last != null && dayKey(last) == dayKey(day)) {
      return data.lastDayAmals[span.id]?.contains(amalId) ?? false;
    }
    return true;
  }

  /// [challengeId] is on the list of the stretch covering [day]. A stretch's
  /// last day counts in full for challenges.
  bool challengeListedOn(int challengeId, DateTime day) {
    final span = spanOn(day);
    return span != null &&
        (data.challengePauses[span.reasonId]?.contains(challengeId) ?? false);
  }

  /// Whether [amal] can be expected on [day] at all: every day for a daily or
  /// floating amal, its set days otherwise.
  static bool isDue(AmalRow amal, DateTime day) {
    switch (amal.frequency) {
      case Frequency.daily:
        return true;
      case Frequency.weekly:
        final days = parseWeeklyDays(amal.weeklyDays);
        return days.isEmpty || days.contains(day.weekday);
      case Frequency.monthly:
        final dates = parseMonthlyDates(amal.monthlyDates);
        return dates.isEmpty || isScheduledMonthDate(dates, day);
    }
  }

  /// An excused amal-day: paused, due and not done. A paused amal done that
  /// day is a normal done day ("Counted").
  bool amalExcusedOn(AmalRow amal, DateTime day, {required bool done}) =>
      !done && isDue(amal, day) && amalPausedOn(amal.id, day);

  /// Days of [period], from [from] (the day the amal was added) up to today,
  /// on which [amal] was paused and not done.
  int excusedDaysIn(
    AmalRow amal,
    Period period,
    bool Function(DateTime day) isDone, {
    DateTime? from,
  }) {
    if (!touches(period)) return 0;
    var n = 0;
    for (
      var d = from != null && from.isAfter(period.start) ? from : period.start;
      d.isBefore(period.endExclusive) && !d.isAfter(today);
      d = d.add(const Duration(days: 1))
    ) {
      if (amalPausedOn(amal.id, d) && !isDone(d)) n++;
    }
    return n;
  }

  /// The count a "‹N› a week/month" amal needs in [period], scaled to the days
  /// that weren't excused. Zero when every day was excused: skip the period.
  int floatingTarget(
    AmalRow amal,
    Period period,
    bool Function(DateTime day) isDone, {
    DateTime? from,
  }) {
    final days = period.endExclusive.difference(period.start).inDays;
    return scaleTarget(
      amal.periodTarget,
      days,
      excusedDaysIn(amal, period, isDone, from: from),
    );
  }

  /// `count × (days not excused ÷ days)`, rounded up.
  static int scaleTarget(int count, int days, int excused) {
    if (excused <= 0 || days <= 0) return count;
    final left = days - excused;
    if (left <= 0) return 0;
    return (count * left + days - 1) ~/ days;
  }

  /// [logged] holds the day keys with progress logged for [c].
  ChallengeExcuse challenge(ChallengeRow c, Set<int> logged) {
    final plain = ChallengeExcuse(
      endExclusive: c.endExclusive,
      target: c.target,
    );
    if (isEmpty) return plain;

    bool excusedOn(DateTime d) =>
        challengeListedOn(c.id, d) && !logged.contains(dayKey(d));

    int countBefore(DateTime endExclusive) {
      var n = 0;
      for (
        var d = c.startDate;
        d.isBefore(endExclusive) && !d.isAfter(today);
        d = d.add(const Duration(days: 1))
      ) {
        if (excusedOn(d)) n++;
      }
      return n;
    }

    final stored = c.endExclusive;
    var end = stored;
    var target = c.target;
    var added = 0;
    var allExcused = false;
    if (stored != null) {
      if (isDateBound(c)) {
        final inWindow = countBefore(stored);
        final cut = math.max(0, inWindow - spareDays(c));
        target = math.max(1, c.target - cut);
        allExcused = inWindow >= stored.difference(c.startDate).inDays;
      } else {
        var moved = stored;
        while (true) {
          final next = stored.add(Duration(days: countBefore(moved)));
          if (next == moved) break;
          moved = next;
        }
        end = moved;
        added = moved.difference(stored).inDays;
      }
    }

    final windowEnd = end ?? today.add(const Duration(days: 1));
    final excused = countBefore(windowEnd);
    final todayInWindow =
        !today.isBefore(c.startDate) && today.isBefore(windowEnd);
    final listedToday = todayInWindow && challengeListedOn(c.id, today);
    final loggedToday = logged.contains(dayKey(today));

    return ChallengeExcuse(
      endExclusive: end,
      target: target,
      addedDays: added,
      cutFromTarget: c.target - target,
      excusedDays: excused,
      excusedBeforeToday: excused - (listedToday && !loggedToday ? 1 : 0),
      pausedToday: listedToday && !loggedToday,
      countedToday: listedToday && loggedToday,
      allExcused: allExcused,
    );
  }

  static int dayKey(DateTime d) => d.year * 10000 + d.month * 100 + d.day;
}

/// How many more days come off [c]'s target because [span] ends on
/// [lastDay], beyond what the other stretches already took off.
int targetCutBy(
  ExcuseData data,
  ExcusedSpanRow span,
  DateTime lastDay,
  ChallengeRow c,
  Set<int> logged,
  DateTime today,
) {
  int cut(List<ExcusedSpanRow> spans) => ExcusedDays(
    ExcuseData(
      reasons: data.reasons,
      spans: spans,
      amalPauses: data.amalPauses,
      challengePauses: data.challengePauses,
      lastDayAmals: data.lastDayAmals,
      prayerAmalIds: data.prayerAmalIds,
    ),
    today: today,
  ).challenge(c, logged).cutFromTarget;
  return cut([
        for (final s in data.spans)
          s.id == span.id ? s.copyWith(lastDay: Value(lastDay)) : s,
      ]) -
      cut([
        for (final s in data.spans)
          if (s.id != span.id) s,
      ]);
}
