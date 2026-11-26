import 'package:drift/drift.dart';

import '../../domain/models/excuse.dart';
import '../../domain/models/frequency.dart';
import '../../domain/models/seed_option_sets.dart';
import '../../domain/services/excuse_rules.dart';
import 'database.dart';

/// Inserts the first-run default amal list: the five fard prayers plus a
/// foundation set of sunnah prayers, daily adhkar, Quran routine, and a
/// monthly Sadaqah token. Called from `AppDatabase.migration.onCreate`.
Future<void> seedInitialAmals(AppDatabase db) async {
  final now = DateTime.now().toUtc();
  final entries = <AmalsCompanion>[
    _seed('Fajr', 0, now, icon: '🕌', category: 'Salah'),
    _seed('Dhuhr', 1, now, icon: '🕌', category: 'Salah'),
    _seed('Asr', 2, now, icon: '🕌', category: 'Salah'),
    _seed('Maghrib', 3, now, icon: '🕌', category: 'Salah'),
    _seed('Isha', 4, now, icon: '🕌', category: 'Salah'),
    _seed('Tahajjud', 5, now, icon: '🌙', category: 'Sunnah'),
    _seed('Duha', 6, now, icon: '☀️', category: 'Sunnah'),
    _seed('Morning Adhkar', 7, now, icon: '🌅', category: 'Dhikr'),
    _seed('Evening Adhkar', 8, now, icon: '🌇', category: 'Dhikr'),
    _seed('Tilawah', 9, now, icon: '📖', category: 'Quran'),
    _seed(
      'Surah Kahf',
      10,
      now,
      icon: '📜',
      category: 'Quran',
      frequency: Frequency.weekly,
      weeklyDays: '5',
    ),
    _seed(
      'Sadaqah',
      11,
      now,
      icon: '💰',
      category: 'Charity',
      frequency: Frequency.monthly,
    ),
  ];
  await db.batch((b) {
    b.insertAll(db.amals, entries);
  });
}

/// Seeds the default categories. Called from both `onCreate` and the v1 → v3
/// upgrade path. Uses `insertOrIgnore` so it's safe to call even when the
/// rows already exist (e.g. when a prior partial migration had already
/// created the table and seeded it).
///
/// Fresh installs on schemaVersion ≥ 3 get icons alongside the names. The
/// v2 → v3 upgrade path doesn't call this — it relies on
/// [assignSeedCategoryIcons] to backfill icons on the existing rows.
Future<void> seedCategories(AppDatabase db) async {
  await db.batch((b) {
    b.insertAll(db.categories, [
      CategoriesCompanion.insert(
        name: 'Salah',
        sortOrder: const Value(0),
        icon: const Value('🕌'),
      ),
      CategoriesCompanion.insert(
        name: 'Sunnah',
        sortOrder: const Value(1),
        icon: const Value('🌟'),
      ),
      CategoriesCompanion.insert(
        name: 'Dhikr',
        sortOrder: const Value(2),
        icon: const Value('📿'),
      ),
      CategoriesCompanion.insert(
        name: 'Dua',
        sortOrder: const Value(3),
        icon: const Value('🤲'),
      ),
      CategoriesCompanion.insert(
        name: 'Quran',
        sortOrder: const Value(4),
        icon: const Value('📖'),
      ),
      CategoriesCompanion.insert(
        name: 'Fasting',
        sortOrder: const Value(5),
        icon: const Value('🍽️'),
      ),
      CategoriesCompanion.insert(
        name: 'Charity',
        sortOrder: const Value(6),
        icon: const Value('💰'),
      ),
      CategoriesCompanion.insert(
        name: 'Knowledge',
        sortOrder: const Value(7),
        icon: const Value('📚'),
      ),
    ], mode: InsertMode.insertOrIgnore);
  });
}

/// Assigns icons to the seeded categories for existing installs that
/// upgraded from v2 (where `icon` didn't exist). The `IS NULL` guard means
/// we don't clobber any icon a user might have already set via the editor.
Future<void> assignSeedCategoryIcons(AppDatabase db) async {
  const mapping = <String, String>{
    'Salah': '🕌',
    'Sunnah': '🌟',
    'Dhikr': '📿',
    'Quran': '📖',
    'Charity': '💰',
  };
  for (final entry in mapping.entries) {
    await (db.update(db.categories)
          ..where((c) => c.name.equals(entry.key) & c.icon.isNull()))
        .write(CategoriesCompanion(icon: Value(entry.value)));
  }
}

/// Assigns icons and categories to existing seed amal (v1→v2 upgrade path).
Future<void> assignSeedIcons(AppDatabase db) async {
  const salahIcon = '🕌';
  const quranIcon = '📖';

  await (db.update(db.amals)..where(
        (a) =>
            a.isSeed.equals(true) &
            a.title.isIn(['Fajr', 'Dhuhr', 'Asr', 'Maghrib', 'Isha']),
      ))
      .write(
        const AmalsCompanion(icon: Value(salahIcon), category: Value('Salah')),
      );

  await (db.update(
    db.amals,
  )..where((a) => a.isSeed.equals(true) & a.title.equals('Tilawah'))).write(
    const AmalsCompanion(icon: Value(quranIcon), category: Value('Quran')),
  );
}

AmalsCompanion _seed(
  String title,
  int order,
  DateTime createdAt, {
  required String icon,
  String? category,
  Frequency frequency = Frequency.daily,
  String? weeklyDays,
  String? monthlyDates,
  int target = 1,
}) {
  return AmalsCompanion.insert(
    title: title,
    frequency: frequency,
    createdAt: createdAt,
    sortOrder: Value(order),
    isSeed: const Value(true),
    icon: Value(icon),
    category: Value(category),
    target: Value(target),
    weeklyDays: Value(weeklyDays),
    monthlyDates: Value(monthlyDates),
  );
}

/// Inserts the shipped option sets. Idempotent: a set whose `seedKey` is
/// already present is skipped entirely, so a user who edited or deleted one
/// never gets it re-created underneath them. Attaches to no amal.
Future<void> seedOptionSets(AppDatabase db) async {
  final now = DateTime.now().toUtc();
  for (var s = 0; s < kSeedOptionSets.length; s++) {
    final seed = kSeedOptionSets[s];
    final existing = await (db.select(
      db.optionSets,
    )..where((t) => t.seedKey.equals(seed.seedKey))).getSingleOrNull();
    if (existing != null) continue;

    final setId = await db
        .into(db.optionSets)
        .insert(
          OptionSetsCompanion.insert(
            name: seed.name,
            seedKey: Value(seed.seedKey),
            sortOrder: Value(s),
            createdAt: now,
          ),
        );
    await db.batch((b) {
      for (var i = 0; i < seed.items.length; i++) {
        b.insert(
          db.optionSetItems,
          OptionSetItemsCompanion.insert(
            setId: setId,
            label: seed.items[i].label,
            seedKey: Value(seed.items[i].key),
            sortOrder: Value(i),
          ),
        );
      }
    });
  }
}

/// Inserts the built-in excuse reasons and fills each one's pause list with
/// the suggestions for the amals and challenges already there. Idempotent: does
/// nothing once any built-in reason exists.
Future<void> seedExcuseReasons(AppDatabase db) async {
  final existing = await (db.select(
    db.excuseReasons,
  )..where((r) => r.builtinKey.isNotNull())).get();
  if (existing.isNotEmpty) return;

  final now = DateTime.now().toUtc();
  final amals = await db.select(db.amals).get();
  final challenges = await db.select(db.challenges).get();
  for (var i = 0; i < BuiltinReason.values.length; i++) {
    final reason = BuiltinReason.values[i];
    final id = await db
        .into(db.excuseReasons)
        .insert(
          ExcuseReasonsCompanion.insert(
            builtinKey: Value(reason.key),
            icon: reason.icon,
            sortOrder: Value(i),
            createdAt: now,
          ),
        );
    await db.batch((b) {
      b.insertAll(db.excuseAmalPauses, [
        for (final a in amals)
          if (isSuggestedAmal(reason, a))
            ExcuseAmalPausesCompanion.insert(reasonId: id, amalId: a.id),
      ], mode: InsertMode.insertOrIgnore);
      b.insertAll(db.excuseChallengePauses, [
        for (final c in challenges)
          if (isSuggestedChallenge(reason, c))
            ExcuseChallengePausesCompanion.insert(
              reasonId: id,
              challengeId: c.id,
            ),
      ], mode: InsertMode.insertOrIgnore);
    });
  }
}
