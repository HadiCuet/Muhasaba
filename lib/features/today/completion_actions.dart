import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../data/db/database.dart';
import '../../domain/models/amal_goal.dart';
import '../../domain/services/today_builder.dart';
import '../stats/stats_providers.dart';

Future<void> setChoice(
  WidgetRef ref,
  TodayRow row,
  DateTime date,
  int? itemId,
) async {
  final amal = row.amal;
  // Picking completes a simple amal; a counted or open-ended one is still the
  // stepper's job.
  final progress = itemId == null
      ? (amal.requireChoice ? 0 : row.progress)
      : (amal.isSimple ? amal.target : row.progress);

  await ref
      .read(completionRepositoryProvider)
      .setChoice(
        amalId: amal.id,
        muhasabaDate: date,
        optionItemId: itemId,
        progress: progress,
        completed: amal.meets(progress),
      );

  if (itemId != null) {
    FirebaseAnalytics.instance.logEvent(
      name: 'option_chosen',
      parameters: {'set_id': amal.optionSetId ?? 0, 'item_id': itemId},
    );
  }
  ref.invalidate(statsSnapshotProvider);
  ref.invalidate(currentStreaksProvider);
  // StatsScreen is keep-alive, so the Overview tab is not disposed on a tab
  // switch and would otherwise show a stale breakdown.
  ref.invalidate(enhancedStatsProvider);
  ref.invalidate(dailyBreakdownProvider);
  ref.invalidate(optionDetailProvider);
}

/// What a tick gives an amal on a normal day: its target, or 1 with no goal.
int tickProgress(AmalRow amal) => amal.isOpenEnded ? 1 : amal.target;

/// Counts a paused amal for [date], logging exactly what the same tick or
/// pick logs there ([logEvents] is false where those log nothing).
Future<void> countPausedAmal(
  ProviderContainer container,
  TodayRow row,
  DateTime date, {
  int? itemId,
  bool logEvents = true,
}) async {
  final amal = row.amal;
  final progress = tickProgress(amal);
  final repo = container.read(completionRepositoryProvider);
  if (itemId != null) {
    await repo.setChoice(
      amalId: amal.id,
      muhasabaDate: date,
      optionItemId: itemId,
      progress: progress,
      completed: true,
    );
    FirebaseAnalytics.instance.logEvent(
      name: 'option_chosen',
      parameters: {'set_id': amal.optionSetId ?? 0, 'item_id': itemId},
    );
  } else {
    await repo.setProgress(
      amalId: amal.id,
      muhasabaDate: date,
      progress: progress,
      completed: true,
    );
    if (logEvents) {
      FirebaseAnalytics.instance.logEvent(
        name: 'amal_completed',
        parameters: {'frequency': amal.frequency.name, 'target': amal.target},
      );
    }
  }
  _invalidateStats(container);
}

/// Undoes [countPausedAmal]; logs what a normal untick does.
Future<void> uncountPausedAmal(
  ProviderContainer container,
  TodayRow row,
  DateTime date,
) async {
  await container
      .read(completionRepositoryProvider)
      .setProgress(
        amalId: row.amal.id,
        muhasabaDate: date,
        progress: 0,
        completed: false,
      );
  FirebaseAnalytics.instance.logEvent(
    name: 'amal_uncompleted',
    parameters: {'frequency': row.amal.frequency.name},
  );
  _invalidateStats(container);
}

void _invalidateStats(ProviderContainer container) {
  container.invalidate(statsSnapshotProvider);
  container.invalidate(currentStreaksProvider);
  container.invalidate(enhancedStatsProvider);
  container.invalidate(dailyBreakdownProvider);
  container.invalidate(optionDetailProvider);
}
