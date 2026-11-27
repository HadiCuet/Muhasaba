import '../../core/time/day_boundary.dart';
import '../../data/db/daos/settings_dao.dart';
import '../../data/db/database.dart';
import '../../l10n/app_localizations.dart';
import '../models/app_settings.dart';
import '../models/challenge.dart';
import '../models/excuse.dart';
import '../utils/localized_amal_title.dart';
import '../utils/localized_challenge_title.dart';
import 'excused_days.dart';
import 'reminder_scheduler.dart';

/// Which reminders excused days hold back right now: none at all for items
/// paused by the ongoing stretch, none before tomorrow for items still
/// excused on the last day of a stretch that ended today, and none from
/// tomorrow for items a stretch planned to start tomorrow pauses.
///
/// A repeating reminder can't be told to stop on a date: a planned stretch
/// stops them on time only if the app syncs on the day before it starts,
/// otherwise at the first sync on or after its first day.
class ReminderGate {
  const ReminderGate({
    this.pausedAmals = const {},
    this.pausedChallenges = const {},
    this.tomorrowAmals = const {},
    this.tomorrowChallenges = const {},
    this.stopAmals = const {},
    this.stopChallenges = const {},
    this.tomorrow,
  });

  final Set<int> pausedAmals;
  final Set<int> pausedChallenges;
  final Set<int> tomorrowAmals;
  final Set<int> tomorrowChallenges;
  final Set<int> stopAmals;
  final Set<int> stopChallenges;

  /// The instant the next muhasaba day starts.
  final DateTime? tomorrow;

  static Future<ReminderGate> load(AppDatabase db) async {
    final data = await db.excuseDao.loadData();
    if (data.spans.isEmpty) return const ReminderGate();
    final rollover =
        await db.settingsDao.getInt(SettingKeys.rolloverHour) ??
        AppSettings.defaults.rolloverHour;
    final now = DateTime.now();
    final today = muhasabaDateOf(now, rollover);
    final excused = ExcusedDays(data, today: today);
    final span = excused.spanOn(today);
    final planned = excused.planned;
    final plannedTomorrow =
        planned != null &&
            ExcusedDays.dayKey(planned.firstDay) ==
                ExcusedDays.dayKey(today.add(const Duration(days: 1)))
        ? planned
        : null;
    if (span == null && plannedTomorrow == null) return const ReminderGate();

    final amals = span == null
        ? const <int>{}
        : {
            for (final id in data.amalPauses[span.reasonId] ?? const <int>{})
              if (excused.amalPausedOn(id, today)) id,
          };
    final challenges = span == null
        ? const <int>{}
        : data.challengePauses[span.reasonId] ?? const <int>{};
    if (span != null && span.isOngoing) {
      return ReminderGate(pausedAmals: amals, pausedChallenges: challenges);
    }
    return ReminderGate(
      tomorrowAmals: amals,
      tomorrowChallenges: challenges,
      stopAmals: plannedTomorrow == null
          ? const {}
          : excused.amalsPausedBy(plannedTomorrow),
      stopChallenges: plannedTomorrow == null
          ? const {}
          : data.challengePauses[plannedTomorrow.reasonId] ?? const {},
      tomorrow: nextRolloverInstant(now, rollover),
    );
  }

  Future<void> scheduleAmal(
    ReminderScheduler scheduler, {
    required int id,
    required String title,
    required String? reminderTime,
  }) async {
    final t = parseReminderTime(reminderTime);
    if (t == null || pausedAmals.contains(id)) {
      await scheduler.cancel(id);
      return;
    }
    if (stopAmals.contains(id)) {
      await _lastBeforeTomorrow(
        scheduler,
        id: id,
        title: title,
        time: t,
        heldToday: tomorrowAmals.contains(id),
      );
      return;
    }
    await scheduler.scheduleDaily(
      id: id,
      title: title,
      hour: t.hour,
      minute: t.minute,
      notBefore: tomorrowAmals.contains(id) ? tomorrow : null,
    );
  }

  Future<void> scheduleChallenge(
    ReminderScheduler scheduler, {
    required int challengeId,
    required String title,
    required String? reminderTime,
  }) async {
    final id = ReminderScheduler.challengeReminderId(challengeId);
    final t = parseReminderTime(reminderTime);
    if (t == null || pausedChallenges.contains(challengeId)) {
      await scheduler.cancel(id);
      return;
    }
    if (stopChallenges.contains(challengeId)) {
      await _lastBeforeTomorrow(
        scheduler,
        id: id,
        title: title,
        time: t,
        heldToday: tomorrowChallenges.contains(challengeId),
      );
      return;
    }
    await scheduler.scheduleDaily(
      id: id,
      title: title,
      hour: t.hour,
      minute: t.minute,
      notBefore: tomorrowChallenges.contains(challengeId) ? tomorrow : null,
    );
  }

  /// Today's reminder as a one-off if it still comes before [tomorrow], when
  /// the planned stretch pauses it.
  Future<void> _lastBeforeTomorrow(
    ReminderScheduler scheduler, {
    required int id,
    required String title,
    required ({int hour, int minute}) time,
    required bool heldToday,
  }) async {
    final end = tomorrow;
    final now = DateTime.now();
    var at = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    if (!at.isAfter(now)) {
      at = DateTime(now.year, now.month, now.day + 1, time.hour, time.minute);
    }
    if (heldToday || end == null || !at.isBefore(end)) {
      await scheduler.cancel(id);
      return;
    }
    await scheduler.scheduleOneShot(id: id, body: title, when: at);
  }
}

/// Re-registers every active amal's and challenge's reminder using [l] for the
/// notification text, and points the Android channel at the same locale.
///
/// Notification content is baked in when it's scheduled, so switching language
/// has to rewrite the pending notifications — otherwise they keep firing in the
/// old language until each amal happens to be edited. Called on startup, after
/// a locale change, on a new muhasaba day and after any change to excused
/// days; `scheduleDaily` cancels before re-scheduling, so running it
/// repeatedly is harmless.
Future<void> syncReminders(
  AppDatabase db,
  ReminderScheduler scheduler,
  AppLocalizations l,
) async {
  scheduler.setChannelStrings(
    name: l.notificationChannelName,
    description: l.notificationChannelDescription,
  );
  final gate = await ReminderGate.load(db);

  for (final amal in await db.amalDao.getActive()) {
    if (amal.reminderTime == null) continue;
    await gate.scheduleAmal(
      scheduler,
      id: amal.id,
      title: localizedAmalTitle(amal.title, l),
      reminderTime: amal.reminderTime,
    );
  }

  for (final c in await db.challengeDao.getAll()) {
    if (c.status != ChallengeStatus.active) {
      await scheduler.cancel(ReminderScheduler.challengeReminderId(c.id));
      continue;
    }
    await gate.scheduleChallenge(
      scheduler,
      challengeId: c.id,
      title: localizedChallengeTitle(c.title, l),
      reminderTime: c.reminderTime,
    );
  }
}
