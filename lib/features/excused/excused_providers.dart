import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../core/time/day_boundary.dart';
import '../../data/db/database.dart';
import '../../domain/models/amal_goal.dart';
import '../../domain/models/challenge.dart';
import '../../domain/models/excuse.dart';
import '../../domain/services/excuse_rules.dart';
import '../../domain/services/excused_days.dart';

/// Tracked (not archived) amals, in Today's order.
final excusedAmalsProvider = StreamProvider.autoDispose<List<AmalRow>>((ref) {
  return ref.watch(appDatabaseProvider).amalDao.watchActive();
});

/// Active challenges, in the Challenge tab's order.
final excusedChallengesProvider =
    StreamProvider.autoDispose<List<ChallengeRow>>((ref) {
      return ref
          .watch(challengeRepositoryProvider)
          .watchAll()
          .map(
            (rows) =>
                rows.where((c) => c.status == ChallengeStatus.active).toList(),
          );
    });

/// Reasons that haven't been deleted, built-in first, then the user's own in
/// the order they were created.
List<ExcuseReasonRow> liveReasons(ExcuseData data) =>
    data.reasons.where((r) => !r.isDeleted).toList();

/// Live reasons not hidden from the Start sheet.
List<ExcuseReasonRow> visibleReasons(ExcuseData data) =>
    liveReasons(data).where((r) => !r.hidden).toList();

/// The amals [reason] pauses among [amals], prayers it can't pause left out.
List<AmalRow> pausedAmals(
  ExcuseReasonRow reason,
  ExcuseData data,
  List<AmalRow> amals,
) {
  final ids = data.amalPauses[reason.id] ?? const <int>{};
  return [
    for (final a in amals)
      if (ids.contains(a.id) && !isPrayerLocked(a.title, reason)) a,
  ];
}

/// Whether a built-in [reason]'s list is still our suggestion for the
/// current amals and challenges.
bool matchesSuggestion(
  ExcuseReasonRow reason,
  ExcuseData data,
  List<AmalRow> amals,
  List<ChallengeRow> challenges,
) {
  final builtin = reason.builtin;
  if (builtin == null) return false;
  final amalIds = data.amalPauses[reason.id] ?? const <int>{};
  for (final a in amals) {
    if (isPrayerLocked(a.title, reason)) continue;
    if (isSuggestedAmal(builtin, a) != amalIds.contains(a.id)) return false;
  }
  final challengeIds = data.challengePauses[reason.id] ?? const <int>{};
  for (final c in challenges) {
    if (isSuggestedChallenge(builtin, c) != challengeIds.contains(c.id)) {
      return false;
    }
  }
  return true;
}

/// Folded at every app start, then remembered while the app runs.
class PausedGroupExpanded extends Notifier<bool> {
  @override
  bool build() => false;

  void toggle() => state = !state;
}

final pausedGroupExpandedProvider = NotifierProvider<PausedGroupExpanded, bool>(
  PausedGroupExpanded.new,
);

/// One day's completions.
final excusedDayCompletionsProvider = StreamProvider.autoDispose
    .family<List<CompletionRow>, DateTime>((ref, day) {
      return ref.watch(appDatabaseProvider).completionDao.watchForDate(day);
    });

/// The amals a stretch with [reason] could still have excused on [day]: on
/// its list, due that day and already added. For today, the ones already done
/// are left out.
List<AmalRow> lastDayCandidates({
  required ExcuseReasonRow reason,
  required ExcuseData data,
  required List<AmalRow> amals,
  required DateTime day,
  required DateTime today,
  required List<CompletionRow> completions,
  required int rolloverHour,
  int? leaveOut,
}) {
  final done = {
    for (final c in completions)
      if (amals.any((a) => a.id == c.amalId && a.meets(c.progress))) c.amalId,
  };
  return [
    for (final a in pausedAmals(reason, data, amals))
      if (a.id != leaveOut &&
          ExcusedDays.isDue(a, day) &&
          !muhasabaDateOf(a.createdAt, rolloverHour).isAfter(day) &&
          !(day == today && done.contains(a.id)))
        a,
  ];
}
