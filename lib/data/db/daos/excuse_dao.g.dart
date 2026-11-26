// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'excuse_dao.dart';

// ignore_for_file: type=lint
mixin _$ExcuseDaoMixin on DatabaseAccessor<AppDatabase> {
  $ExcuseReasonsTable get excuseReasons => attachedDatabase.excuseReasons;
  $OptionSetsTable get optionSets => attachedDatabase.optionSets;
  $AmalsTable get amals => attachedDatabase.amals;
  $ExcuseAmalPausesTable get excuseAmalPauses =>
      attachedDatabase.excuseAmalPauses;
  $ChallengesTable get challenges => attachedDatabase.challenges;
  $ExcuseChallengePausesTable get excuseChallengePauses =>
      attachedDatabase.excuseChallengePauses;
  $ExcusedSpansTable get excusedSpans => attachedDatabase.excusedSpans;
  $ExcusedSpanLastDayTable get excusedSpanLastDay =>
      attachedDatabase.excusedSpanLastDay;
  ExcuseDaoManager get managers => ExcuseDaoManager(this);
}

class ExcuseDaoManager {
  final _$ExcuseDaoMixin _db;
  ExcuseDaoManager(this._db);
  $$ExcuseReasonsTableTableManager get excuseReasons =>
      $$ExcuseReasonsTableTableManager(_db.attachedDatabase, _db.excuseReasons);
  $$OptionSetsTableTableManager get optionSets =>
      $$OptionSetsTableTableManager(_db.attachedDatabase, _db.optionSets);
  $$AmalsTableTableManager get amals =>
      $$AmalsTableTableManager(_db.attachedDatabase, _db.amals);
  $$ExcuseAmalPausesTableTableManager get excuseAmalPauses =>
      $$ExcuseAmalPausesTableTableManager(
        _db.attachedDatabase,
        _db.excuseAmalPauses,
      );
  $$ChallengesTableTableManager get challenges =>
      $$ChallengesTableTableManager(_db.attachedDatabase, _db.challenges);
  $$ExcuseChallengePausesTableTableManager get excuseChallengePauses =>
      $$ExcuseChallengePausesTableTableManager(
        _db.attachedDatabase,
        _db.excuseChallengePauses,
      );
  $$ExcusedSpansTableTableManager get excusedSpans =>
      $$ExcusedSpansTableTableManager(_db.attachedDatabase, _db.excusedSpans);
  $$ExcusedSpanLastDayTableTableManager get excusedSpanLastDay =>
      $$ExcusedSpanLastDayTableTableManager(
        _db.attachedDatabase,
        _db.excusedSpanLastDay,
      );
}
