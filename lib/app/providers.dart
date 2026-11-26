import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/time/day_boundary.dart';
import '../data/db/database.dart';
import '../data/repositories/amal_repository.dart';
import '../data/repositories/category_repository.dart';
import '../data/repositories/challenge_repository.dart';
import '../data/repositories/completion_repository.dart';
import '../data/repositories/excuse_repository.dart';
import '../data/repositories/option_set_repository.dart';
import '../data/repositories/settings_repository.dart';
import '../domain/models/app_settings.dart';
import '../domain/models/frequency.dart';
import '../domain/services/excused_days.dart';
import '../domain/services/reminder_scheduler.dart';
import '../domain/services/stats_service.dart';
import '../domain/services/tip_service.dart';
import '../domain/services/today_builder.dart';
import '../domain/utils/monthly_dates.dart';
import '../domain/utils/weekly_days.dart';

/// The single `AppDatabase` instance, owned by the provider container.
/// Tests should override this with an in-memory database.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

/// Singleton reminder scheduler. In tests it's overridden with a no-op stub
/// so that widget tests don't try to reach iOS/Android native channels.
///
/// `throw UnimplementedError` here forces callers to override in a
/// `ProviderScope` — either with the real, initialized scheduler (from
/// `main()`) or with a test double.
final reminderSchedulerProvider = Provider<ReminderScheduler>((ref) {
  throw UnimplementedError(
    'reminderSchedulerProvider must be overridden in main() or a test.',
  );
});

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepository(ref.watch(appDatabaseProvider).settingsDao);
});

final tipServiceProvider = Provider<TipService>((ref) {
  final service = TipService(ref.watch(settingsRepositoryProvider));
  ref.onDispose(service.dispose);
  return service;
});

final amalRepositoryProvider = Provider<AmalRepository>((ref) {
  return AmalRepository(
    ref.watch(appDatabaseProvider).amalDao,
    ref.watch(reminderSchedulerProvider),
  );
});

final categoryRepositoryProvider = Provider<CategoryRepository>((ref) {
  return CategoryRepository(ref.watch(appDatabaseProvider).categoryDao);
});

final categoriesProvider = StreamProvider<List<CategoryRow>>((ref) {
  return ref.watch(categoryRepositoryProvider).watchAll();
});

final optionSetRepositoryProvider = Provider<OptionSetRepository>((ref) {
  return OptionSetRepository(ref.watch(appDatabaseProvider).optionSetDao);
});

final optionSetsProvider = StreamProvider<List<OptionSetRow>>((ref) {
  return ref.watch(optionSetRepositoryProvider).watchSets();
});

final optionSetItemsProvider = StreamProvider<List<OptionSetItemRow>>((ref) {
  return ref.watch(optionSetRepositoryProvider).watchItems();
});

final recentIconsProvider = FutureProvider<List<String>>((ref) {
  return ref.watch(amalRepositoryProvider).getRecentIcons();
});

/// Amal the user has stopped tracking, most recently stopped first. Backs the
/// Insights → Archive tab.
final archivedAmalsProvider = StreamProvider.autoDispose<List<AmalRow>>((ref) {
  return ref.watch(amalRepositoryProvider).watchArchived();
});

final challengeRepositoryProvider = Provider<ChallengeRepository>((ref) {
  return ChallengeRepository(
    ref.watch(appDatabaseProvider).challengeDao,
    ref.watch(reminderSchedulerProvider),
  );
});

final completionRepositoryProvider = Provider<CompletionRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return CompletionRepository(db.completionDao, db.hiddenDayDao);
});

final excuseRepositoryProvider = Provider<ExcuseRepository>((ref) {
  return ExcuseRepository(ref.watch(appDatabaseProvider));
});

/// Reasons, pause lists, stretches and last-day choices.
final excuseDataProvider = StreamProvider<ExcuseData>((ref) {
  return ref.watch(excuseRepositoryProvider).watchData();
});

/// The shared excused-days resolver as of the current muhasaba date.
final excusedDaysProvider = FutureProvider<ExcusedDays>((ref) async {
  final data = await ref.watch(excuseDataProvider.future);
  final today = ref.watch(currentMuhasabaDateProvider);
  return ExcusedDays(data, today: today);
});

final lastExcuseReasonIdProvider = StreamProvider<int?>((ref) {
  return ref.watch(excuseRepositoryProvider).watchLastReasonId();
});

final excusedScreenSeenProvider = StreamProvider<bool>((ref) {
  return ref.watch(excuseRepositoryProvider).watchScreenSeen();
});

/// Live stream of the user's settings. Rebuilds any dependent provider when
/// settings change.
final settingsProvider = StreamProvider<AppSettings>((ref) {
  return ref.watch(settingsRepositoryProvider).watch();
});

/// The current muhasaba date given the user's rollover-hour setting and the
/// wall-clock instant the provider was (re)built.
///
/// Stays current two ways: an `AppLifecycleListener` invalidates it on resume
/// (see `MuhasabaApp`), and it arms a one-shot timer to invalidate itself at
/// the next rollover so the date refreshes even while the app stays in the
/// foreground. Recomputing to an unchanged date is a no-op — Riverpod
/// suppresses the rebuild — so a same-day resume costs nothing visible.
final currentMuhasabaDateProvider = Provider<DateTime>((ref) {
  final settings = ref.watch(settingsProvider).value ?? AppSettings.defaults;
  final now = DateTime.now();

  // Timers don't fire while the app is suspended, so this covers the
  // foreground case; background resume is handled by the lifecycle listener.
  final timer = Timer(
    nextRolloverInstant(now, settings.rolloverHour).difference(now),
    ref.invalidateSelf,
  );
  ref.onDispose(timer.cancel);

  return muhasabaDateOf(now, settings.rolloverHour);
});

/// Earliest muhasaba date the user has history for — the muhasaba date of the
/// oldest amal's `createdAt`. Seed amals are created at first run, so this is
/// effectively the install day; it needs no extra storage and works for
/// already-installed users. Floors the History screen so days before the user
/// started tracking aren't navigable. Falls back to today while amals load or
/// when none exist, and never returns a date after today.
final historyFloorDateProvider = Provider<DateTime>((ref) {
  final today = ref.watch(currentMuhasabaDateProvider);
  final settings = ref.watch(settingsProvider).value ?? AppSettings.defaults;
  final amals = ref.watch(_allAmalsProvider).value ?? const <AmalRow>[];
  if (amals.isEmpty) return today;
  final earliest = amals
      .map((a) => a.createdAt)
      .reduce((a, b) => a.isBefore(b) ? a : b);
  final floor = muhasabaDateOf(earliest, settings.rolloverHour);
  return floor.isAfter(today) ? today : floor;
});

/// A small value type so the family key is comparable / const-friendly.
/// Using the raw `DateTime` directly works fine because `DateTime` has
/// value equality.
final todayRowsProvider = FutureProvider.family<List<TodayRow>, DateTime>((
  ref,
  date,
) async {
  final settings = await ref.watch(settingsProvider.future);
  final db = ref.watch(appDatabaseProvider);

  // Re-fetch when the user edits the amal list or completions/hidden rows
  // for this specific date change.
  final amals = await ref.watch(_activeAmalsProvider.future);
  final completions = await ref.watch(_completionsForDateProvider(date).future);
  final hidden = await ref.watch(_hiddenForDateProvider(date).future);
  final excused = await ref.watch(excusedDaysProvider.future);

  return const TodayBuilder().build(
    muhasabaDate: date,
    settings: settings,
    amals: amals,
    completionsForDate: completions,
    hiddenForDate: hidden,
    periodCompletionsOf: db.completionDao.getForAmalBetween,
    excused: excused,
  );
});

/// History-screen primary provider. Like [todayRowsProvider] but uses all
/// amals (including archived) and omits transient hidden-day rows, so
/// completed amals remain visible after being archived.
final historyRowsProvider = FutureProvider.family<List<TodayRow>, DateTime>((
  ref,
  date,
) async {
  final settings = await ref.watch(settingsProvider.future);
  final db = ref.watch(appDatabaseProvider);
  final amals = await ref.watch(_allAmalsProvider.future);
  // Exclude amals archived before this muhasaba date.
  final amalsForDate = amals.where((a) {
    if (a.archivedAt == null) return true;
    final archDay = a.archivedAt!.toLocal();
    final archDate = DateTime(archDay.year, archDay.month, archDay.day);
    return !archDate.isBefore(date);
  }).toList();
  final completions = await ref.watch(_completionsForDateProvider(date).future);
  final excused = await ref.watch(excusedDaysProvider.future);
  return const TodayBuilder().build(
    muhasabaDate: date,
    settings: settings,
    amals: amalsForDate,
    completionsForDate: completions,
    hiddenForDate: const [],
    periodCompletionsOf: db.completionDao.getForAmalBetween,
    excused: excused,
  );
});

/// Fallback rows for the History screen used only when [historyRowsProvider]
/// returns an empty list for a given date (i.e. no amal was scheduled on that
/// day). Only includes amals that were either scheduled on that date
/// (frequency/day match) or have an actual completion record, to avoid
/// showing e.g. a Friday-only amal on a Monday.
final historyFallbackRowsProvider = FutureProvider.autoDispose
    .family<List<TodayRow>, DateTime>((ref, date) async {
      final amals = await ref.watch(_allAmalsProvider.future);
      if (amals.isEmpty) return const [];
      final completions = await ref.watch(
        _completionsForDateProvider(date).future,
      );
      final byAmalId = {for (final c in completions) c.amalId: c};
      return [
        for (final a in amals)
          if (_staticIsVisibleOnDate(a, date) || byAmalId[a.id] != null)
            TodayRow(
              amal: a,
              progress: byAmalId[a.id]?.progress ?? 0,
              note: byAmalId[a.id]?.note,
              optionItemId: byAmalId[a.id]?.optionItemId,
            ),
      ];
    });

/// Rolled-up stats for the current muhasaba date. Rebuilds whenever the
/// amal list or settings change. Completion edits invalidate this through
/// `ref.invalidate(statsSnapshotProvider)` from write sites — we don't
/// subscribe to the completions stream here because stats depend on rows
/// across the entire 52-week / 24-month window, not just a single day.
final statsSnapshotProvider = FutureProvider.autoDispose<StatsSnapshot>((
  ref,
) async {
  final settings = await ref.watch(settingsProvider.future);
  final date = ref.watch(currentMuhasabaDateProvider);
  final db = ref.watch(appDatabaseProvider);
  final amals = await ref.watch(_allAmalsProvider.future);
  final excused = await ref.watch(excusedDaysProvider.future);
  return const StatsService().compute(
    muhasabaDate: date,
    settings: settings,
    amals: amals,
    periodCompletionsOf: db.completionDao.getForAmalBetween,
    excused: excused,
  );
});

/// Per-amal current streak for display on Today rows. Returns a map of
/// amalId → currentStreak. Invalidated alongside `statsSnapshotProvider`
/// after writes.
final currentStreaksProvider = FutureProvider.autoDispose<Map<int, int>>((
  ref,
) async {
  final snap = await ref.watch(statsSnapshotProvider.future);
  return {for (final s in snap.perAmal) s.amalId: s.currentStreak};
});

final _activeAmalsProvider = StreamProvider.autoDispose((ref) {
  return ref.watch(appDatabaseProvider).amalDao.watchActive();
});

final _allAmalsProvider = StreamProvider.autoDispose((ref) {
  return ref.watch(appDatabaseProvider).amalDao.watchAll();
});

bool _staticIsVisibleOnDate(AmalRow a, DateTime date) {
  switch (a.frequency) {
    case Frequency.daily:
      return true;
    case Frequency.weekly:
      final days = parseWeeklyDays(a.weeklyDays);
      return days.isEmpty || days.contains(date.weekday);
    case Frequency.monthly:
      final dates = parseMonthlyDates(a.monthlyDates);
      return dates.isEmpty || isScheduledMonthDate(dates, date);
  }
}

final _completionsForDateProvider = StreamProvider.autoDispose.family((
  ref,
  DateTime date,
) {
  return ref.watch(appDatabaseProvider).completionDao.watchForDate(date);
});

final _hiddenForDateProvider = StreamProvider.autoDispose.family((
  ref,
  DateTime date,
) {
  return ref.watch(appDatabaseProvider).hiddenDayDao.watchForDate(date);
});

class HistorySelectedDateNotifier extends Notifier<DateTime?> {
  @override
  DateTime? build() => null;

  void select(DateTime date) => state = date;
}

/// Muhasaba date shown on the Insights → Daily sub-screen. `null` means
/// "today", so the selection follows a day rollover instead of pinning to a
/// stale date. Lives here rather than in widget state because the date picker
/// is in the Insights app bar, above the sub-screen that renders it.
final historySelectedDateProvider =
    NotifierProvider<HistorySelectedDateNotifier, DateTime?>(
      HistorySelectedDateNotifier.new,
    );
