import 'package:drift/drift.dart';

import '../../core/time/day_boundary.dart';
import '../../domain/models/app_settings.dart';
import '../../domain/models/challenge.dart';
import '../../domain/services/excused_days.dart';
import '../../domain/services/reminder_scheduler.dart';
import '../../domain/services/reminder_sync.dart';
import '../db/daos/challenge_dao.dart';
import '../db/daos/settings_dao.dart';
import '../db/database.dart';

/// Thin wrapper over [ChallengeDao] for the UI layer, matching the shape of
/// `AmalRepository`.
class ChallengeRepository {
  ChallengeRepository(this._dao, this._scheduler);

  final ChallengeDao _dao;
  final ReminderScheduler _scheduler;

  Stream<List<ChallengeRow>> watchAll() => _dao.watchAll();
  Stream<Map<int, int>> watchProgress() => _dao.watchProgress();
  Stream<List<ChallengeEntryRow>> watchEntries(int id) => _dao.watchEntries(id);
  Stream<Map<int, int>> watchAmountsForDate(DateTime date) =>
      _dao.watchAmountsForDate(date);
  Future<ChallengeRow?> getById(int id) => _dao.getById(id);

  /// Creates a new challenge and schedules its daily reminder if a valid
  /// reminder time is provided.
  ///
  /// [title] is the canonical value stored in the DB; [notificationTitle] is
  /// its localized rendering, used for the notification body. They differ for
  /// template titles, which are stored in English and translated at display
  /// time.
  ///
  /// [pauseReasonIds] are the excuse reasons it pauses for; `null` takes the
  /// suggested ones.
  Future<int> create({
    required String title,
    required String notificationTitle,
    required String icon,
    required ChallengeMode mode,
    required int target,
    required int stepSize,
    String? unit,
    String? category,
    String? reminderTime,
    required DateTime startDate,
    DateTime? endExclusive,
    Set<int>? pauseReasonIds,
  }) async {
    final id = await _dao.insertChallenge(
      ChallengesCompanion.insert(
        title: title,
        icon: Value(icon),
        mode: mode,
        target: target,
        stepSize: Value(stepSize),
        unit: Value(unit),
        category: Value(category),
        reminderTime: Value(reminderTime),
        startDate: startDate,
        endExclusive: Value(endExclusive),
        status: ChallengeStatus.active,
        createdAt: DateTime.now().toUtc(),
      ),
    );
    final excuses = _dao.attachedDatabase.excuseDao;
    final row = await _dao.getById(id);
    if (row != null) {
      await excuses.setReasonsForChallenge(
        id,
        pauseReasonIds ?? await excuses.suggestedReasonsForChallenge(row),
      );
    }
    await _applyReminder(id, notificationTitle, reminderTime);
    return id;
  }

  /// See [create] for why [notificationTitle] is passed separately.
  ///
  /// [pauseReasonIds], when given, replaces the excuse reasons it pauses for.
  Future<bool> update(
    ChallengeRow row, {
    required String notificationTitle,
    Set<int>? pauseReasonIds,
  }) async {
    final ok = await _dao.updateChallenge(row);
    if (pauseReasonIds != null) {
      await _dao.attachedDatabase.excuseDao.setReasonsForChallenge(
        row.id,
        pauseReasonIds,
      );
    }
    await _applyReminder(row.id, notificationTitle, row.reminderTime);
    if (pauseReasonIds != null && row.status != ChallengeStatus.ended) {
      final fresh = await _dao.getById(row.id);
      if (fresh != null) await _reconcileStatus(fresh, notificationTitle);
    }
    return ok;
  }

  Future<void> _applyReminder(
    int id,
    String notificationTitle,
    String? reminderTime,
  ) async {
    final gate = await ReminderGate.load(_dao.attachedDatabase);
    await gate.scheduleChallenge(
      _scheduler,
      challengeId: id,
      title: notificationTitle,
      reminderTime: reminderTime,
    );
  }

  Future<int> remove(int id) async {
    final deleted = await _dao.deleteChallenge(id);
    for (var d = 0; d < 8; d++) {
      await _scheduler.cancel(ReminderScheduler.challengeNotificationId(id, d));
    }
    await _scheduler.cancel(ReminderScheduler.challengeReminderId(id));
    return deleted;
  }

  /// See [create] for why [notificationTitle] is passed separately.
  Future<void> setDayAmount({
    required ChallengeRow challenge,
    required DateTime muhasabaDate,
    required int amount,
    required String notificationTitle,
  }) async {
    await _dao.setEntry(
      challengeId: challenge.id,
      muhasabaDate: muhasabaDate,
      amount: amount,
    );
    await _reconcileStatus(challenge, notificationTitle);
  }

  /// Re-derives every challenge's status after excused days changed a
  /// target. [titleOf] gives the localized notification title.
  Future<void> reconcileAll(String Function(ChallengeRow) titleOf) async {
    for (final c in await _dao.getAll()) {
      if (c.status == ChallengeStatus.ended) continue;
      await _reconcileStatus(c, titleOf(c));
    }
  }

  /// The target after excused days came off it (§9.3).
  Future<int> _effectiveTarget(ChallengeRow challenge) async {
    final db = _dao.attachedDatabase;
    final data = await db.excuseDao.loadData();
    if (data.spans.isEmpty) return challenge.target;
    final rollover =
        await db.settingsDao.getInt(SettingKeys.rolloverHour) ??
        AppSettings.defaults.rolloverHour;
    final excused = ExcusedDays(
      data,
      today: muhasabaDateOf(DateTime.now(), rollover),
    );
    final logged = {
      for (final e in await _dao.getEntries(challenge.id))
        if (e.amount > 0) ExcusedDays.dayKey(e.muhasabaDate),
    };
    return excused.challenge(challenge, logged).target;
  }

  /// Status is derived from the entries, never latched: completing and then
  /// undoing a mis-tap must return the challenge to the active list.
  Future<void> _reconcileStatus(
    ChallengeRow challenge,
    String notificationTitle,
  ) async {
    final progress = (await _dao.getProgress())[challenge.id] ?? 0;
    final done = progress >= await _effectiveTarget(challenge);
    if (done && challenge.status != ChallengeStatus.completed) {
      await _dao.setStatus(
        challenge.id,
        ChallengeStatus.completed,
        completedAt: DateTime.now().toUtc(),
      );
      await _scheduler.cancel(
        ReminderScheduler.challengeReminderId(challenge.id),
      );
    } else if (!done && challenge.status == ChallengeStatus.completed) {
      await _dao.setStatus(
        challenge.id,
        ChallengeStatus.active,
        completionSeen: false,
      );
      await _dao.moveToEnd(challenge.id);
      await _applyReminder(
        challenge.id,
        notificationTitle,
        challenge.reminderTime,
      );
    }
  }

  Future<void> markEnded(int id) async {
    await _dao.setStatus(id, ChallengeStatus.ended, expiryHandled: true);
    await _scheduler.cancel(ReminderScheduler.challengeReminderId(id));
  }

  Future<void> extend(ChallengeRow row, DateTime newEndExclusive) {
    return _dao.updateChallenge(
      row.copyWith(
        endExclusive: Value(newEndExclusive),
        expiryHandled: false,
        status: ChallengeStatus.active,
      ),
    );
  }

  /// Batch-update sort orders for drag-to-reorder.
  Future<void> reorder(Map<int, int> idToSortOrder) =>
      _dao.updateSortOrders(idToSortOrder);

  Future<void> markCompletionsSeen() => _dao.markCompletionsSeen();
}
