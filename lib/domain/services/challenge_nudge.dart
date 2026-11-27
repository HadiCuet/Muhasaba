import 'dart:ui';

import '../../data/db/database.dart';
import '../../l10n/app_localizations.dart';
import '../models/app_settings.dart';
import '../utils/app_locale.dart';
import '../utils/localized_challenge_title.dart';
import '../models/challenge.dart';
import 'challenge_pace.dart';
import 'excused_days.dart';
import 'reminder_scheduler.dart';

/// iOS allows 64 pending notifications across the whole app. Amal reminders
/// need most of that headroom, so challenge nudges are capped well below it.
const _maxChallengeNotifications = 20;

/// Days ahead to pre-schedule for a single challenge.
const _horizonDays = 5;

/// [syncChallengeNudges] in the user's language, at their daily-reminder time
/// or 20:00 when that reminder is off.
Future<void> syncChallengeNudgesFor({
  required AppDatabase db,
  required ReminderScheduler scheduler,
  required AppSettings settings,
  required DateTime today,
}) async {
  final l = await AppLocalizations.delegate.load(
    resolveAppLocale(settings.locale, PlatformDispatcher.instance.locales),
  );
  final t = settings.dailyReminderEnabled
      ? parseReminderTime(settings.dailyReminderTime)
      : null;
  await syncChallengeNudges(
    db: db,
    scheduler: scheduler,
    l: l,
    today: today,
    hour: t?.hour ?? 20,
    minute: t?.minute ?? 0,
  );
}

/// Recomputes every challenge nudge from scratch.
///
/// `flutter_local_notifications` cannot run code when a notification fires, so
/// each body is rendered now and scheduled as a concrete one-shot. That text
/// cannot go stale: progress only changes through the app, and every in-app
/// change calls this again. A pending notification therefore survives
/// un-refreshed only when the app was not opened — in which case progress did
/// not change and the message is still correct.
Future<void> syncChallengeNudges({
  required AppDatabase db,
  required ReminderScheduler scheduler,
  required AppLocalizations l,
  required DateTime today,
  required int hour,
  required int minute,
}) async {
  final rows = await db.challengeDao.getAll();
  final progressById = await db.challengeDao.getProgress();
  final logged = await db.challengeDao.getLoggedDays();
  final excused = ExcusedDays(await db.excuseDao.loadData(), today: today);
  final ongoing = excused.ongoing;
  final planned = excused.planned;

  for (final id in await scheduler.pendingIds()) {
    if (ReminderScheduler.isChallengeNotificationId(id)) {
      await scheduler.cancel(id);
    }
  }

  final candidates =
      rows
          .where(
            (r) => r.status == ChallengeStatus.active && r.endExclusive != null,
          )
          .toList()
        ..sort((a, b) => a.endExclusive!.compareTo(b.endExclusive!));

  var scheduled = 0;
  for (final row in candidates) {
    if (scheduled >= _maxChallengeNotifications) break;
    final progress = progressById[row.id] ?? 0;
    // Paused while the stretch lasts; End syncs again.
    if (ongoing != null &&
        (excused.data.challengePauses[ongoing.reasonId]?.contains(row.id) ??
            false)) {
      continue;
    }
    final excuse = excused.challenge(row, logged[row.id] ?? const {});
    final pausedFrom =
        planned != null &&
            (excused.data.challengePauses[planned.reasonId]?.contains(row.id) ??
                false)
        ? planned.firstDay
        : null;

    final ownReminder = parseReminderTime(row.reminderTime);
    if (ownReminder != null &&
        ownReminder.hour == hour &&
        ownReminder.minute == minute) {
      continue;
    }

    for (var offset = 0; offset < _horizonDays; offset++) {
      if (scheduled >= _maxChallengeNotifications) break;
      if (offset == 0 && excuse.pausedToday) continue;
      final day = today.add(Duration(days: offset));
      if (pausedFrom != null && !day.isBefore(pausedFrom)) break;
      final pace = computePace(
        mode: row.mode,
        target: excuse.target,
        progress: progress,
        startDate: row.startDate,
        endExclusive: excuse.endExclusive,
        today: day,
        excusedDays: excuse.excusedDays,
        excusedBeforeToday: offset == 0
            ? excuse.excusedBeforeToday
            : excuse.excusedDays,
      );

      final body = switch (pace.state) {
        PaceState.behind => l.challengeNudgeBody(
          localizedChallengeTitle(row.title, l),
          pace.requiredPerDay.toString(),
        ),
        PaceState.lastDay => l.challengeLastDayBody(
          localizedChallengeTitle(row.title, l),
          pace.remaining.toString(),
        ),
        _ => null,
      };
      if (body == null) continue;

      final fireDate = DateTime.now().add(Duration(days: offset));
      await scheduler.scheduleOneShot(
        id: ReminderScheduler.challengeNotificationId(row.id, offset),
        body: body,
        when: DateTime(
          fireDate.year,
          fireDate.month,
          fireDate.day,
          hour,
          minute,
        ),
      );
      scheduled++;
    }
  }
}
