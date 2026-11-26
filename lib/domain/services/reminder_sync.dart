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
/// paused by the ongoing stretch, and none before tomorrow for items still
/// excused on the last day of a stretch that ended today.
class ReminderGate {
  const ReminderGate({
    this.pausedAmals = const {},
    this.pausedChallenges = const {},
    this.tomorrowAmals = const {},
    this.tomorrowChallenges = const {},
    this.tomorrow,
  });

  final Set<int> pausedAmals;
  final Set<int> pausedChallenges;
  final Set<int> tomorrowAmals;
  final Set<int> tomorrowChallenges;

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
    if (span == null) return const ReminderGate();

    final amals = {
      for (final id in data.amalPauses[span.reasonId] ?? const <int>{})
        if (excused.amalPausedOn(id, today)) id,
    };
    final challenges = data.challengePauses[span.reasonId] ?? const <int>{};
    if (span.isOngoing) {
      return ReminderGate(pausedAmals: amals, pausedChallenges: challenges);
    }
    return ReminderGate(
      tomorrowAmals: amals,
      tomorrowChallenges: challenges,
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
    await scheduler.scheduleDaily(
      id: id,
      title: title,
      hour: t.hour,
      minute: t.minute,
      notBefore: tomorrowChallenges.contains(challengeId) ? tomorrow : null,
    );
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
