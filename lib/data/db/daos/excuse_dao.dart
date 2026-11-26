import 'package:drift/drift.dart';

import '../../../domain/models/excuse.dart';
import '../../../domain/services/excuse_rules.dart';
import '../../../domain/services/excused_days.dart';
import '../database.dart';
import '../tables.dart';

part 'excuse_dao.g.dart';

@DriftAccessor(
  tables: [
    ExcuseReasons,
    ExcuseAmalPauses,
    ExcuseChallengePauses,
    ExcusedSpans,
    ExcusedSpanLastDay,
    Amals,
  ],
)
class ExcuseDao extends DatabaseAccessor<AppDatabase> with _$ExcuseDaoMixin {
  ExcuseDao(super.db);

  /// Emits a fresh [ExcuseData] whenever any excuse table changes, and when
  /// amals change (an amal renamed to or from a prayer title moves in or out
  /// of the prayer lock).
  Stream<ExcuseData> watchData() async* {
    yield await loadData();
    await for (final _ in db.tableUpdates(
      TableUpdateQuery.onAllTables([
        excuseReasons,
        excuseAmalPauses,
        excuseChallengePauses,
        excusedSpans,
        excusedSpanLastDay,
        amals,
      ]),
    )) {
      yield await loadData();
    }
  }

  Future<ExcuseData> loadData() async {
    final reasons =
        await (select(excuseReasons)..orderBy([
              (r) => OrderingTerm.asc(r.sortOrder),
              (r) => OrderingTerm.asc(r.id),
            ]))
            .get();
    final spans =
        await (select(excusedSpans)..orderBy([
              (s) => OrderingTerm.asc(s.firstDay),
              (s) => OrderingTerm.asc(s.id),
            ]))
            .get();
    final amalPauses = <int, Set<int>>{};
    for (final p in await select(excuseAmalPauses).get()) {
      (amalPauses[p.reasonId] ??= <int>{}).add(p.amalId);
    }
    final challengePauses = <int, Set<int>>{};
    for (final p in await select(excuseChallengePauses).get()) {
      (challengePauses[p.reasonId] ??= <int>{}).add(p.challengeId);
    }
    final lastDay = <int, Set<int>>{};
    for (final p in await select(excusedSpanLastDay).get()) {
      (lastDay[p.spanId] ??= <int>{}).add(p.amalId);
    }
    final prayerRows =
        await (selectOnly(amals)
              ..addColumns([amals.id])
              ..where(amals.title.isIn(kFivePrayerTitles)))
            .get();
    return ExcuseData(
      reasons: reasons,
      spans: spans,
      amalPauses: amalPauses,
      challengePauses: challengePauses,
      lastDayAmals: lastDay,
      prayerAmalIds: {for (final r in prayerRows) r.read(amals.id)!},
    );
  }

  // ── Reasons ──────────────────────────────────────────────────────────────

  Future<int> insertReason(ExcuseReasonsCompanion entry) async {
    final maxOrder = await customSelect(
      'SELECT COALESCE(MAX(sort_order), -1) AS m FROM excuse_reasons',
    ).getSingle();
    return into(
      excuseReasons,
    ).insert(entry.copyWith(sortOrder: Value(maxOrder.read<int>('m') + 1)));
  }

  Future<void> updateReason(int id, ExcuseReasonsCompanion changes) {
    return (update(
      excuseReasons,
    )..where((r) => r.id.equals(id))).write(changes);
  }

  // ── Pause lists ──────────────────────────────────────────────────────────

  Future<void> setAmalPaused(int reasonId, int amalId, bool paused) async {
    if (paused) {
      await into(excuseAmalPauses).insert(
        ExcuseAmalPausesCompanion.insert(reasonId: reasonId, amalId: amalId),
        mode: InsertMode.insertOrIgnore,
      );
    } else {
      await (delete(excuseAmalPauses)..where(
            (p) => p.reasonId.equals(reasonId) & p.amalId.equals(amalId),
          ))
          .go();
    }
  }

  Future<void> setAmalsPaused(
    int reasonId,
    Iterable<int> amalIds,
    bool paused,
  ) async {
    final ids = amalIds.toList();
    if (ids.isEmpty) return;
    if (paused) {
      await batch((b) {
        b.insertAll(excuseAmalPauses, [
          for (final id in ids)
            ExcuseAmalPausesCompanion.insert(reasonId: reasonId, amalId: id),
        ], mode: InsertMode.insertOrIgnore);
      });
    } else {
      await (delete(
        excuseAmalPauses,
      )..where((p) => p.reasonId.equals(reasonId) & p.amalId.isIn(ids))).go();
    }
  }

  Future<void> setChallengePaused(
    int reasonId,
    int challengeId,
    bool paused,
  ) async {
    if (paused) {
      await into(excuseChallengePauses).insert(
        ExcuseChallengePausesCompanion.insert(
          reasonId: reasonId,
          challengeId: challengeId,
        ),
        mode: InsertMode.insertOrIgnore,
      );
    } else {
      await (delete(excuseChallengePauses)..where(
            (p) =>
                p.reasonId.equals(reasonId) & p.challengeId.equals(challengeId),
          ))
          .go();
    }
  }

  Future<void> setChallengesPaused(
    int reasonId,
    Iterable<int> challengeIds,
    bool paused,
  ) async {
    final ids = challengeIds.toList();
    if (ids.isEmpty) return;
    if (paused) {
      await batch((b) {
        b.insertAll(excuseChallengePauses, [
          for (final id in ids)
            ExcuseChallengePausesCompanion.insert(
              reasonId: reasonId,
              challengeId: id,
            ),
        ], mode: InsertMode.insertOrIgnore);
      });
    } else {
      await (delete(excuseChallengePauses)..where(
            (p) => p.reasonId.equals(reasonId) & p.challengeId.isIn(ids),
          ))
          .go();
    }
  }

  /// Sets which live reasons pause [amalId]. Deleted reasons keep their lists
  /// for their past stretches.
  Future<void> setReasonsForAmal(int amalId, Set<int> reasonIds) {
    return transaction(() async {
      final live = await _liveReasonIds();
      await (delete(excuseAmalPauses)..where(
            (p) =>
                p.amalId.equals(amalId) &
                p.reasonId.isIn(live) &
                p.reasonId.isNotIn(reasonIds),
          ))
          .go();
      for (final id in reasonIds.where(live.contains)) {
        await setAmalPaused(id, amalId, true);
      }
    });
  }

  Future<void> setReasonsForChallenge(int challengeId, Set<int> reasonIds) {
    return transaction(() async {
      final live = await _liveReasonIds();
      await (delete(excuseChallengePauses)..where(
            (p) =>
                p.challengeId.equals(challengeId) &
                p.reasonId.isIn(live) &
                p.reasonId.isNotIn(reasonIds),
          ))
          .go();
      for (final id in reasonIds.where(live.contains)) {
        await setChallengePaused(id, challengeId, true);
      }
    });
  }

  /// The live built-in reasons that suggest pausing [amal].
  Future<Set<int>> suggestedReasonsForAmal(AmalRow amal) async {
    return {
      for (final r in await _liveReasons())
        if (r.builtin != null && isSuggestedAmal(r.builtin, amal)) r.id,
    };
  }

  Future<Set<int>> suggestedReasonsForChallenge(ChallengeRow challenge) async {
    return {
      for (final r in await _liveReasons())
        if (r.builtin != null && isSuggestedChallenge(r.builtin, challenge))
          r.id,
    };
  }

  Future<List<ExcuseReasonRow>> _liveReasons() =>
      (select(excuseReasons)..where((r) => r.deletedAt.isNull())).get();

  Future<List<int>> _liveReasonIds() async => [
    for (final r in await _liveReasons()) r.id,
  ];

  // ── Stretches ────────────────────────────────────────────────────────────

  Future<int> insertSpan(ExcusedSpansCompanion entry) =>
      into(excusedSpans).insert(entry);

  Future<void> updateSpan(int id, ExcusedSpansCompanion changes) {
    return (update(excusedSpans)..where((s) => s.id.equals(id))).write(changes);
  }

  Future<void> deleteSpan(int id) =>
      (delete(excusedSpans)..where((s) => s.id.equals(id))).go();

  Future<void> replaceLastDay(int spanId, Iterable<int> amalIds) async {
    await (delete(
      excusedSpanLastDay,
    )..where((p) => p.spanId.equals(spanId))).go();
    final ids = amalIds.toSet();
    if (ids.isEmpty) return;
    await batch((b) {
      b.insertAll(excusedSpanLastDay, [
        for (final id in ids)
          ExcusedSpanLastDayCompanion.insert(spanId: spanId, amalId: id),
      ], mode: InsertMode.insertOrIgnore);
    });
  }
}
