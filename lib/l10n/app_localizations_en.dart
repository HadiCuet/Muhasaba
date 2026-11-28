// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get repeatsOnDaysHint => 'Repeats on the selected days';

  @override
  String get newDayStarted => 'A new day has begun';

  @override
  String get appTitle => 'Muhasaba';

  @override
  String get tabToday => 'Today';

  @override
  String get tabStats => 'Stats';

  @override
  String get tabHistory => 'History';

  @override
  String get tabSettings => 'Settings';

  @override
  String get tabChallenge => 'Challenge';

  @override
  String get tabInsights => 'Insights';

  @override
  String get insightsTitle => 'Insights';

  @override
  String get insightsOverview => 'Overview';

  @override
  String get insightsDaily => 'Daily';

  @override
  String get insightsArchive => 'Archive';

  @override
  String get archivedEmpty =>
      'Nothing here yet. Amal you remove from tracking appear here, so you can bring them back.';

  @override
  String archivedStoppedOn(String date) {
    return 'Stopped on $date';
  }

  @override
  String get archivedRestore => 'Restore';

  @override
  String archivedRestored(String title) {
    return '\"$title\" is back on your list.';
  }

  @override
  String get newChallenge => 'New challenge';

  @override
  String get newAmal => 'New amal';

  @override
  String get editAmal => 'Edit amal';

  @override
  String get newAmalTitle => 'New amal';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get close => 'Close';

  @override
  String get ok => 'OK';

  @override
  String get clear => 'Clear';

  @override
  String get titleLabel => 'Title';

  @override
  String get titleRequired => 'Title is required';

  @override
  String get titleTooLong => 'Title is too long';

  @override
  String get frequencyLabel => 'Frequency';

  @override
  String get frequencyDaily => 'Daily';

  @override
  String get frequencyWeekly => 'Weekly';

  @override
  String get frequencyMonthly => 'Monthly';

  @override
  String get categoryLabel => 'Category';

  @override
  String get categoryOther => 'Other';

  @override
  String get categorySalah => 'Salah';

  @override
  String get categoryDhikr => 'Dhikr';

  @override
  String get categoryQuran => 'Quran';

  @override
  String get categoryCharity => 'Charity';

  @override
  String get categorySunnah => 'Sunnah';

  @override
  String get timesPerPeriod => 'Times per period';

  @override
  String get custom => 'Custom';

  @override
  String get customTargetHint => 'e.g. 50';

  @override
  String get targetAny => 'Any';

  @override
  String get targetAnyHelp => 'No goal — any amount marks it done';

  @override
  String get dayOfWeek => 'Day of week';

  @override
  String get anyDay => 'Any';

  @override
  String get anyDayHint => 'Any day (stays visible today, hides next day)';

  @override
  String onlyDayHint(String day) {
    return 'Only $day';
  }

  @override
  String get dateOfMonth => 'Date of month';

  @override
  String get repeatMode => 'Repeat';

  @override
  String get onSetDays => 'On set days';

  @override
  String get onSetDates => 'On set dates';

  @override
  String get anyDayMode => 'Any day';

  @override
  String get datesOfMonth => 'Dates';

  @override
  String get daysPerWeekQuestion => 'On how many days a week?';

  @override
  String get daysPerMonthQuestion => 'On how many days a month?';

  @override
  String get pickAtLeastOneDay => 'Pick at least one day';

  @override
  String get pickAtLeastOneDate => 'Pick at least one date';

  @override
  String get previewDaily => 'Repeats every day';

  @override
  String previewWeeklyDays(String days) {
    return 'Repeats every $days';
  }

  @override
  String previewWeeklyAny(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return 'Repeats any $_temp0 a week';
  }

  @override
  String previewMonthlyDates(int count, String dates) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Repeats on days $dates of each month',
      one: 'Repeats on day $dates of each month',
    );
    return '$_temp0';
  }

  @override
  String previewMonthlyAny(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return 'Repeats any $_temp0 a month';
  }

  @override
  String get anyDate => 'Any';

  @override
  String get anyDateHint => 'Any date (stays visible today, hides next day)';

  @override
  String onlyDateHint(String date) {
    return 'Only on the $date';
  }

  @override
  String get startPreChecked => 'Start pre-checked';

  @override
  String get startPreCheckedSubtitle =>
      'When a new period starts, this amal is marked complete by default until you uncheck it.';

  @override
  String get reminder => 'Reminder';

  @override
  String get reminderNone => 'None';

  @override
  String reminderTime(String time) {
    return 'Reminder: $time';
  }

  @override
  String get reminderPermissionWarning =>
      'Reminder saved, but notifications are not permitted. Enable them in system settings to get alerts.';

  @override
  String get settingsReminders => 'Reminders';

  @override
  String get dailyReminder => 'Daily reminder';

  @override
  String get dailyReminderSubtitle => 'A gentle nudge to track your deeds';

  @override
  String get dailyReminderTimeLabel => 'Reminder time';

  @override
  String get dailyReminderBody => 'Take a moment to track today\'s deeds.';

  @override
  String get groupByCategory => 'Group by category';

  @override
  String get flatList => 'Flat list';

  @override
  String errorGeneric(String error) {
    return 'Error: $error';
  }

  @override
  String get todayEmptyHint => 'Tap + to add your first amal.';

  @override
  String get noteLabel => 'Note';

  @override
  String get noteHint => 'e.g. Prayed at the masjid';

  @override
  String get completed => 'completed';

  @override
  String get notCompleted => 'not completed';

  @override
  String progressOf(String progress, String target) {
    return '$progress of $target completed';
  }

  @override
  String progressOpen(String count) {
    return '$count completed';
  }

  @override
  String get removeFromToday => 'Remove from today';

  @override
  String get removeFromTodaySubtitle =>
      'Hide just for this day. It returns tomorrow.';

  @override
  String get removeFromTracking => 'Remove from tracking';

  @override
  String get removeFromTrackingSubtitle =>
      'Permanently remove from your list. History is kept.';

  @override
  String get chooseIcon => 'Choose icon';

  @override
  String get iconNone => 'None';

  @override
  String get recentlyUsed => 'Recently Used';

  @override
  String get emojiSectionGeneral => 'General';

  @override
  String get categoryNameHint => 'Name';

  @override
  String get categoryNew => '+ New';

  @override
  String get categoryNewSheetTitle => 'New category';

  @override
  String get categoryEditSheetTitle => 'Edit category';

  @override
  String get addAmal => 'Add Amal';

  @override
  String get customAmal => 'Custom Amal';

  @override
  String get amalTasbih => 'Tasbih 33x';

  @override
  String get amalIstighfar => 'Istighfar';

  @override
  String get amalSurahKahf => 'Surah Kahf';

  @override
  String get amalSadaqah => 'Sadaqah';

  @override
  String get amalTahajjud => 'Tahajjud';

  @override
  String get amalDuha => 'Duha';

  @override
  String get amalFajr => 'Fajr';

  @override
  String get amalDhuhr => 'Dhuhr';

  @override
  String get amalAsr => 'Asr';

  @override
  String get amalMaghrib => 'Maghrib';

  @override
  String get amalIsha => 'Isha';

  @override
  String get amalMorningAdhkar => 'Morning Adhkar';

  @override
  String get amalEveningAdhkar => 'Evening Adhkar';

  @override
  String get amalTilawah => 'Tilawah';

  @override
  String get settingsTitle => 'Settings';

  @override
  String settingsLoadError(String error) {
    return 'Failed to load settings:\n$error';
  }

  @override
  String get sectionDayBoundary => 'Day boundary';

  @override
  String get rolloverHour => 'Rollover hour';

  @override
  String get rolloverAtMidnight => 'Today ends at midnight.';

  @override
  String rolloverSubtitle(String time) {
    return 'Yesterday\'s amal stay editable until $time.';
  }

  @override
  String get pickRolloverHour => 'Pick the hour the day rolls over';

  @override
  String get sectionWeekMonth => 'Week & month';

  @override
  String get startOfWeek => 'Start of week';

  @override
  String get startOfMonth => 'Start of month';

  @override
  String get startOfMonthClamped =>
      'Days past the 28th are clamped to the last day of shorter months.';

  @override
  String get sectionAppearance => 'Appearance';

  @override
  String get theme => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get sectionLanguage => 'Language';

  @override
  String get language => 'Language';

  @override
  String get systemDefault => 'System default';

  @override
  String get aboutTitle => 'Muhasaba';

  @override
  String get aboutSubtitle =>
      'A personal deen accountability journal. All data stays on this device.';

  @override
  String get statsTitle => 'Stats';

  @override
  String statsLoadError(String error) {
    return 'Failed to load stats:\n$error';
  }

  @override
  String get perAmal => 'Per amal';

  @override
  String get thisWeek => 'This week';

  @override
  String get thisMonth => 'This month';

  @override
  String get totalCompletions => 'total completions';

  @override
  String get streakCurrent => 'Current';

  @override
  String get streakLongest => 'Longest';

  @override
  String get ratioWeek => 'Week';

  @override
  String get ratioMonth => 'Month';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'days',
      one: 'day',
    );
    return '$_temp0';
  }

  @override
  String streakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'weeks',
      one: 'week',
    );
    return '$_temp0';
  }

  @override
  String streakMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'months',
      one: 'month',
    );
    return '$_temp0';
  }

  @override
  String get frequencyBadgeDaily => 'daily';

  @override
  String get frequencyBadgeWeekly => 'weekly';

  @override
  String get frequencyBadgeMonthly => 'monthly';

  @override
  String get statsEmpty => 'No amal yet. Add one on Today to start tracking.';

  @override
  String get statsToday => 'Today';

  @override
  String get statsThisWeek => 'This Week';

  @override
  String get statsThisMonth => 'This Month';

  @override
  String get statsAllTime => 'All Time';

  @override
  String get statsCustomRange => 'Custom Range';

  @override
  String get statsAllCategories => 'All';

  @override
  String get statsAllAmals => 'All';

  @override
  String get statsCompleted => 'Completed';

  @override
  String get statsExpected => 'Expected';

  @override
  String get statsVsPrevious => 'vs Previous';

  @override
  String get statsByCategory => 'By Category';

  @override
  String get statsPerAmal => 'Per Amal';

  @override
  String get statsTotalCaption => 'total';

  @override
  String statsDaysFraction(String done, String expectedText, num expected) {
    String _temp0 = intl.Intl.pluralLogic(
      expected,
      locale: localeName,
      other: 'days',
      one: 'day',
    );
    return '$done/$expectedText $_temp0';
  }

  @override
  String get statsCurrentStreak => 'Current Streak';

  @override
  String get statsBestStreak => 'Best Streak';

  @override
  String get statsTotalDays => 'Total Days';

  @override
  String get statsConsistency => 'Consistency';

  @override
  String get statsLast5Weeks => 'Last 5 weeks';

  @override
  String get statsDailyBreakdown => 'Daily Breakdown';

  @override
  String get statsCompletionRate => 'Completion rate';

  @override
  String get statsAmountPerDay => 'Amount per day';

  @override
  String statsCountTotal(String count) {
    return 'Total $count';
  }

  @override
  String statsCountAvg(String amount) {
    return 'Avg $amount/day';
  }

  @override
  String statsCountBest(String count, String day) {
    return 'Best $count · $day';
  }

  @override
  String get statsFilterTime => 'Time';

  @override
  String get statsFilterCategory => 'Category';

  @override
  String get statsFilterAmal => 'Amal';

  @override
  String get statsStreaks => 'Streaks';

  @override
  String get statsSelectDateRange => 'Select date range';

  @override
  String get historyTitle => 'History';

  @override
  String get jumpToDate => 'Jump to date';

  @override
  String historyEmptyDay(String date) {
    return 'No amal tracked on $date';
  }

  @override
  String get streakUnitD => 'd';

  @override
  String get streakUnitW => 'w';

  @override
  String get streakUnitM => 'm';

  @override
  String get mondayShort => 'Mon';

  @override
  String get tuesdayShort => 'Tue';

  @override
  String get wednesdayShort => 'Wed';

  @override
  String get thursdayShort => 'Thu';

  @override
  String get fridayShort => 'Fri';

  @override
  String get saturdayShort => 'Sat';

  @override
  String get sundayShort => 'Sun';

  @override
  String get mondayFull => 'Monday';

  @override
  String get tuesdayFull => 'Tuesday';

  @override
  String get wednesdayFull => 'Wednesday';

  @override
  String get thursdayFull => 'Thursday';

  @override
  String get fridayFull => 'Friday';

  @override
  String get saturdayFull => 'Saturday';

  @override
  String get sundayFull => 'Sunday';

  @override
  String get hadith0 =>
      '\"The most beloved deeds to Allah are those done consistently, even if small.\"\n— Bukhari & Muslim';

  @override
  String get hadith2 =>
      '\"When the son of Adam dies, his deeds come to an end except three: ongoing charity, beneficial knowledge, or a righteous child who prays for him.\"\n— Muslim';

  @override
  String get hadith3 =>
      '\"Whoever prays the two cool prayers (Fajr and Asr) will enter Paradise.\"\n— Bukhari';

  @override
  String get hadith4 =>
      '\"Allah does not look at your appearance or your wealth, but He looks at your hearts and your deeds.\"\n— Muslim';

  @override
  String get hadith6 =>
      '\"Make things easy and do not make them difficult; give glad tidings and do not scare people away.\"\n— Bukhari';

  @override
  String get hadith7 =>
      '\"He who treads a path in search of knowledge, Allah will make easy for him the path to Paradise.\"\n— Muslim';

  @override
  String get hadith8 => '\"Charity does not decrease wealth.\"\n— Muslim';

  @override
  String get hadith9 =>
      '\"The strong believer is better and more beloved to Allah than the weak believer, while there is good in both.\"\n— Muslim';

  @override
  String get hadith10 =>
      '\"Whoever says \'SubhanAllah wa bihamdihi\' a hundred times a day will have his sins forgiven even if they were like the foam of the sea.\"\n— Bukhari & Muslim';

  @override
  String get hadith12 =>
      '\"Whoever recites Ayat al-Kursi after every obligatory prayer, nothing prevents him from entering Paradise except death.\"\n— Nasa\'i';

  @override
  String get hadith13 => '\"A good word is charity.\"\n— Bukhari & Muslim';

  @override
  String get hadith14 =>
      '\"Whoever believes in Allah and the Last Day, let him speak good or remain silent.\"\n— Bukhari & Muslim';

  @override
  String get hadith15 =>
      '\"The one who looks after a widow or a poor person is like a warrior in the cause of Allah.\"\n— Bukhari & Muslim';

  @override
  String get hadith16 =>
      '\"Smiling at your brother is an act of charity.\"\n— Tirmidhi';

  @override
  String get hadith17 =>
      '\"The best among you are those who learn the Quran and teach it.\"\n— Bukhari';

  @override
  String get hadith18 =>
      '\"No one has eaten better food than what he earns from the work of his own hands.\"\n— Bukhari';

  @override
  String get hadith19 =>
      '\"Allah is gentle and loves gentleness in all things.\"\n— Bukhari & Muslim';

  @override
  String historyDayCompleted(String completed, String total) {
    return '$completed of $total completed';
  }

  @override
  String get settingsSchedule => 'Schedule';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsAboutTagline => 'Your daily deen companion';

  @override
  String get settingsRolloverSub => 'When the day resets';

  @override
  String get settingsAbout => 'About';

  @override
  String get settingsVersion => 'Version';

  @override
  String get settingsDeveloper => 'Developer';

  @override
  String get settingsSupport => 'Support';

  @override
  String get settingsRate => 'Rate the app';

  @override
  String get settingsContact => 'Contact us';

  @override
  String get settingsReportBug => 'Report a bug';

  @override
  String get settingsRequestFeature => 'Request a feature';

  @override
  String settingsSupportFallback(String email) {
    return 'Could not open mail. Please email $email.';
  }

  @override
  String mailFallbackBody(String email) {
    return 'You can email us at $email.';
  }

  @override
  String get mailFallbackCopy => 'Copy address';

  @override
  String get mailFallbackCopied => 'Copied';

  @override
  String get mailFallbackOpenApp => 'Open mail app';

  @override
  String get settingsPrivacyPolicy => 'Privacy Policy';

  @override
  String get settingsPrivacyOpenFailed => 'Could not open the privacy policy.';

  @override
  String get hadith20 =>
      '\"Whoever fasts Ramadan out of faith and seeking reward, his past sins will be forgiven.\"\n— Bukhari & Muslim';

  @override
  String get hadith22 =>
      '\"The supplication between the adhan and iqamah is not rejected.\"\n— Abu Dawud';

  @override
  String get hadith23 =>
      '\"Whoever builds a mosque for Allah, Allah will build for him a house in Paradise.\"\n— Bukhari & Muslim';

  @override
  String get hadith24 =>
      '\"The best rows for men are the first rows, and the best rows for women are the last rows.\"\n— Muslim';

  @override
  String get hadith25 =>
      '\"Fasting is a shield from the Hellfire.\"\n— Nasa\'i';

  @override
  String get hadith26 =>
      '\"Whoever prays twelve rak\'ahs of Sunnah, a house will be built for him in Paradise.\"\n— Muslim';

  @override
  String get hadith27 =>
      '\"The one who is proficient in the Quran will be with the noble angels.\"\n— Bukhari & Muslim';

  @override
  String get hadith29 =>
      '\"The best of charity is giving water to drink.\"\n— Ahmad';

  @override
  String get hadith30 =>
      '\"Whoever removes a hardship from a believer, Allah will remove a hardship from him on the Day of Judgment.\"\n— Muslim';

  @override
  String get hadith32 => '\"Modesty is part of faith.\"\n— Bukhari & Muslim';

  @override
  String get hadith34 =>
      '\"Whoever is patient, Allah will give him patience.\"\n— Bukhari & Muslim';

  @override
  String get hadith36 =>
      '\"None of you truly believes until he loves for his brother what he loves for himself.\"\n— Bukhari & Muslim';

  @override
  String get hadith37 =>
      '\"Feed the hungry, visit the sick, and free the captives.\"\n— Bukhari';

  @override
  String get hadith38 =>
      '\"The strong person is not the one who wrestles, but the one who controls himself in anger.\"\n— Bukhari & Muslim';

  @override
  String get hadith40 =>
      '\"Say \'SubhanAllah\', \'Alhamdulillah\', and \'Allahu Akbar\' thirty-three times each after every prayer.\"\n— Muslim';

  @override
  String get hadith41 => '\"The best dhikr is La ilaha illallah.\"\n— Tirmidhi';

  @override
  String get hadith42 =>
      '\"There are two blessings which many people waste: health and free time.\"\n— Bukhari';

  @override
  String get hadith43 =>
      '\"Make use of five before five: youth before old age, health before sickness, wealth before poverty, free time before busyness, and life before death.\"\n— Hakim';

  @override
  String get hadith44 =>
      '\"Whoever recites Surah Al-Ikhlas ten times, Allah will build for him a house in Paradise.\"\n— Ahmad';

  @override
  String get hadith45 =>
      '\"The best prayer after the obligatory prayers is the night prayer.\"\n— Muslim';

  @override
  String get hadith46 =>
      '\"Charity extinguishes sins as water extinguishes fire.\"\n— Tirmidhi';

  @override
  String get hadith47 =>
      '\"The one who maintains family ties is not the one who reciprocates. It is the one who maintains them even when cut off.\"\n— Bukhari';

  @override
  String get hadith49 =>
      '\"Whoever eats food and says: \'Praise be to Allah who has fed me this and provided it without any power or strength on my part,\' his past sins will be forgiven.\"\n— Tirmidhi';

  @override
  String get hadith53 =>
      '\"Do not belittle any good deed, even meeting your brother with a cheerful face.\"\n— Muslim';

  @override
  String get hadith54 =>
      '\"The best of you are those who are best to their families.\"\n— Tirmidhi';

  @override
  String get hadith55 =>
      '\"Whoever recites the last two verses of Surah Al-Baqarah at night, they will suffice him.\"\n— Bukhari & Muslim';

  @override
  String get hadith56 =>
      '\"The world is a provision, and the best provision is a righteous wife.\"\n— Muslim';

  @override
  String get hadith57 =>
      '\"Three supplications are never rejected: the supplication of a fasting person, a just ruler, and the oppressed.\"\n— Tirmidhi';

  @override
  String get hadith58 =>
      '\"Whoever sends blessings upon me once, Allah will send blessings upon him tenfold.\"\n— Muslim';

  @override
  String get hadith65 =>
      '\"The believer is the mirror of the believer.\"\n— Abu Dawud';

  @override
  String get hadith66 =>
      '\"Truthfulness leads to righteousness, and righteousness leads to Paradise.\"\n— Bukhari & Muslim';

  @override
  String get hadith67 =>
      '\"Return the trust to the one who entrusted you, and do not betray the one who betrayed you.\"\n— Abu Dawud & Tirmidhi';

  @override
  String get hadith68 =>
      '\"No fatigue, disease, sorrow, sadness, hurt, or distress befalls a Muslim, even a prick of a thorn, except that Allah removes some of his sins thereby.\"\n— Bukhari & Muslim';

  @override
  String get hadith69 =>
      '\"The supplication of a Muslim for his brother in his absence is always answered.\"\n— Muslim';

  @override
  String get hadith70 =>
      '\"Whoever asks Allah for Paradise three times, Paradise says: O Allah, admit him to Paradise.\"\n— Tirmidhi';

  @override
  String get hadith71 =>
      '\"The most virtuous fast after Ramadan is fasting in the month of Allah, Muharram.\"\n— Muslim';

  @override
  String get hadith72 =>
      '\"Whoever performs Hajj and does not commit any obscenity or sin returns like the day his mother bore him.\"\n— Bukhari & Muslim';

  @override
  String get hadith73 =>
      '\"Umrah to Umrah is an expiation for what is between them.\"\n— Bukhari & Muslim';

  @override
  String get hadith74 =>
      '\"Hasten to do good deeds before trials come like portions of a dark night.\"\n— Muslim';

  @override
  String get hadith75 =>
      '\"The two rak\'ahs of Fajr are better than the world and everything in it.\"\n— Muslim';

  @override
  String get hadith77 =>
      '\"If you relied on Allah as He should be relied upon, He would provide for you as He provides for the birds.\"\n— Tirmidhi';

  @override
  String get hadith78 =>
      '\"Whoever visits a sick person is in the harvest of Paradise until he returns.\"\n— Muslim';

  @override
  String get hadith79 =>
      '\"Spread peace, feed the hungry, and pray at night when others sleep — you will enter Paradise in peace.\"\n— Tirmidhi';

  @override
  String get hadith80 =>
      '\"Whoever is not grateful to people is not grateful to Allah.\"\n— Tirmidhi';

  @override
  String get hadith81 =>
      '\"Envy is not permissible except in two cases: a man to whom Allah has given wealth and he spends it in the right way, and a man to whom Allah has given wisdom and he judges and teaches with it.\"\n— Bukhari & Muslim';

  @override
  String get hadith82 =>
      '\"A person is upon the religion of his close friend, so let each of you look at whom he befriends.\"\n— Abu Dawud & Tirmidhi';

  @override
  String get hadith85 =>
      '\"Whoever leaves something for the sake of Allah, Allah will replace it with something better.\"\n— Ahmad';

  @override
  String get hadith86 =>
      '\"Whoever conceals the faults of a Muslim, Allah will conceal his faults on the Day of Judgment.\"\n— Bukhari & Muslim';

  @override
  String get hadith87 =>
      '\"Be in this world as if you were a stranger or a traveler.\"\n— Bukhari';

  @override
  String get hadith88 =>
      '\"Whoever makes it easy for someone in difficulty, Allah will make it easy for him in this world and the hereafter.\"\n— Muslim';

  @override
  String get hadith89 =>
      '\"The reward of deeds depends upon the intentions.\"\n— Bukhari & Muslim';

  @override
  String get hadith90 =>
      '\"Avoid suspicion, for suspicion is the most false of speech.\"\n— Bukhari & Muslim';

  @override
  String get hadith93 =>
      '\"Eat together and mention the name of Allah, and it will be blessed for you.\"\n— Abu Dawud';

  @override
  String get hadith94 =>
      '\"No people sit remembering Allah except that the angels surround them, mercy covers them, and tranquility descends upon them.\"\n— Muslim';

  @override
  String get hadith95 =>
      '\"Allah does not increase a servant, through forgiving others, except in honor.\"\n— Muslim';

  @override
  String get hadith96 =>
      '\"Tie your camel and then put your trust in Allah.\"\n— Tirmidhi';

  @override
  String get hadith97 =>
      '\"Wondrous is the affair of the believer — everything is good for him.\"\n— Muslim';

  @override
  String get hadith98 =>
      '\"A Muslim is a brother to a Muslim: he does not wrong him, nor abandon him, nor despise him.\"\n— Muslim';

  @override
  String get delete => 'Delete';

  @override
  String get remove => 'Remove';

  @override
  String get deleteAmalConfirmTitle => 'Remove from tracking?';

  @override
  String deleteAmalConfirmBody(String title) {
    return '\"$title\" will be hidden from your list. Your history is kept.';
  }

  @override
  String get genericError => 'Something went wrong. Please try again.';

  @override
  String get notificationChannelName => 'Amal reminders';

  @override
  String get notificationChannelDescription =>
      'Daily reminders for your tracked amal.';

  @override
  String get invalidAmalId => 'Invalid amal id';

  @override
  String get tutorialSettingsRow => 'How to use Muhasaba';

  @override
  String get tutorialSkip => 'Skip';

  @override
  String get tutorialNext => 'Next';

  @override
  String get tutorialDone => 'Done';

  @override
  String get tutorialTapTitle => 'Tap to complete';

  @override
  String get tutorialTapBody =>
      'One tap marks an amal done for today. Tap again to undo.';

  @override
  String get tutorialEditTitle => 'Double-tap to edit';

  @override
  String get tutorialEditBody =>
      'Opens the edit form — rename it, or change how often it repeats.';

  @override
  String get tutorialReorderTitle => 'Press and hold to reorder';

  @override
  String get tutorialReorderBody =>
      'Hold a row, then drag it. Your order is saved.';

  @override
  String get tutorialRemoveTitle => 'Swipe to remove';

  @override
  String get tutorialRemoveBody =>
      'Swipe the row aside to hide it for today, or stop tracking it.';

  @override
  String get tutorialCountTitle => 'Counting repetitions';

  @override
  String get tutorialCountBody =>
      'For amal with a target above one, use − and + for each repetition.';

  @override
  String get tutorialViewTitle => 'Group or flatten';

  @override
  String get tutorialViewBody =>
      'Switch between grouping by category and one flat list.';

  @override
  String get tutorialLibraryTitle => 'Add ready-made amals';

  @override
  String get tutorialLibraryBody =>
      'Browse the Amal Library by category, then tap + to add one to Today.';

  @override
  String get tutorialChallengeLogTitle => 'Tap to log today';

  @override
  String get tutorialChallengeLogBody =>
      'One tap records today. For a counted challenge, each tap adds one step.';

  @override
  String get tutorialChallengeOpenTitle => 'Double-tap to open';

  @override
  String get tutorialChallengeOpenBody =>
      'Opens the challenge — see every day, fix one you missed, or delete it.';

  @override
  String get tutorialChallengeDeleteBody =>
      'Swipe the card aside to delete the challenge.';

  @override
  String get tutorialChallengeAmountTitle => 'Logging an exact amount';

  @override
  String get tutorialChallengeAmountBody =>
      'Use − and + to step, or tap the number to type an exact amount.';

  @override
  String get challengeOpenDetailsAction => 'Open challenge details';

  @override
  String get challengesActive => 'Active';

  @override
  String get challengesPast => 'Past';

  @override
  String challengeJustFinished(int count, String title) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Finished $count challenges — $title most recently',
      one: 'Finished $title',
    );
    return '$_temp0';
  }

  @override
  String get challengeSectionEnded => 'Ended';

  @override
  String get challengesPastEmpty => 'Nothing finished yet.';

  @override
  String get challengesEmptyTitle => 'No challenges yet';

  @override
  String get challengesEmptyBody =>
      'Set yourself a goal — like 20 rakah in 7 days — and track it here.';

  @override
  String get editChallenge => 'Edit challenge';

  @override
  String get deleteChallenge => 'Delete challenge';

  @override
  String get deleteChallengeConfirm =>
      'Delete this challenge and all its logged progress?';

  @override
  String get challengeShapeQuestion => 'What kind of challenge is this?';

  @override
  String get challengeShapeTotal => 'A total to reach';

  @override
  String get challengeShapeTotalBody =>
      '1000 salawat, 30 juz. You log amounts and it counts up.';

  @override
  String get challengeShapeStreak => 'A day-by-day streak';

  @override
  String get challengeShapeStreakBody =>
      'Tahajjud, Fajr in jamaah. One tick a day, the amount doesn\'t matter.';

  @override
  String get challengeTargetLabel => 'Target';

  @override
  String get challengeTargetRequired => 'Enter a target above zero';

  @override
  String get challengeUnitLabel => 'Unit (optional)';

  @override
  String get challengeUnitHint => 'rakah, pages, times';

  @override
  String get challengeOneTapAdds => 'One tap adds';

  @override
  String get challengeHowManyDays => 'How many days?';

  @override
  String get challengeReachHowMuch => 'Reach how much?';

  @override
  String get challengeSpreadOver => 'Spread over';

  @override
  String get challengeSpreadEveryDay => 'Every day';

  @override
  String get challengeSpreadLonger => 'A longer window';

  @override
  String get challengeByWhen => 'By when?';

  @override
  String get challengeWindowDuration => 'Finish within';

  @override
  String get challengeByDate => 'By a date';

  @override
  String challengePlanRange(String start, String end) {
    return '$start to $end';
  }

  @override
  String challengePlanExact(String start, String end) {
    return '$start to $end · one a day, every day';
  }

  @override
  String challengePlanSlack(
    String start,
    String end,
    String target,
    String window,
    String slack,
    num targetCount,
    num windowCount,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      windowCount,
      locale: localeName,
      other: 'days',
      one: 'day',
    );
    return '$start to $end · $target of $window $_temp0 — $slack you can miss';
  }

  @override
  String challengePlanRate(String start, String end, String rate) {
    return '$start to $end · about $rate a day';
  }

  @override
  String challengePlanOpen(String start) {
    return 'Starts $start · no deadline';
  }

  @override
  String challengeTooTight(
    String target,
    String window,
    num targetCount,
    num windowCount,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      targetCount,
      locale: localeName,
      other: 'days',
      one: 'day',
    );
    String _temp1 = intl.Intl.pluralLogic(
      windowCount,
      locale: localeName,
      other: 'days',
      one: 'day',
    );
    return '$target $_temp0 can\'t fit in $window $_temp1 — a streak counts one a day.';
  }

  @override
  String challengeDurationLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '$count day',
    );
    return '$_temp0';
  }

  @override
  String get challengeStartDate => 'Starts';

  @override
  String get challengeEndDate => 'Ends';

  @override
  String challengeProgressCount(String done, String target, String unit) {
    return '$done of $target $unit';
  }

  @override
  String challengeProgressPlain(String done, String target) {
    return '$done of $target';
  }

  @override
  String challengeProgressDays(String done, String target) {
    return '$done of $target days';
  }

  @override
  String challengeDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days left',
      one: '1 day left',
    );
    return '$_temp0';
  }

  @override
  String get challengeNoDeadline => 'No deadline';

  @override
  String challengeOnTrack(String rate) {
    return 'On track · $rate/day';
  }

  @override
  String challengeBehind(String rate) {
    return 'Behind · $rate/day to finish';
  }

  @override
  String challengeLastDay(String remaining) {
    return 'Last day · $remaining left';
  }

  @override
  String get challengeReached => 'Target reached';

  @override
  String get challengeCompleted => 'Completed';

  @override
  String challengeEnded(String done, String target) {
    return 'Ended · $done of $target';
  }

  @override
  String get challengeExpiredTitle => 'Challenge ended';

  @override
  String challengeExpiredBody(String title, String done, String target) {
    return '$title ended at $done of $target.';
  }

  @override
  String get challengeExtend => 'Extend';

  @override
  String get challengeRestart => 'Start again';

  @override
  String get challengeArchive => 'Archive';

  @override
  String get challengeDailyBreakdown => 'Daily log';

  @override
  String challengeNudgeBody(String title, String rate) {
    return '$title: $rate a day to finish on time.';
  }

  @override
  String challengeLastDayBody(String title, String remaining) {
    return '$title: last day — $remaining to go.';
  }

  @override
  String get challengeGroupGoal => 'The goal';

  @override
  String get challengeGroupShape => 'Shape';

  @override
  String get challengeGroupPlan => 'The plan';

  @override
  String get challengeGroupReminders => 'Reminders';

  @override
  String get challengePreview => 'Preview';

  @override
  String get challengeTmplTahajjud => '40 nights Tahajjud';

  @override
  String get challengeTmplSalawat => '1000 Salawat';

  @override
  String get challengeTmplKhatm => 'Khatm in 30 days';

  @override
  String get challengeTmplFajrJamaah => '30 days Fajr in jamaah';

  @override
  String get challengeTmplSadaqah => 'Sadaqah 30 days';

  @override
  String get challengeTmplJamaah40 => '40 days, all prayers in jamaah';

  @override
  String get challengeTmplOnTime => '30 days, all five on time';

  @override
  String get challengeTmplRawatib => '30 days of the 12 Sunnah rak\'ahs';

  @override
  String get challengeTmplTaraweeh => 'Taraweeh every night of Ramadan';

  @override
  String get challengeTmplLastTenQiyam => 'Qiyam in the last ten nights';

  @override
  String get challengeTmplIstighfar => '30 days of istighfar';

  @override
  String get challengeTmplAdhkar => '40 days of morning & evening adhkar';

  @override
  String get challengeTmplLearnDuas => 'Learn 30 duas';

  @override
  String get challengeTmplKhatmYear => 'Khatm in a year';

  @override
  String get challengeTmplMulk => 'Memorise Surah al-Mulk';

  @override
  String get challengeTmplJuzAmma => 'Memorise Juz \'Amma';

  @override
  String get challengeTmplQuran40 => '40 days with the Quran';

  @override
  String get challengeTmplRamadan => 'Fast all of Ramadan';

  @override
  String get challengeTmplShawwal => 'Six days of Shawwal';

  @override
  String get challengeTmplDhulHijjah => 'First nine days of Dhul Hijjah';

  @override
  String get challengeTmplMakeUpFasts => 'Make up missed fasts';

  @override
  String get challengeTmplLastTenSadaqah => 'Sadaqah on the last ten nights';

  @override
  String get challengeTmplNawawi => 'Memorise an-Nawawi\'s 40 Hadith';

  @override
  String get challengeTmplNames99 => 'Learn the 99 Names of Allah';

  @override
  String get challengeTmplBackbiting => '30 days without backbiting';

  @override
  String get challengeTmplMuhasaba => '30 nights of Muhasaba';

  @override
  String get challengeTmplCallParents => 'Call your parents for 30 days';

  @override
  String get challengeUnitJuz => 'juz';

  @override
  String get challengeUnitSalawat => 'salawat';

  @override
  String get challengeUnitPages => 'pages';

  @override
  String get challengeUnitAyat => 'ayat';

  @override
  String get challengeUnitSurahs => 'surahs';

  @override
  String get challengeUnitDuas => 'duas';

  @override
  String get challengeUnitHadith => 'hadith';

  @override
  String get challengeUnitNames => 'names';

  @override
  String get challengeLibraryTitle => 'Challenge Library';

  @override
  String get challengeLibrarySearchHint => 'Search challenges';

  @override
  String challengeLibraryNoMatch(String query) {
    return 'No challenge matches “$query”';
  }

  @override
  String challengeLibraryStarted(String date) {
    return 'Started · ends $date';
  }

  @override
  String get challengeLibraryStartedNoDeadline => 'Started · no deadline';

  @override
  String get challengeLibraryRunning => 'Running';

  @override
  String challengeLibraryStartTooltip(String title) {
    return 'Start $title';
  }

  @override
  String get challengeLibraryPickBanner => 'Pick from the Challenge Library';

  @override
  String challengeLibraryPickBannerSubtitle(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText ready-made challenges',
      one: '$countText ready-made challenge',
    );
    return '$_temp0';
  }

  @override
  String get challengeLibraryFilledIn => 'Filled in from the Challenge Library';

  @override
  String get challengesEmptyBrowse => 'Browse the Challenge Library';

  @override
  String challengeLibraryDays(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText days',
      one: '$countText day',
    );
    return '$_temp0';
  }

  @override
  String challengeLibraryAmount(String countText, String unit) {
    return '$countText $unit';
  }

  @override
  String challengeLibraryEveryDay(String days) {
    return 'Every day for $days';
  }

  @override
  String challengeLibraryWithin(String goal, String days) {
    return '$goal within $days';
  }

  @override
  String challengeLibraryNoDeadlineGoal(String goal) {
    return '$goal, no deadline';
  }

  @override
  String get listSeparator => ' · ';

  @override
  String get tierRafiq => 'Rafiq';

  @override
  String get tierNasir => 'Nasir';

  @override
  String get tierMuhsin => 'Muhsin';

  @override
  String get tierAnsar => 'Ansar';

  @override
  String get tierRafiqMeaning => 'companion';

  @override
  String get tierNasirMeaning => 'supporter';

  @override
  String get tierMuhsinMeaning => 'benefactor';

  @override
  String get tierAnsarMeaning => 'helper';

  @override
  String get supportCardBody =>
      'Free, with no ads and no account. You can support its development with a tip — any amount, whenever you like.';

  @override
  String get supportCta => 'Support Muhasaba';

  @override
  String get supportAgain => 'Support again';

  @override
  String get supporterThanks =>
      'JazakumAllahu khayran — Muhasaba stays free and ad-free, inshaAllah.';

  @override
  String supporterSince(String tier, String month) {
    return '$tier since $month';
  }

  @override
  String get supportPromptTitle => 'Support Muhasaba';

  @override
  String get supportPromptBody =>
      'Muhasaba is free, with no ads and no account. You can support its development with a tip — any amount, whenever you like. Nothing is locked behind it.';

  @override
  String get supportPromptNow => 'Support now';

  @override
  String get supportPromptLater => 'Remind me later';

  @override
  String get supportPromptNever => 'Don\'t ask again';

  @override
  String get tipSheetTitle => 'Support Muhasaba';

  @override
  String get tipSheetBody =>
      'Choose an amount, as often as you like. Tips go toward the app\'s upkeep — it stays free and ad-free, inshaAllah. As a thank-you, you\'ll be marked as a supporter in Settings.';

  @override
  String tipSheetSupporterLine(String tier) {
    return '$tier — JazakumAllahu khayran.';
  }

  @override
  String get tipSheetSupporterAgain => 'Support again whenever you like.';

  @override
  String tipSheetStoreNote(String store) {
    return 'Handled by $store — we never see your payment details.';
  }

  @override
  String get tipSheetOtherWays =>
      'Want to give a different amount, or pay us directly?';

  @override
  String get tipSheetWriteToUs => 'Write to us';

  @override
  String get supportEmailBody =>
      'Assalamu alaikum,\n\nI\'d like to support Muhasaba\'s development directly.\n\nCountry:\nHow I\'d like to send it:\nAmount (optional):';

  @override
  String tipBusy(String store) {
    return 'Opening $store…';
  }

  @override
  String get tipThanks =>
      'JazakumAllahu khayran — may Allah accept it from you.';

  @override
  String get tipDone => 'Done';

  @override
  String get tipFailed =>
      'The purchase didn\'t go through. Nothing was charged.';

  @override
  String tipPending(String store) {
    return 'Your tip is pending with $store — your badge will be added once it\'s confirmed.';
  }

  @override
  String get tipUnavailable =>
      'Purchases aren\'t available on this device right now.';

  @override
  String get todaySupportTitle => 'All done for today, alhamdulillah';

  @override
  String get todaySupportBody =>
      'Muhasaba is free and ad-free. If you find it useful, you can support its development with a tip.';

  @override
  String get todaySupportNotNow => 'Not now';

  @override
  String supportTotalAmals(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText+ amals logged with Muhasaba',
    );
    return '$_temp0';
  }

  @override
  String supportTotalPeople(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Used by $countText+ people',
    );
    return '$_temp0';
  }

  @override
  String get optionSetJamaa => 'Jamaa';

  @override
  String get optionJamaaAlone => 'Alone';

  @override
  String get optionJamaaHome => 'Jamaa at home';

  @override
  String get optionJamaaMasjid => 'Jamaa at masjid';

  @override
  String get optionSetOnTime => 'On time';

  @override
  String get optionOnTimeOnTime => 'On time';

  @override
  String get optionOnTimeLate => 'Late';

  @override
  String get optionOnTimeQada => 'Qada';

  @override
  String get optionSetQuranSession => 'Quran session';

  @override
  String get optionQuranRecited => 'Recited';

  @override
  String get optionQuranMemorised => 'Memorised';

  @override
  String get optionQuranMeaning => 'With meaning';

  @override
  String get optionQuranListened => 'Listened';

  @override
  String get optionSetSadaqahType => 'Sadaqah type';

  @override
  String get optionSadaqahMoney => 'Money';

  @override
  String get optionSadaqahFood => 'Food';

  @override
  String get optionSadaqahTime => 'Time';

  @override
  String get optionSadaqahOther => 'Other';

  @override
  String get optionSetIntensity => 'Intensity';

  @override
  String get optionIntensityLight => 'Light';

  @override
  String get optionIntensityModerate => 'Moderate';

  @override
  String get optionIntensityIntense => 'Intense';

  @override
  String get optionSetNewTitle => 'New option set';

  @override
  String get optionSetEditTitle => 'Edit option set';

  @override
  String get optionSetNameLabel => 'Set name';

  @override
  String get optionSetNameHint => 'e.g. Jamaa';

  @override
  String get optionsLabel => 'Options';

  @override
  String get optionAdd => 'Add option';

  @override
  String optionHint(int index) {
    return 'Option $index';
  }

  @override
  String optionsMaxReached(int max) {
    return 'Maximum of $max options.';
  }

  @override
  String get optionSetPreviewLabel => 'Preview — the Today row';

  @override
  String optionSetKeptForHistory(String labels) {
    return 'Kept for history: $labels';
  }

  @override
  String get optionSetDelete => 'Delete set';

  @override
  String get optionSetDeleteConfirm =>
      'Amals using this set stop showing options. Days you already recorded keep their choice.';

  @override
  String get optionSetNameRequired => 'Give the set a name';

  @override
  String get optionsMinRequired => 'Add at least two options';

  @override
  String get optionSetNameTooLong => 'Set name is too long';

  @override
  String optionTooLong(int index) {
    return 'Option $index is too long';
  }

  @override
  String get optionSetNone => 'None';

  @override
  String get optionSetNew => 'New set';

  @override
  String get requireChoiceLabel => 'Require a choice';

  @override
  String get requireChoiceHelp =>
      'The row won\'t tick until an option is picked';

  @override
  String get requireChoicePickSetFirst => 'Pick a set first';

  @override
  String get requireChoiceCountHelp =>
      'Counted amals are completed by the stepper';

  @override
  String get optionPreviewCaption =>
      'You\'ll pick one of these on Today each day:';

  @override
  String optionsUsedOf(int used, int max) {
    return '$used of $max options used.';
  }

  @override
  String get choiceNeeded => 'Choice needed';

  @override
  String optionSelected(String label) {
    return '$label, selected';
  }

  @override
  String optionNotSelected(String label) {
    return '$label, not selected';
  }

  @override
  String optionBreakdownTitle(String set) {
    return 'Option breakdown — $set';
  }

  @override
  String optionBreakdownCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count completions',
      one: '1 completion',
    );
    return 'Share of the $_temp0 that recorded a choice';
  }

  @override
  String optionNoChoiceRecorded(int none, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total completed days',
      one: '1 completed day',
    );
    return 'No choice recorded — $none of $_temp0';
  }

  @override
  String get optionRemovedSuffix => 'removed';

  @override
  String get optionAllAmals => 'All';

  @override
  String optionScopedCaption(String amal, int count) {
    return '$amal · $count recorded';
  }

  @override
  String get optionBreakdownSectionTitle => 'Option breakdown';

  @override
  String optionBreakdownSwipeHint(int count) {
    return '$count sets · swipe';
  }

  @override
  String get optionDetailEmpty => 'No choices recorded for this set yet.';

  @override
  String get optionDetailTrendHeading => 'How it changed';

  @override
  String optionDetailTrendReadout(String option, String from, String to) {
    return '$option went from $from to $to between the first and last week.';
  }

  @override
  String get optionDetailByAmalHeading => 'By amal';

  @override
  String optionDetailByAmalReadout(
    String best,
    String bestShare,
    String worst,
    String worstShare,
  ) {
    return '$best leads at $bestShare; $worst trails at $worstShare.';
  }

  @override
  String get optionDetailRecordsHeading => 'Records';

  @override
  String get optionDetailLongestRun => 'Longest Run';

  @override
  String get optionDetailBestWeek => 'Best Week';

  @override
  String get optionDetailCurrentRun => 'Current Run';

  @override
  String get optionDetailRecordsCaption =>
      'Based on the past year, independent of the period filter above.';

  @override
  String get optionDetailRecentDaysHeading => 'Recent days';

  @override
  String optionDetailRecentDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Last $count days',
      one: 'Last 1 day',
    );
    return '$_temp0';
  }

  @override
  String get amalFivePrayers => 'Five daily prayers';

  @override
  String get amalJumuah => 'Jumu\'ah';

  @override
  String get amalWitr => 'Witr';

  @override
  String get amalQada => 'Qada prayers';

  @override
  String get amalFajrSunnah => 'Fajr Sunnah';

  @override
  String get amalDhuhrSunnah => 'Dhuhr Sunnah';

  @override
  String get amalAsrSunnah => 'Asr Sunnah';

  @override
  String get amalMaghribSunnah => 'Maghrib Sunnah';

  @override
  String get amalIshaSunnah => 'Isha Sunnah';

  @override
  String get amalRawatib => 'Sunnah Rawatib';

  @override
  String get amalSiwak => 'Siwak';

  @override
  String get amalWuduSleep => 'Wudu before sleep';

  @override
  String get amalFridayGhusl => 'Friday ghusl';

  @override
  String get amalIshraq => 'Ishraq';

  @override
  String get amalWuduPrayer => 'Two rak\'ahs after wudu';

  @override
  String get amalTahiyyah => 'Tahiyyat al-Masjid';

  @override
  String get amalEarlyJumuah => 'Early to Jumu\'ah';

  @override
  String get amalAfterSalah => 'After-Salah Adhkar';

  @override
  String get amalAfterFajr => 'After-Fajr Adhkar';

  @override
  String get amalAfterDhuhr => 'After-Dhuhr Adhkar';

  @override
  String get amalAfterAsr => 'After-Asr Adhkar';

  @override
  String get amalAfterMaghrib => 'After-Maghrib Adhkar';

  @override
  String get amalAfterIsha => 'After-Isha Adhkar';

  @override
  String get amalAyatKursi => 'Ayat al-Kursi';

  @override
  String get amalKursiFajr => 'Ayat al-Kursi after Fajr';

  @override
  String get amalKursiDhuhr => 'Ayat al-Kursi after Dhuhr';

  @override
  String get amalKursiAsr => 'Ayat al-Kursi after Asr';

  @override
  String get amalKursiMaghrib => 'Ayat al-Kursi after Maghrib';

  @override
  String get amalKursiIsha => 'Ayat al-Kursi after Isha';

  @override
  String get amalSayyidIstighfar => 'Sayyid al-Istighfar';

  @override
  String get amalSalawat => 'Salawat';

  @override
  String get amalSubhanallah => 'SubhanAllahi wa bihamdihi';

  @override
  String get amalTahlil => 'La ilaha illallah';

  @override
  String get amalBedtimeAdhkar => 'Bedtime Adhkar';

  @override
  String get amalFridaySalawat => 'Friday Salawat';

  @override
  String get amalHawqala => 'La hawla wa la quwwata';

  @override
  String get amalTasbihFatimah => 'Tasbih Fatimah';

  @override
  String get amalWakingAdhkar => 'Waking Adhkar';

  @override
  String get amalDuaAdhan => 'Dua after Adhan';

  @override
  String get amalDuaIqamah => 'Dua between Adhan & Iqamah';

  @override
  String get amalDuaSujood => 'Dua in Sujood';

  @override
  String get amalDuaParents => 'Dua for parents';

  @override
  String get amalDuaOthers => 'Dua for others';

  @override
  String get amalFridayHour => 'Dua in Friday\'s last hour';

  @override
  String get amalLastThird => 'Night dua (last third)';

  @override
  String get amalMulk => 'Surah al-Mulk';

  @override
  String get amalBaqarahEnd => 'Last 2 ayat of al-Baqarah';

  @override
  String get amalSajdah => 'Surah as-Sajdah';

  @override
  String get amalQuls => 'Three Quls';

  @override
  String get amalYasin => 'Surah Yasin';

  @override
  String get amalWaqiah => 'Surah al-Waqi\'ah';

  @override
  String get amalHifz => 'Hifz';

  @override
  String get amalMurajaah => 'Hifz revision';

  @override
  String get amalTafsir => 'Tafsir';

  @override
  String get amalListenQuran => 'Listen to Quran';

  @override
  String get amalTeachQuran => 'Teach Quran';

  @override
  String get amalMonThu => 'Monday & Thursday fast';

  @override
  String get amalThreeDays => '3 fasts a month';

  @override
  String get amalDailySadaqah => 'Daily Sadaqah';

  @override
  String get amalFeed => 'Feed someone';

  @override
  String get amalHelpNeed => 'Help someone in need';

  @override
  String get amalOrphan => 'Support an orphan';

  @override
  String get amalGiveWater => 'Give water';

  @override
  String get amalLearnHadith => 'Learn a hadith';

  @override
  String get amalReadBook => 'Read an Islamic book';

  @override
  String get amalSeerah => 'Study the Seerah';

  @override
  String get amalClass => 'Attend a class';

  @override
  String get amalArabic => 'Learn Arabic';

  @override
  String get amalLearnDua => 'Learn a new dua';

  @override
  String get amalShare => 'Share what you learn';

  @override
  String get amalFiqh => 'Study fiqh';

  @override
  String get amalMuhasaba => 'Nightly Muhasaba';

  @override
  String get amalSpeakGood => 'Speak good or stay silent';

  @override
  String get amalNoBackbiting => 'No backbiting';

  @override
  String get amalAnger => 'Control anger';

  @override
  String get amalGaze => 'Lower the gaze';

  @override
  String get amalTruthful => 'Be truthful';

  @override
  String get amalSmile => 'Smile';

  @override
  String get amalSalam => 'Spread salam';

  @override
  String get amalForgive => 'Forgive others';

  @override
  String get amalGratitude => 'Gratitude';

  @override
  String get amalVisitSick => 'Visit the sick';

  @override
  String get amalNeighbours => 'Kindness to neighbours';

  @override
  String get amalRemoveHarm => 'Remove harm from the path';

  @override
  String get amalParents => 'Kindness to parents';

  @override
  String get amalFamilyTies => 'Keep family ties';

  @override
  String get amalHelpHome => 'Help at home';

  @override
  String get amalTeachChildren => 'Teach your children';

  @override
  String get amalSpouse => 'Kindness to spouse';

  @override
  String get categoryDua => 'Dua';

  @override
  String get categoryFasting => 'Fasting';

  @override
  String get categoryKnowledge => 'Ilm';

  @override
  String get categoryCharacter => 'Character';

  @override
  String get categoryFamily => 'Family';

  @override
  String get libraryTitle => 'Amal Library';

  @override
  String get librarySearchHint => 'Search amals';

  @override
  String get libraryAll => 'All';

  @override
  String get libraryAdded => 'Added to Today';

  @override
  String libraryAddedShowsOn(String days) {
    return 'Added · shows on $days';
  }

  @override
  String libraryNoMatch(String query) {
    return 'No amal matches “$query”';
  }

  @override
  String libraryCreateNamed(String query) {
    return 'Create “$query”';
  }

  @override
  String get libraryPickBanner => 'Pick from the Amal Library';

  @override
  String libraryPickBannerSubtitle(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText ready-made amals',
      one: '$countText ready-made amal',
    );
    return '$_temp0';
  }

  @override
  String get libraryFilledIn => 'Filled in from the Amal Library';

  @override
  String get libraryChange => 'Change';

  @override
  String get libraryEditAction => 'Edit';

  @override
  String libraryWeeklyAny(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText days a week',
      one: 'Once a week',
    );
    return '$_temp0';
  }

  @override
  String libraryMonthlyAny(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText days a month',
      one: 'Once a month',
    );
    return '$_temp0';
  }

  @override
  String libraryTimes(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText×',
    );
    return '$_temp0';
  }

  @override
  String get libraryAnyAmount => 'Any amount';

  @override
  String libraryAddTooltip(String title) {
    return 'Add $title';
  }

  @override
  String get libraryOnList => 'On your list';

  @override
  String get todayEmptyBrowse => 'Browse the Amal Library';

  @override
  String get settingsBackup => 'Backup';

  @override
  String get backupExport => 'Export backup';

  @override
  String get backupExportSubtitle => 'Save a copy of all your data';

  @override
  String get backupRestore => 'Restore from backup';

  @override
  String get backupRestoreSubtitle =>
      'Replace the data on this device with a backup';

  @override
  String get backupRestoreConfirmTitle => 'Restore this backup?';

  @override
  String get backupRestoreConfirmBody =>
      'All data in Muhasaba on this device will be replaced with the backup. This can\'t be undone.';

  @override
  String get backupRestoreConfirmAction => 'Restore';

  @override
  String get backupRestored => 'Backup restored';

  @override
  String get backupNotABackup => 'This file isn\'t a Muhasaba backup.';

  @override
  String get backupNewerVersion =>
      'This backup was made with a newer version of Muhasaba. Update the app, then try again.';

  @override
  String get backupRestoreFailed =>
      'Couldn\'t restore the backup. Your data hasn\'t changed.';

  @override
  String get challengeOutOfDays => 'Not enough days left';

  @override
  String get excusedDays => 'Excused days';

  @override
  String get excusedReasonPeriod => 'Period';

  @override
  String get excusedReasonPostpartum => 'Postpartum';

  @override
  String get excusedReasonIllness => 'Illness';

  @override
  String get excusedReasonTravel => 'Travel';

  @override
  String get excusedReasonPregnancy => 'Pregnancy & nursing';

  @override
  String get excusedMenuStart => 'Start excused days';

  @override
  String get excusedMenuEnd => 'End excused days';

  @override
  String get excusedMenuSettings => 'Excused days settings';

  @override
  String excusedBannerTitle(String day) {
    return 'Excused days · day $day';
  }

  @override
  String excusedBannerSince(String date) {
    return 'Since $date';
  }

  @override
  String get excusedBannerSinceToday => 'Since today';

  @override
  String excusedPausedToday(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText paused today',
    );
    return '$_temp0';
  }

  @override
  String get excusedPrayersStayOn => 'prayers stay on';

  @override
  String get excusedEnd => 'End';

  @override
  String get excusedPausedGroup => 'Paused';

  @override
  String excusedCounted(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText counted',
    );
    return '$_temp0';
  }

  @override
  String get excusedShowLess => 'Show less';

  @override
  String get excusedRowHint =>
      'Paused while you\'re excused. Use \"Did it\" if you did it.';

  @override
  String get excusedRowHintPartial =>
      'Paused while you\'re excused. Use + if you did more.';

  @override
  String get excusedDidIt => 'Did it';

  @override
  String get excusedCountItToday => 'Count it for today?';

  @override
  String get excusedCountItDay => 'Count it for this day?';

  @override
  String get excusedCountItBody =>
      'It adds to your streak, just like on a normal day.';

  @override
  String get excusedCountIt => 'Count it';

  @override
  String get excusedNoLongerExcused => 'No longer excused?';

  @override
  String excusedCountedSnack(String amal) {
    return '$amal counted for today.';
  }

  @override
  String get excusedCountedTag => 'Counted';

  @override
  String get excusedUndo => 'Undo';

  @override
  String get excusedTodayOnly => 'Excused today only. Back to normal tomorrow.';

  @override
  String get excusedDayLine => 'Excused day';

  @override
  String get excusedStartTitle => 'Start excused days';

  @override
  String get excusedHowItWorks => 'How it works';

  @override
  String get excusedReason => 'Reason';

  @override
  String get excusedNewReason => 'New reason';

  @override
  String get excusedFirstDay => 'First excused day';

  @override
  String get excusedToday => 'Today';

  @override
  String get excusedYesterday => 'Yesterday';

  @override
  String get excusedPickDate => 'Pick a date';

  @override
  String get excusedSuggestedSetup => 'Suggested setup';

  @override
  String get excusedSetupLastTime => 'Your setup from last time';

  @override
  String get excusedYourSetup => 'Your setup';

  @override
  String excusedAmalsPause(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText amals pause',
      one: '$countText amal pauses',
    );
    return '$_temp0';
  }

  @override
  String get excusedChange => 'Change';

  @override
  String get excusedChoose => 'Choose';

  @override
  String get excusedNothingPausesYet => 'Nothing pauses yet';

  @override
  String get excusedChooseFirst => 'Choose what pauses for this reason first.';

  @override
  String get excusedSavedForNextTime => 'Saved for next time.';

  @override
  String get excusedStart => 'Start';

  @override
  String excusedOverlaps(String range) {
    return 'Overlaps excused days from $range.';
  }

  @override
  String excusedStartedSnack(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText amals paused. Your streaks will wait.',
      one: '$countText amal paused. Your streaks will wait.',
    );
    return '$_temp0';
  }

  @override
  String get excusedWhatPauses => 'What pauses';

  @override
  String get excusedDone => 'Done';

  @override
  String get excusedCategoryHeader => 'Category';

  @override
  String get excusedPauseHeader => 'Pause';

  @override
  String excusedStateAll(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'All $countText pause',
    );
    return '$_temp0';
  }

  @override
  String excusedStateSome(num count, String countText, String totalText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText of $totalText pause',
    );
    return '$_temp0';
  }

  @override
  String get excusedStateNone => 'None pause';

  @override
  String excusedStateOne(String amal) {
    return '$amal pauses';
  }

  @override
  String excusedAlwaysOn(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText always on',
    );
    return '$_temp0';
  }

  @override
  String get excusedChallenges => 'Challenges';

  @override
  String get excusedLockedSnack =>
      'The five daily prayers only pause for Period and Postpartum.';

  @override
  String get excusedNoteQuranPeriod =>
      'Scholars differ on reciting Quran during a period. Follow your school.';

  @override
  String get excusedNoteQuranPostpartum =>
      'Scholars differ on reciting Quran after childbirth. Follow your school.';

  @override
  String get excusedNoteSalahIllness =>
      'The five daily prayers stay on. Prayed sitting or lying down, they count.';

  @override
  String get excusedNoteSalahTravel =>
      'The five daily prayers stay on. Shortened, they count.';

  @override
  String get excusedNoteSunnahTravel =>
      'Many leave voluntary prayers on a journey, except Fajr Sunnah and Witr.';

  @override
  String get excusedNoteSalahPregnancy =>
      'Pregnancy and nursing excuse fasting, not prayer.';

  @override
  String get excusedNoteSalahCustom =>
      'Only Period and Postpartum pause the five daily prayers.';

  @override
  String get excusedNew => 'NEW';

  @override
  String excusedNowDay(String day) {
    return 'Excused now · day $day';
  }

  @override
  String get excusedNotNow => 'Not excused right now';

  @override
  String get excusedNotNowBody =>
      'When your excused days begin, start here or from the menu on Today. The amals below pause, and nothing counts as missed.';

  @override
  String excusedSince(String date) {
    return 'since $date';
  }

  @override
  String excusedStartsOn(String date) {
    return 'Starts $date';
  }

  @override
  String excusedPlannedSnack(String date) {
    return 'Excused days start $date.';
  }

  @override
  String get excusedResetToSuggested => 'Reset to suggested';

  @override
  String get excusedHide => 'Hide when starting';

  @override
  String get excusedShow => 'Show when starting';

  @override
  String get excusedRename => 'Rename';

  @override
  String get excusedDeleteReason => 'Delete reason';

  @override
  String get excusedEndFirst => 'End excused days first.';

  @override
  String get excusedHidden => 'Hidden';

  @override
  String get excusedHiddenLine =>
      'Hidden from the Start sheet. Use the menu to show it again.';

  @override
  String excusedPauseForReason(num count, String countText, String reason) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText amals pause for $reason',
      one: '$countText amal pauses for $reason',
    );
    return '$_temp0';
  }

  @override
  String excusedNothingForReason(String reason) {
    return 'Nothing pauses for $reason yet';
  }

  @override
  String get excusedSuggested => 'Suggested';

  @override
  String get excusedResetSnack => 'Back to the suggested setup.';

  @override
  String get excusedSavedAsYouGo => 'Saved as you go and used next time.';

  @override
  String get excusedChoicesReplace => 'Your choices replace our suggestions.';

  @override
  String get excusedPast => 'Past excused days';

  @override
  String excusedPastSummary(num count, String countText, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText recorded · latest $range',
    );
    return '$_temp0';
  }

  @override
  String get excusedNoneYet => 'None yet';

  @override
  String get excusedFooter => 'Notifications never mention excused days.';

  @override
  String excusedAddedSnack(String name) {
    return 'Added “$name”. Choose what pauses for it.';
  }

  @override
  String excusedDeletedReasonSnack(String name) {
    return 'Deleted “$name”.';
  }

  @override
  String get excusedRenameReason => 'Rename reason';

  @override
  String get excusedName => 'Name';

  @override
  String get excusedIcon => 'Icon';

  @override
  String get excusedMore => 'More';

  @override
  String get excusedCreate => 'Create';

  @override
  String get excusedNameTaken => 'You already have a reason with this name.';

  @override
  String get excusedChooseIcon => 'Choose an icon';

  @override
  String get excusedIconsHealth => 'Health';

  @override
  String get excusedIconsTravel => 'Travel';

  @override
  String get excusedIconsFamily => 'Family & home';

  @override
  String get excusedIconsStudy => 'Study & work';

  @override
  String get excusedIconsRest => 'Rest & mood';

  @override
  String get excusedIconsWorship => 'Worship';

  @override
  String get excusedIconsNature => 'Nature';

  @override
  String get excusedEndTitle => 'End excused days';

  @override
  String excusedEndSubtitle(String reason, String day, String date) {
    return '$reason · day $day · since $date';
  }

  @override
  String get excusedWhenEnded => 'When did it end?';

  @override
  String get excusedWhichToday => 'Which of today\'s were excused?';

  @override
  String get excusedWhichYesterday => 'Which of yesterday\'s were excused?';

  @override
  String excusedWhichOn(String date) {
    return 'Which were excused on $date?';
  }

  @override
  String get excusedEndNote =>
      'Schools differ on which prayers are due when it ends partway through a day. Follow yours.';

  @override
  String get excusedAllCountToday => 'Everything counts as usual today.';

  @override
  String get excusedAllCountYesterday =>
      'Everything counts as usual yesterday.';

  @override
  String excusedAllCountOn(String date) {
    return 'Everything counts as usual on $date.';
  }

  @override
  String get excusedWontCount => 'Won\'t count as missed:';

  @override
  String get excusedCountToday => 'Count as usual today:';

  @override
  String get excusedCountYesterday => 'Count as usual yesterday:';

  @override
  String excusedCountOn(String date) {
    return 'Count as usual on $date:';
  }

  @override
  String get excusedNothingMissedToday => 'Nothing today counts as missed.';

  @override
  String get excusedNothingMissedYesterday =>
      'Nothing yesterday counts as missed.';

  @override
  String excusedNothingMissedOn(String date) {
    return 'Nothing on $date counts as missed.';
  }

  @override
  String get excusedTodayNormal => 'Today counts as a normal day.';

  @override
  String get excusedDaysAfterNormal => 'The days after it count as usual.';

  @override
  String get excusedListSeparator => ', ';

  @override
  String excusedListAnd(String items, String last) {
    return '$items and $last';
  }

  @override
  String excusedRamadanOffer(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countText excused days came off its target. You can add them to your make-up fasts.',
      one:
          '$countText excused day came off its target. You can add it to your make-up fasts.',
    );
    return '$_temp0';
  }

  @override
  String excusedRamadanAdd(String countText, String title) {
    return 'Add $countText to “$title”';
  }

  @override
  String excusedRamadanAdded(String title) {
    return 'Added to “$title”';
  }

  @override
  String get excusedEndedSnack =>
      'Excused days ended. Everything counts as usual today.';

  @override
  String excusedEndedOneSnack(String amal) {
    return 'Excused days ended. $amal stays paused for today.';
  }

  @override
  String excusedEndedManySnack(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Excused days ended. $countText amals stay paused for today.',
    );
    return '$_temp0';
  }

  @override
  String get excusedEndedEarlierSnack =>
      'Excused days ended. Today counts as usual.';

  @override
  String get excusedPastEmpty => 'No excused days yet.';

  @override
  String excusedRangeNow(String start) {
    return '$start – now';
  }

  @override
  String excusedDayCount(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText days',
      one: '$countText day',
    );
    return '$_temp0';
  }

  @override
  String excusedDaysSoFar(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText days so far',
      one: '$countText day so far',
    );
    return '$_temp0';
  }

  @override
  String get excusedAddDays => 'Add days';

  @override
  String get excusedEditTitle => 'Edit excused days';

  @override
  String get excusedAddTitle => 'Add excused days';

  @override
  String get excusedFirstDayLabel => 'First day';

  @override
  String get excusedLastDayLabel => 'Last day';

  @override
  String get excusedStillGoing => 'Still going';

  @override
  String get excusedEndNow => 'End now';

  @override
  String get excusedDelete => 'Delete';

  @override
  String get excusedDeletedSnack => 'Deleted.';

  @override
  String get excusedSavedSnack => 'Saved.';

  @override
  String get excusedPreviousDay => 'Previous day';

  @override
  String get excusedNextDay => 'Next day';

  @override
  String get excusedInfoTitle => 'How excused days work';

  @override
  String get excusedInfoIntro =>
      'When you\'re excused from some worship, your amals can pause. Paused days count as neither done nor missed, so your streaks wait for you.';

  @override
  String get excusedInfo1Title => 'When to use it';

  @override
  String get excusedInfo1Body =>
      'When you\'re excused from some worship: during a period, after childbirth, while ill or travelling, or while pregnant or nursing.';

  @override
  String get excusedInfo2Title => 'Start';

  @override
  String get excusedInfo2Body =>
      'On Today, tap ⋮ and then Start excused days, or start from Settings › Excused days. Choose the reason and the first day: today, yesterday or an earlier date. Only one reason runs at a time. If two apply, choose the one that pauses more.';

  @override
  String get excusedInfo3Title => 'While you\'re excused';

  @override
  String get excusedInfo3Body =>
      'Paused amals gather in one Paused group at the bottom of Today, and their reminders stop. Everything else works as usual.';

  @override
  String get excusedInfo4Title => 'If you do a paused amal';

  @override
  String get excusedInfo4Body =>
      'Tap Did it, then Count it. It counts like a normal day, and your streak grows.';

  @override
  String get excusedInfo5Title => 'End';

  @override
  String get excusedInfo5Body =>
      'Tap End on the banner on Today and choose when it ended. If it ended partway through a day, tick the amals that were still excused that day. The rest count as usual.';

  @override
  String get excusedInfo6Title => 'What pauses';

  @override
  String get excusedInfo6Body =>
      'Each reason has its own list, kept for next time. We suggest prayers and fasts for Period and Postpartum, fasting and Jumu\'ah for Illness and Travel, and fasting for Pregnancy & nursing. Change any list in Settings › Excused days. The five daily prayers pause only for Period and Postpartum. A change also applies to your past excused days.';

  @override
  String get excusedInfo7Title => 'Your own reasons';

  @override
  String get excusedInfo7Body =>
      'Add one with your own name and icon from the bottom of the reason list. Nothing pauses for it until you choose. Hide reasons you don\'t need from ⋮ beside the reason.';

  @override
  String get excusedInfo8Title => 'Challenges';

  @override
  String get excusedInfo8Body =>
      'A paused challenge waits too: its deadline moves back a day for each excused day. Challenges tied to dates, like Ramadan, can\'t move, so their target gets smaller instead. You can add missed Ramadan fasts to Make up missed fasts.';

  @override
  String get excusedInfo9Title => 'Past excused days';

  @override
  String get excusedInfo9Body =>
      'See, fix or add them in Settings › Excused days › Past excused days.';

  @override
  String get excusedInfo10Title => 'Private';

  @override
  String get excusedInfo10Body =>
      'Muhasaba never sends your excused days anywhere. Notifications never mention them, and the banner on Today never says why. Like the rest of your Muhasaba data, they\'re part of the backups you export and of your phone\'s own backup.';

  @override
  String get excusedInfo11Title => 'About rulings';

  @override
  String get excusedInfo11Body =>
      'Muhasaba doesn\'t give rulings. Scholars differ on some questions, such as reading Quran during a period, or which prayers are due when it ends partway through a day. Follow your school, and ask a scholar you trust.';

  @override
  String excusedNotCounted(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText excused days not counted',
      one: '$countText excused day not counted',
    );
    return '$_temp0';
  }

  @override
  String excusedWaited(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'waited $countText days',
      one: 'waited $countText day',
    );
    return '$_temp0';
  }

  @override
  String get excusedLegend => 'Excused';

  @override
  String get excusedChallengePill => 'Paused · excused';

  @override
  String excusedDaysAdded(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$countText days for excused days',
      one: '+$countText day for excused days',
    );
    return '$_temp0';
  }

  @override
  String excusedCameOff(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText excused days came off its target',
      one: '$countText excused day came off its target',
    );
    return '$_temp0';
  }

  @override
  String get excusedTodayCounted => 'today counted';

  @override
  String get excusedPausesWhen => 'Pauses when excused';

  @override
  String get excusedNever => 'Never';
}
