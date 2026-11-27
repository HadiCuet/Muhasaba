import 'package:drift/drift.dart';

import '../../domain/models/excuse.dart';
import '../../domain/services/excuse_rules.dart';
import '../../domain/services/excused_days.dart';
import '../db/daos/excuse_dao.dart';
import '../db/daos/settings_dao.dart';
import '../db/database.dart';

/// A deleted stretch, kept so Undo can put it back exactly.
class DeletedStretch {
  const DeletedStretch(this.span, this.lastDayAmals);

  final ExcusedSpanRow span;
  final Set<int> lastDayAmals;
}

/// Reasons, pause lists, stretches and last-day choices.
class ExcuseRepository {
  ExcuseRepository(this._db);

  final AppDatabase _db;

  ExcuseDao get _dao => _db.excuseDao;
  SettingsDao get _settings => _db.settingsDao;

  Stream<ExcuseData> watchData() => _dao.watchData();
  Future<ExcuseData> loadData() => _dao.loadData();

  // ── Settings ─────────────────────────────────────────────────────────────

  Stream<int?> watchLastReasonId() => _settings
      .watch(SettingKeys.excuseLastReason)
      .map((v) => v == null ? null : int.tryParse(v));

  Future<void> setLastReasonId(int id) =>
      _settings.setInt(SettingKeys.excuseLastReason, id);

  Stream<bool> watchScreenSeen() =>
      _settings.watch(SettingKeys.excusedScreenSeen).map((v) => v == '1');

  Future<void> markScreenSeen() =>
      _settings.set(SettingKeys.excusedScreenSeen, '1');

  // ── Reasons ──────────────────────────────────────────────────────────────

  /// A new reason pauses nothing until the user chooses.
  Future<int> createReason({required String name, required String icon}) {
    return _dao.insertReason(
      ExcuseReasonsCompanion.insert(
        name: Value(name),
        icon: icon,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<void> renameReason(
    int id, {
    required String name,
    required String icon,
  }) => _dao.updateReason(
    id,
    ExcuseReasonsCompanion(name: Value(name), icon: Value(icon)),
  );

  Future<void> deleteReason(int id) => _dao.updateReason(
    id,
    ExcuseReasonsCompanion(deletedAt: Value(DateTime.now().toUtc())),
  );

  Future<void> restoreReason(int id) => _dao.updateReason(
    id,
    const ExcuseReasonsCompanion(deletedAt: Value(null)),
  );

  Future<void> setHidden(int id, bool hidden) =>
      _dao.updateReason(id, ExcuseReasonsCompanion(hidden: Value(hidden)));

  // ── Pause lists ──────────────────────────────────────────────────────────

  Future<void> setAmalPaused(int reasonId, int amalId, bool paused) =>
      _dao.setAmalPaused(reasonId, amalId, paused);

  Future<void> setAmalsPaused(
    int reasonId,
    Iterable<int> amalIds,
    bool paused,
  ) => _dao.setAmalsPaused(reasonId, amalIds, paused);

  Future<void> setChallengePaused(int reasonId, int challengeId, bool paused) =>
      _dao.setChallengePaused(reasonId, challengeId, paused);

  Future<void> setChallengesPaused(
    int reasonId,
    Iterable<int> challengeIds,
    bool paused,
  ) => _dao.setChallengesPaused(reasonId, challengeIds, paused);

  /// Puts [reason]'s list for [amals] and [challenges] back to the §5.2
  /// suggestions. Items not passed in (archived amals, past challenges) keep
  /// whatever they had.
  Future<void> resetToSuggested(
    ExcuseReasonRow reason,
    List<AmalRow> amals,
    List<ChallengeRow> challenges,
  ) {
    final builtin = reason.builtin;
    return _db.transaction(() async {
      await _dao.setAmalsPaused(reason.id, [
        for (final a in amals)
          if (isSuggestedAmal(builtin, a) && !isPrayerLocked(a.title, reason))
            a.id,
      ], true);
      await _dao.setAmalsPaused(reason.id, [
        for (final a in amals)
          if (!isSuggestedAmal(builtin, a)) a.id,
      ], false);
      await _dao.setChallengesPaused(reason.id, [
        for (final c in challenges)
          if (isSuggestedChallenge(builtin, c)) c.id,
      ], true);
      await _dao.setChallengesPaused(reason.id, [
        for (final c in challenges)
          if (!isSuggestedChallenge(builtin, c)) c.id,
      ], false);
    });
  }

  // ── Stretches ────────────────────────────────────────────────────────────

  /// The stretch, other than [excludeId], that [first]..[last] would overlap.
  /// A stretch without a last day runs on with no end, so two of them always
  /// overlap: only one is open at a time, planned ones included.
  static ExcusedSpanRow? overlapping(
    List<ExcusedSpanRow> spans, {
    required DateTime first,
    required DateTime? last,
    int? excludeId,
  }) {
    for (final s in spans) {
      if (s.id == excludeId) continue;
      final sLast = s.lastDay;
      final before = last != null && last.isBefore(s.firstDay);
      final after = sLast != null && first.isAfter(sLast);
      if (!before && !after) return s;
    }
    return null;
  }

  /// The stretch Start would reopen instead of adding: one with [reasonId]
  /// that ended [today] and is the only one in the way.
  static ExcusedSpanRow? reopenable(
    List<ExcusedSpanRow> spans, {
    required int reasonId,
    required DateTime first,
    required DateTime today,
  }) {
    final hit = overlapping(spans, first: first, last: null);
    if (hit == null ||
        hit.reasonId != reasonId ||
        hit.lastDay == null ||
        hit.lastDay != today) {
      return null;
    }
    final other = overlapping(
      spans,
      first: first,
      last: null,
      excludeId: hit.id,
    );
    return other == null ? hit : null;
  }

  /// Starts a stretch, or reopens the one [reopenable] finds. Returns its id.
  Future<int> start({
    required int reasonId,
    required DateTime firstDay,
    required DateTime today,
  }) async {
    final spans = (await _dao.loadData()).spans;
    final reopen = reopenable(
      spans,
      reasonId: reasonId,
      first: firstDay,
      today: today,
    );
    final int id;
    if (reopen != null) {
      id = reopen.id;
      await _db.transaction(() async {
        await _dao.updateSpan(
          id,
          ExcusedSpansCompanion(
            firstDay: Value(
              firstDay.isBefore(reopen.firstDay) ? firstDay : reopen.firstDay,
            ),
            lastDay: const Value(null),
          ),
        );
        await _dao.replaceLastDay(id, const {});
      });
    } else {
      id = await _dao.insertSpan(
        ExcusedSpansCompanion.insert(
          reasonId: reasonId,
          firstDay: firstDay,
          createdAt: DateTime.now().toUtc(),
        ),
      );
    }
    await setLastReasonId(reasonId);
    return id;
  }

  Future<void> end({
    required int spanId,
    required DateTime lastDay,
    required Set<int> excusedOnLastDay,
  }) {
    return _db.transaction(() async {
      await _dao.updateSpan(
        spanId,
        ExcusedSpansCompanion(lastDay: Value(lastDay)),
      );
      await _dao.replaceLastDay(spanId, excusedOnLastDay);
    });
  }

  /// Saves an edited stretch, or adds one when [id] is null. A null [lastDay]
  /// keeps it ongoing.
  Future<int> save({
    int? id,
    required int reasonId,
    required DateTime firstDay,
    required DateTime? lastDay,
    required Set<int> excusedOnLastDay,
  }) {
    return _db.transaction(() async {
      final int spanId;
      if (id == null) {
        spanId = await _dao.insertSpan(
          ExcusedSpansCompanion.insert(
            reasonId: reasonId,
            firstDay: firstDay,
            lastDay: Value(lastDay),
            createdAt: DateTime.now().toUtc(),
          ),
        );
      } else {
        spanId = id;
        await _dao.updateSpan(
          id,
          ExcusedSpansCompanion(
            reasonId: Value(reasonId),
            firstDay: Value(firstDay),
            lastDay: Value(lastDay),
          ),
        );
      }
      await _dao.replaceLastDay(
        spanId,
        lastDay == null ? const {} : excusedOnLastDay,
      );
      return spanId;
    });
  }

  Future<DeletedStretch?> deleteStretch(int id) async {
    final data = await _dao.loadData();
    final span = data.spans.where((s) => s.id == id).firstOrNull;
    if (span == null) return null;
    await _dao.deleteSpan(id);
    return DeletedStretch(span, data.lastDayAmals[id] ?? const {});
  }

  Future<void> restoreStretch(DeletedStretch deleted) {
    return _db.transaction(() async {
      await _dao.insertSpan(deleted.span.toCompanion(true));
      await _dao.replaceLastDay(deleted.span.id, deleted.lastDayAmals);
    });
  }
}
