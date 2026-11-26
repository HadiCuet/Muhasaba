import '../../data/db/database.dart';
import '../models/excuse.dart';

/// Seeded and library amals and challenges keep their English title in the DB,
/// so the suggestions below match on it. A renamed title falls back to its
/// category ([_categoryGroup]).
enum _Group { prayers, fasts, jumuah, jamaah }

const _prayerAmals = {
  'Fajr',
  'Dhuhr',
  'Asr',
  'Maghrib',
  'Isha',
  'Five daily prayers',
  "Jumu'ah",
  'Witr',
  'Qada prayers',
  'Fajr Sunnah',
  'Dhuhr Sunnah',
  'Asr Sunnah',
  'Maghrib Sunnah',
  'Isha Sunnah',
  'Sunnah Rawatib',
  'Tahajjud',
  'Duha',
  'Duha Prayer',
  'Ishraq',
  "Two rak'ahs after wudu",
  'Tahiyyat al-Masjid',
  "Early to Jumu'ah",
};

const _prayerChallenges = {
  '40 days, all prayers in jamaah',
  '30 days Fajr in jamaah',
  '30 days, all five on time',
  '40 nights Tahajjud',
  "30 days of the 12 Sunnah rak'ahs",
  'Taraweeh every night of Ramadan',
  'Qiyam in the last ten nights',
};

const _fastAmals = {'Monday & Thursday fast', '3 fasts a month'};

const _fastChallenges = {
  'Fast all of Ramadan',
  'Six days of Shawwal',
  'First nine days of Dhul Hijjah',
  kMakeUpFastsTitle,
};

const _jumuahAmals = {"Jumu'ah", "Early to Jumu'ah"};

const _jamaahChallenges = {
  '40 days, all prayers in jamaah',
  '30 days Fajr in jamaah',
};

/// The five daily prayers: they pause only for reasons that
/// [BuiltinReason.canPausePrayers].
const kFivePrayerTitles = {
  'Fajr',
  'Dhuhr',
  'Asr',
  'Maghrib',
  'Isha',
  'Five daily prayers',
};

const kRamadanFastsTitle = 'Fast all of Ramadan';
const kMakeUpFastsTitle = 'Make up missed fasts';

Set<_Group> _groupsFor(BuiltinReason? reason) => switch (reason) {
  BuiltinReason.period ||
  BuiltinReason.postpartum => {_Group.prayers, _Group.fasts},
  BuiltinReason.illness => {_Group.fasts, _Group.jumuah, _Group.jamaah},
  BuiltinReason.travel => {_Group.fasts, _Group.jumuah},
  BuiltinReason.pregnancy => {_Group.fasts},
  null => const {},
};

_Group? _categoryGroup(String? category) => switch (category) {
  'Salah' => _Group.prayers,
  'Fasting' => _Group.fasts,
  _ => null,
};

bool isPrayerLocked(String amalTitle, ExcuseReasonRow reason) =>
    !reason.canPausePrayers && kFivePrayerTitles.contains(amalTitle);

bool isSuggestedAmal(BuiltinReason? reason, AmalRow amal) =>
    isSuggestedAmalTitle(reason, amal.title, amal.category);

bool isSuggestedChallenge(BuiltinReason? reason, ChallengeRow challenge) =>
    isSuggestedChallengeTitle(reason, challenge.title, challenge.category);

bool isSuggestedAmalTitle(
  BuiltinReason? reason,
  String title,
  String? category,
) {
  final groups = _groupsFor(reason);
  if (groups.isEmpty) return false;
  final known =
      _prayerAmals.contains(title) ||
      _fastAmals.contains(title) ||
      _jumuahAmals.contains(title);
  if (!known) {
    final g = _categoryGroup(category);
    return g != null && groups.contains(g);
  }
  return (groups.contains(_Group.prayers) && _prayerAmals.contains(title)) ||
      (groups.contains(_Group.fasts) && _fastAmals.contains(title)) ||
      (groups.contains(_Group.jumuah) && _jumuahAmals.contains(title));
}

bool isSuggestedChallengeTitle(
  BuiltinReason? reason,
  String title,
  String? category,
) {
  final groups = _groupsFor(reason);
  if (groups.isEmpty) return false;
  final known =
      _prayerChallenges.contains(title) ||
      _fastChallenges.contains(title) ||
      _jamaahChallenges.contains(title);
  if (!known) {
    final g = _categoryGroup(category);
    return g != null && groups.contains(g);
  }
  return (groups.contains(_Group.prayers) &&
          _prayerChallenges.contains(title)) ||
      (groups.contains(_Group.fasts) && _fastChallenges.contains(title)) ||
      (groups.contains(_Group.jamaah) && _jamaahChallenges.contains(title));
}

/// Challenges whose window is tied to the calendar. Their deadline can't move,
/// so excused days lower the target instead. The flag marks windows that follow
/// the moon, which keep one day back for a 29-day month.
const _dateBound = <String, bool>{
  kRamadanFastsTitle: true,
  'Taraweeh every night of Ramadan': true,
  'Qiyam in the last ten nights': true,
  'Six days of Shawwal': true,
  'First nine days of Dhul Hijjah': false,
  'Sadaqah on the last ten nights': true,
};

bool isDateBound(ChallengeRow c) => _dateBound.containsKey(c.title);

/// Window days a date-bound challenge can lose before its target has to drop.
int spareDays(ChallengeRow c) {
  final end = c.endExclusive;
  if (end == null) return 0;
  final window = end.difference(c.startDate).inDays;
  final spare = window - c.target - (_dateBound[c.title] == true ? 1 : 0);
  return spare < 0 ? 0 : spare;
}
