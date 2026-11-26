import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

/// Wraps `flutter_local_notifications` + `timezone` with the two operations
/// the app needs: schedule a repeating daily reminder for an amal and cancel
/// it. Also owns permission requests.
///
/// Notification IDs are the amal row's primary key, which is stable for the
/// lifetime of the amal — so `cancel(id)` always undoes a previous
/// `scheduleDaily(id: ...)` without any extra bookkeeping.
///
/// This is deliberately an abstract class so tests can swap in a no-op
/// implementation without touching platform channels.
abstract class ReminderScheduler {
  const ReminderScheduler();

  /// Boots the timezone DB + notification plugin. Call this from `main()`
  /// before creating a `ProviderScope`.
  static Future<ReminderScheduler> initialize() async {
    tz_data.initializeTimeZones();
    try {
      final info = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(info.identifier));
    } catch (e) {
      // On any failure (unsupported platform in tests, unknown zone on a
      // jailbroken device, etc.) fall back to UTC. Scheduling still works —
      // the worst case is a 1-hour drift across DST until the user re-saves
      // the reminder.
      debugPrint('ReminderScheduler: could not resolve local timezone: $e');
    }

    final plugin = FlutterLocalNotificationsPlugin();
    const init = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(
        // We request permissions lazily in `requestPermissions()` so the
        // first-launch experience is a plain splash, not a permission
        // prompt.
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      ),
    );
    await plugin.initialize(settings: init);
    return _LocalReminderScheduler(plugin);
  }

  /// A scheduler that silently discards every call. Use this in widget
  /// tests and other environments without a real notifications plugin.
  const factory ReminderScheduler.noop() = _NoopReminderScheduler;

  /// Fixed notification id for the single app-level daily reminder. Amal ids
  /// are SQLite autoincrement starting at 1, so 0 never collides.
  static const int appReminderId = 0;

  /// Notification IDs for challenge nudges live above every amal ID (which are
  /// autoincrement row IDs starting at 1) so the two can never collide.
  static const int challengeIdBase = 1000000;

  static int challengeNotificationId(int challengeId, int dayOffset) =>
      challengeIdBase + challengeId * 8 + dayOffset;

  /// Per-challenge daily reminders. Deliberately outside the
  /// `challengeIdBase` block: `syncChallengeNudges` cancels every pending id
  /// there on every recompute, which would silently drop the reminder.
  static const int challengeReminderIdBase = 2000000;

  static int challengeReminderId(int challengeId) =>
      challengeReminderIdBase + challengeId;

  static bool isChallengeNotificationId(int id) =>
      id >= challengeIdBase && id < challengeReminderIdBase;

  Future<bool> requestPermissions();

  /// Sets the localized Android channel strings. Call once at startup and
  /// again whenever the app locale changes — Android picks up the new name
  /// and description the next time a notification is posted on the channel.
  void setChannelStrings({required String name, required String description});

  /// Schedule (or re-schedule) a daily repeating reminder for `id` at
  /// `hour:minute` in the user's local timezone. Any existing notification
  /// with the same id is replaced.
  ///
  /// `title` is used verbatim as the notification body, so callers pass the
  /// already-localized display title, not the raw stored one.
  ///
  /// We repeat daily even for weekly/monthly amal — the app's visibility
  /// rules handle "should it actually show this day?" at the UI layer, and
  /// a gentle daily ping is a fine v1 behavior.
  ///
  /// With [notBefore], nothing fires before that instant. Both platforms start
  /// a repeating reminder at its next time of day, so when that would be
  /// earlier, a single reminder is scheduled instead and the next sync on a
  /// later day restores the repeating one.
  Future<void> scheduleDaily({
    required int id,
    required String title,
    required int hour,
    required int minute,
    DateTime? notBefore,
  });

  /// Schedule (or replace) the single app-level daily reminder at `hour:minute`
  /// in local time, with the given already-localized `body`. Title is the app
  /// name. Cancel via `cancel(ReminderScheduler.appReminderId)`.
  Future<void> scheduleAppReminder({
    required int hour,
    required int minute,
    required String body,
  });

  /// Schedules a single notification at an absolute local date-time. Unlike
  /// [scheduleDaily] this does not repeat — the body is pre-computed for one
  /// specific day.
  Future<void> scheduleOneShot({
    required int id,
    required String body,
    required DateTime when,
  });

  Future<void> cancel(int id);

  Future<void> cancelAll();

  /// Ids of the notifications still waiting to fire.
  Future<Set<int>> pendingIds();
}

class _LocalReminderScheduler extends ReminderScheduler {
  _LocalReminderScheduler(this._plugin);

  final FlutterLocalNotificationsPlugin _plugin;

  // English defaults until main() resolves the user's locale.
  String _channelName = 'Amal reminders';
  String _channelDescription = 'Daily reminders for your tracked amal.';

  @override
  void setChannelStrings({required String name, required String description}) {
    _channelName = name;
    _channelDescription = description;
  }

  @override
  Future<bool> requestPermissions() async {
    final ios = _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    if (ios != null) {
      final granted = await ios.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );
      final result = granted ?? false;
      FirebaseAnalytics.instance.logEvent(
        name: 'notification_permission_result',
        parameters: {'platform': 'ios', 'granted': result ? 1 : 0},
      );
      return result;
    }

    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (android != null) {
      final granted = await android.requestNotificationsPermission();
      final result = granted ?? true;
      FirebaseAnalytics.instance.logEvent(
        name: 'notification_permission_result',
        parameters: {'platform': 'android', 'granted': result ? 1 : 0},
      );
      return result;
    }

    return true;
  }

  @override
  Future<void> scheduleDaily({
    required int id,
    required String title,
    required int hour,
    required int minute,
    DateTime? notBefore,
  }) async {
    if (notBefore != null) {
      final now = tz.TZDateTime.now(tz.local);
      var first = tz.TZDateTime(
        tz.local,
        now.year,
        now.month,
        now.day,
        hour,
        minute,
      );
      if (!first.isAfter(now)) first = first.add(const Duration(days: 1));
      final earliest = tz.TZDateTime.from(notBefore, tz.local);
      if (first.isBefore(earliest)) {
        while (first.isBefore(earliest)) {
          first = first.add(const Duration(days: 1));
        }
        await scheduleOneShot(id: id, body: title, when: first);
        return;
      }
    }
    await _scheduleDailyAt(
      id: id,
      title: 'Muhasaba',
      body: title,
      hour: hour,
      minute: minute,
    );
  }

  @override
  Future<void> scheduleAppReminder({
    required int hour,
    required int minute,
    required String body,
  }) => _scheduleDailyAt(
    id: ReminderScheduler.appReminderId,
    title: 'Muhasaba',
    body: body,
    hour: hour,
    minute: minute,
  );

  Future<void> _scheduleDailyAt({
    required int id,
    required String title,
    required String body,
    required int hour,
    required int minute,
  }) async {
    await _plugin.cancel(id: id);

    final now = tz.TZDateTime.now(tz.local);
    var first = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );
    if (!first.isAfter(now)) {
      first = first.add(const Duration(days: 1));
    }

    try {
      await _plugin.zonedSchedule(
        id: id,
        title: title,
        body: body,
        scheduledDate: first,
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            'muhasaba_reminders',
            _channelName,
            channelDescription: _channelDescription,
            importance: Importance.defaultImportance,
            priority: Priority.defaultPriority,
          ),
          iOS: const DarwinNotificationDetails(),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.time,
      );
    } on PlatformException catch (e) {
      // iOS refuses until notifications are allowed — even before the first
      // prompt. Launches and the prompt re-apply reminders, so it isn't fatal.
      debugPrint('ReminderScheduler: could not schedule $id: $e');
    }
  }

  @override
  Future<void> scheduleOneShot({
    required int id,
    required String body,
    required DateTime when,
  }) async {
    await _plugin.cancel(id: id);
    final scheduled = tz.TZDateTime.from(when, tz.local);
    if (!scheduled.isAfter(tz.TZDateTime.now(tz.local))) return;

    try {
      await _plugin.zonedSchedule(
        id: id,
        title: 'Muhasaba',
        body: body,
        scheduledDate: scheduled,
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            'muhasaba_reminders',
            _channelName,
            channelDescription: _channelDescription,
            importance: Importance.defaultImportance,
            priority: Priority.defaultPriority,
          ),
          iOS: const DarwinNotificationDetails(),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      );
    } on PlatformException catch (e) {
      debugPrint('ReminderScheduler: could not schedule $id: $e');
    }
  }

  @override
  Future<void> cancel(int id) => _plugin.cancel(id: id);

  @override
  Future<void> cancelAll() => _plugin.cancelAll();

  @override
  Future<Set<int>> pendingIds() async {
    try {
      final pending = await _plugin.pendingNotificationRequests();
      return {for (final p in pending) p.id};
    } on PlatformException catch (e) {
      debugPrint('ReminderScheduler: could not read pending notifications: $e');
      return const {};
    }
  }
}

class _NoopReminderScheduler extends ReminderScheduler {
  const _NoopReminderScheduler();

  @override
  Future<bool> requestPermissions() async => true;

  @override
  void setChannelStrings({required String name, required String description}) {}

  @override
  Future<void> scheduleDaily({
    required int id,
    required String title,
    required int hour,
    required int minute,
    DateTime? notBefore,
  }) async {}

  @override
  Future<void> scheduleAppReminder({
    required int hour,
    required int minute,
    required String body,
  }) async {}

  @override
  Future<void> scheduleOneShot({
    required int id,
    required String body,
    required DateTime when,
  }) async {}

  @override
  Future<void> cancel(int id) async {}

  @override
  Future<void> cancelAll() async {}

  @override
  Future<Set<int>> pendingIds() async => const {};
}

/// Parses a stored reminder string in `HH:mm` format. Returns `null` if the
/// string is malformed or out of range — callers treat that as "no reminder".
({int hour, int minute})? parseReminderTime(String? stored) {
  if (stored == null) return null;
  final parts = stored.split(':');
  if (parts.length != 2) return null;
  final h = int.tryParse(parts[0]);
  final m = int.tryParse(parts[1]);
  if (h == null || m == null) return null;
  if (h < 0 || h > 23 || m < 0 || m > 59) return null;
  return (hour: h, minute: m);
}
