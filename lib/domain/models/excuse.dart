import '../../data/db/database.dart';

/// How far ahead a stretch's first day can be set.
const kExcusedPlanAheadDays = 60;

/// The reasons every install starts with, in the order they are listed.
///
/// [key] is what `excuse_reasons.builtin_key` stores, so it must never change.
enum BuiltinReason {
  period('period', '🌸'),
  postpartum('postpartum', '👶'),
  illness('illness', '🤒'),
  travel('travel', '✈️'),
  pregnancy('pregnancy', '🤱');

  const BuiltinReason(this.key, this.icon);

  final String key;
  final String icon;

  /// Only these reasons can pause the five daily prayers.
  bool get canPausePrayers =>
      this == BuiltinReason.period || this == BuiltinReason.postpartum;

  static BuiltinReason? fromKey(String? key) {
    for (final r in values) {
      if (r.key == key) return r;
    }
    return null;
  }
}

extension ExcuseReasonX on ExcuseReasonRow {
  BuiltinReason? get builtin => BuiltinReason.fromKey(builtinKey);
  bool get isBuiltin => builtin != null;
  bool get isDeleted => deletedAt != null;
  bool get canPausePrayers => builtin?.canPausePrayers ?? false;
}

extension ExcusedSpanX on ExcusedSpanRow {
  bool get isOngoing => lastDay == null;

  bool isPlannedAsOf(DateTime today) =>
      lastDay == null && firstDay.isAfter(today);

  /// The last day the stretch covers as of [today]: its stored last day, or
  /// [today] while it is ongoing.
  DateTime lastDayAsOf(DateTime today) => lastDay ?? today;

  /// Inclusive day count as of [today].
  int lengthAsOf(DateTime today) =>
      lastDayAsOf(today).difference(firstDay).inDays + 1;

  bool covers(DateTime day, DateTime today) =>
      !day.isBefore(firstDay) && !day.isAfter(lastDayAsOf(today));
}
