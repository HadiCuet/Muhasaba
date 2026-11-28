import 'package:flutter/material.dart';

import '../../domain/models/app_settings.dart';
import '../../domain/models/support_prompt_state.dart';
import '../../domain/models/tip_tier.dart';
import '../db/daos/settings_dao.dart';

/// Hydrates `AppSettings` from the `settings_kv` key/value table and writes
/// changes back through the DAO.
class SettingsRepository {
  SettingsRepository(this._dao);

  final SettingsDao _dao;

  Stream<AppSettings> watch() {
    return _dao.watchAll().map(_fromMap);
  }

  Future<AppSettings> get() async {
    return _fromMap(await _dao.getAll());
  }

  Future<void> setStartOfWeek(int day) =>
      _dao.setInt(SettingKeys.startOfWeek, day);

  Future<void> setStartOfMonth(int date) =>
      _dao.setInt(SettingKeys.startOfMonth, date);

  Future<void> setRolloverHour(int hour) =>
      _dao.setInt(SettingKeys.rolloverHour, hour);

  Future<void> setThemeMode(ThemeMode mode) =>
      _dao.set(SettingKeys.themeMode, mode.name);

  Future<void> setTodayViewMode(String mode) =>
      _dao.set(SettingKeys.todayViewMode, mode);

  Future<void> setLocale(String? tag) async {
    if (tag == null) {
      // Delete the key so system default is used.
      await _dao.set(SettingKeys.locale, '');
    } else {
      await _dao.set(SettingKeys.locale, tag);
    }
  }

  Future<void> setDailyReminderEnabled(bool enabled) =>
      _dao.set(SettingKeys.dailyReminderEnabled, enabled ? '1' : '0');

  Future<void> setDailyReminderTime(String time) =>
      _dao.set(SettingKeys.dailyReminderTime, time);

  Future<void> setDailyReminderPermissionAsked(bool asked) =>
      _dao.set(SettingKeys.dailyReminderPermissionAsked, asked ? '1' : '0');

  Future<bool> getDailyReminderPermissionAsked() async {
    final v = await _dao.get(SettingKeys.dailyReminderPermissionAsked);
    return v == '1';
  }

  Future<void> setTutorialSeen(bool seen) =>
      _dao.set(SettingKeys.tutorialSeen, seen ? '1' : '0');

  Future<bool> getTutorialSeen() async {
    final v = await _dao.get(SettingKeys.tutorialSeen);
    return v == '1';
  }

  Future<void> setChallengeTutorialSeen(bool seen) =>
      _dao.set(SettingKeys.challengeTutorialSeen, seen ? '1' : '0');

  Future<bool> getChallengeTutorialSeen() async {
    final v = await _dao.get(SettingKeys.challengeTutorialSeen);
    return v == '1';
  }

  Future<void> setSupportPromptState(SupportPromptState state) =>
      _dao.set(SettingKeys.supportPromptState, state.name);

  Future<void> setSupportAskCount(int count) =>
      _dao.setInt(SettingKeys.supportAskCount, count);

  Future<void> setSupportIntroSeen(bool seen) =>
      _dao.set(SettingKeys.supportIntroSeen, seen ? '1' : '0');

  Future<void> setSupportPromptShownOn(DateTime day) =>
      _dao.set(SettingKeys.supportPromptShownOn, _formatDay(day));

  Future<void> setSupportCardShownOn(DateTime day) =>
      _dao.set(SettingKeys.supportCardShownOn, _formatDay(day));

  /// Puts the Today support card away for [day]; [notNow] also starts the
  /// longer wait before it may come back.
  Future<void> hideSupportCard(DateTime day, {bool notNow = false}) =>
      _dao.setAll({
        SettingKeys.supportCardHiddenOn: _formatDay(day),
        if (notNow) SettingKeys.supportCardNotNowOn: _formatDay(day),
      });

  Future<void> snoozeSupportPrompt({required int activeDays}) => _dao.setAll({
    SettingKeys.supportPromptState: SupportPromptState.snoozed.name,
    SettingKeys.supportSnoozedAtActiveDays: activeDays.toString(),
  });

  Future<void> recordTip(TipTier tier, {required DateTime now}) async {
    final current = await get();
    final held = TipTier.fromProductId(current.supporterProductId);
    final best = held == null || tier.rank > held.rank ? tier : held;
    await _dao.setAll({
      SettingKeys.supporterProduct: best.productId,
      SettingKeys.supportTipCount: (current.supportTipCount + 1).toString(),
      SettingKeys.supporterSince: (current.supporterSince ?? now)
          .toIso8601String(),
      SettingKeys.supportPromptState: SupportPromptState.done.name,
    });
  }

  AppSettings _fromMap(Map<String, String> m) {
    return AppSettings(
      startOfWeek:
          int.tryParse(m[SettingKeys.startOfWeek] ?? '') ??
          AppSettings.defaults.startOfWeek,
      startOfMonth:
          int.tryParse(m[SettingKeys.startOfMonth] ?? '') ??
          AppSettings.defaults.startOfMonth,
      rolloverHour:
          int.tryParse(m[SettingKeys.rolloverHour] ?? '') ??
          AppSettings.defaults.rolloverHour,
      themeMode: _parseTheme(m[SettingKeys.themeMode]),
      todayViewMode: m[SettingKeys.todayViewMode] ?? 'grouped',
      locale: _parseLocale(m[SettingKeys.locale]),
      dailyReminderEnabled: (m[SettingKeys.dailyReminderEnabled] ?? '1') != '0',
      dailyReminderTime:
          m[SettingKeys.dailyReminderTime] ??
          AppSettings.defaults.dailyReminderTime,
      supporterProductId: m[SettingKeys.supporterProduct],
      supportTipCount: int.tryParse(m[SettingKeys.supportTipCount] ?? '') ?? 0,
      supporterSince: _parseDate(m[SettingKeys.supporterSince]),
      supportPromptState: SupportPromptState.parse(
        m[SettingKeys.supportPromptState],
      ),
      supportSnoozedAtActiveDays:
          int.tryParse(m[SettingKeys.supportSnoozedAtActiveDays] ?? '') ?? 0,
      supportAskCount: int.tryParse(m[SettingKeys.supportAskCount] ?? '') ?? 0,
      supportIntroSeen: (m[SettingKeys.supportIntroSeen] ?? '0') == '1',
      supportPromptShownOn: _parseDay(m[SettingKeys.supportPromptShownOn]),
      supportCardShownOn: _parseDay(m[SettingKeys.supportCardShownOn]),
      supportCardHiddenOn: _parseDay(m[SettingKeys.supportCardHiddenOn]),
      supportCardNotNowOn: _parseDay(m[SettingKeys.supportCardNotNowOn]),
    );
  }

  String _formatDay(DateTime day) => DateTime.utc(
    day.year,
    day.month,
    day.day,
  ).toIso8601String().substring(0, 10);

  DateTime? _parseDay(String? v) {
    final d = DateTime.tryParse(v ?? '');
    return d == null ? null : DateTime.utc(d.year, d.month, d.day);
  }

  String? _parseLocale(String? v) {
    if (v == null || v.isEmpty) return null;
    return v;
  }

  DateTime? _parseDate(String? v) {
    if (v == null || v.isEmpty) return null;
    return DateTime.tryParse(v);
  }

  ThemeMode _parseTheme(String? v) {
    switch (v) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }
}
