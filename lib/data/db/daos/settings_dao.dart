import 'package:drift/drift.dart';

import '../database.dart';
import '../tables.dart';

part 'settings_dao.g.dart';

/// Canonical setting keys. Kept as string constants so migrations can rename
/// them without runtime string searches across the codebase.
class SettingKeys {
  SettingKeys._();
  static const startOfWeek = 'start_of_week'; // 1..7, DateTime.monday = 1
  static const startOfMonth = 'start_of_month'; // 1..31
  static const rolloverHour = 'rollover_hour'; // 0..23
  static const themeMode = 'theme_mode'; // system | light | dark
  static const todayViewMode = 'today_view_mode'; // flat | grouped
  static const locale = 'locale'; // BCP-47 tag e.g. "ar", "bn", null=system
  static const dailyReminderEnabled = 'daily_reminder_enabled'; // "1" | "0"
  static const dailyReminderTime = 'daily_reminder_time'; // "HH:mm"
  static const dailyReminderPermissionAsked =
      'daily_reminder_permission_asked'; // "1" | "0"
  static const tutorialSeen = 'tutorial_seen'; // "1" | "0"
  static const challengeTutorialSeen = 'challenge_tutorial_seen'; // "1" | "0"
  static const supporterProduct =
      'supporter_product'; // TipTier.productId, absent = none
  static const supportTipCount = 'support_tip_count';
  static const supporterSince = 'supporter_since'; // ISO-8601, empty = none
  static const supportPromptState =
      'support_prompt_state'; // pending | snoozed | never | done
  static const supportSnoozedAtActiveDays = 'support_snoozed_at_active_days';
  static const supportAskCount = 'support_ask_count'; // 0..3
  static const supportIntroSeen = 'support_intro_seen'; // "1" | "0"
  static const supportPromptShownOn = 'support_prompt_shown_on'; // yyyy-MM-dd
  static const supportCardShownOn = 'support_card_shown_on'; // yyyy-MM-dd
  static const supportCardHiddenOn = 'support_card_hidden_on'; // yyyy-MM-dd
  static const supportCardNotNowOn = 'support_card_not_now_on'; // yyyy-MM-dd
  static const excuseLastReason = 'excuse_last_reason'; // excuse_reasons.id
  static const excusedScreenSeen = 'excused_screen_seen'; // "1" | absent
}

@DriftAccessor(tables: [SettingsKv])
class SettingsDao extends DatabaseAccessor<AppDatabase>
    with _$SettingsDaoMixin {
  SettingsDao(super.db);

  Stream<Map<String, String>> watchAll() {
    return select(
      settingsKv,
    ).watch().map((rows) => {for (final r in rows) r.key: r.value});
  }

  Future<Map<String, String>> getAll() async {
    final rows = await select(settingsKv).get();
    return {for (final r in rows) r.key: r.value};
  }

  Stream<String?> watch(String key) {
    return (select(settingsKv)..where((s) => s.key.equals(key)))
        .watchSingleOrNull()
        .map((row) => row?.value);
  }

  Future<String?> get(String key) async {
    final row = await (select(
      settingsKv,
    )..where((s) => s.key.equals(key))).getSingleOrNull();
    return row?.value;
  }

  Future<void> set(String key, String value) {
    return into(settingsKv).insertOnConflictUpdate(
      SettingsKvCompanion.insert(key: key, value: value),
    );
  }

  Future<void> setInt(String key, int value) => set(key, value.toString());

  Future<void> setAll(Map<String, String> values) {
    return batch((b) {
      b.insertAllOnConflictUpdate(settingsKv, [
        for (final e in values.entries)
          SettingsKvCompanion.insert(key: e.key, value: e.value),
      ]);
    });
  }

  Future<int?> getInt(String key) async {
    final v = await get(key);
    if (v == null) return null;
    return int.tryParse(v);
  }
}
