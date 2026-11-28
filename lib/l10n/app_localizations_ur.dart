// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get repeatsOnDaysHint => 'منتخب دنوں میں دہرایا جاتا ہے';

  @override
  String get newDayStarted => 'نیا دن شروع ہو گیا';

  @override
  String get appTitle => 'محاسبہ';

  @override
  String get tabToday => 'آج';

  @override
  String get tabStats => 'اعداد و شمار';

  @override
  String get tabHistory => 'تاریخچہ';

  @override
  String get tabSettings => 'ترتیبات';

  @override
  String get tabChallenge => 'عزم';

  @override
  String get tabInsights => 'اعداد و شمار';

  @override
  String get insightsTitle => 'اعداد و شمار';

  @override
  String get insightsOverview => 'مجموعی جائزہ';

  @override
  String get insightsDaily => 'روزانہ';

  @override
  String get insightsArchive => 'آرکائیو';

  @override
  String get archivedEmpty =>
      'یہاں ابھی کچھ نہیں۔ ٹریکنگ سے ہٹائے گئے اعمال یہاں محفوظ رہتے ہیں، تاکہ آپ انہیں واپس لا سکیں۔';

  @override
  String archivedStoppedOn(String date) {
    return '$date کو ہٹایا گیا';
  }

  @override
  String get archivedRestore => 'بحال کریں';

  @override
  String archivedRestored(String title) {
    return '\"$title\" دوبارہ آپ کی فہرست میں آ گیا۔';
  }

  @override
  String get newChallenge => 'نیا عزم';

  @override
  String get newAmal => 'نیا عمل';

  @override
  String get editAmal => 'عمل میں ترمیم';

  @override
  String get newAmalTitle => 'نیا عمل';

  @override
  String get save => 'محفوظ کریں';

  @override
  String get cancel => 'منسوخ';

  @override
  String get close => 'بند کریں';

  @override
  String get ok => 'ٹھیک ہے';

  @override
  String get clear => 'صاف کریں';

  @override
  String get titleLabel => 'عنوان';

  @override
  String get titleRequired => 'عنوان ضروری ہے';

  @override
  String get titleTooLong => 'عنوان بہت طویل ہے';

  @override
  String get frequencyLabel => 'تکرار';

  @override
  String get frequencyDaily => 'روزانہ';

  @override
  String get frequencyWeekly => 'ہفتہ وار';

  @override
  String get frequencyMonthly => 'ماہانہ';

  @override
  String get categoryLabel => 'زمرہ';

  @override
  String get categoryOther => 'دیگر';

  @override
  String get categorySalah => 'نماز';

  @override
  String get categoryDhikr => 'ذکر';

  @override
  String get categoryQuran => 'قرآن';

  @override
  String get categoryCharity => 'صدقہ';

  @override
  String get categorySunnah => 'سنت';

  @override
  String get timesPerPeriod => 'ہر مدت میں کتنی بار';

  @override
  String get custom => 'اپنی مرضی';

  @override
  String get customTargetHint => 'مثلاً ۵۰';

  @override
  String get targetAny => 'کوئی بھی';

  @override
  String get targetAnyHelp => 'کوئی ہدف نہیں — کسی بھی مقدار پر مکمل شمار ہوگا';

  @override
  String get dayOfWeek => 'ہفتے کا دن';

  @override
  String get anyDay => 'کوئی بھی';

  @override
  String get anyDayHint => 'کوئی بھی دن (آج نظر آئے گا، اگلے دن چھپ جائے گا)';

  @override
  String onlyDayHint(String day) {
    return 'صرف $day';
  }

  @override
  String get dateOfMonth => 'مہینے کی تاریخ';

  @override
  String get repeatMode => 'تکرار کا انداز';

  @override
  String get onSetDays => 'مقررہ دنوں میں';

  @override
  String get onSetDates => 'مقررہ تاریخوں میں';

  @override
  String get anyDayMode => 'کوئی بھی دن';

  @override
  String get datesOfMonth => 'تاریخیں';

  @override
  String get daysPerWeekQuestion => 'ہفتے میں کتنے دن؟';

  @override
  String get daysPerMonthQuestion => 'مہینے میں کتنے دن؟';

  @override
  String get pickAtLeastOneDay => 'کم از کم ایک دن منتخب کریں';

  @override
  String get pickAtLeastOneDate => 'کم از کم ایک تاریخ منتخب کریں';

  @override
  String get previewDaily => 'ہر روز دہرایا جاتا ہے';

  @override
  String previewWeeklyDays(String days) {
    return 'ہر $days کو دہرایا جاتا ہے';
  }

  @override
  String previewWeeklyAny(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ہفتے میں کوئی سے بھی $count دن دہرایا جاتا ہے',
      one: 'ہفتے میں کسی بھی ایک دن دہرایا جاتا ہے',
    );
    return '$_temp0';
  }

  @override
  String previewMonthlyDates(int count, String dates) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ہر مہینے کی $dates تاریخوں کو دہرایا جاتا ہے',
      one: 'ہر مہینے کی $dates تاریخ کو دہرایا جاتا ہے',
    );
    return '$_temp0';
  }

  @override
  String previewMonthlyAny(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مہینے میں کوئی سے بھی $count دن دہرایا جاتا ہے',
      one: 'مہینے میں کسی بھی ایک دن دہرایا جاتا ہے',
    );
    return '$_temp0';
  }

  @override
  String get anyDate => 'کوئی بھی';

  @override
  String get anyDateHint =>
      'کوئی بھی تاریخ (آج نظر آئے گی، اگلے دن چھپ جائے گی)';

  @override
  String onlyDateHint(String date) {
    return 'صرف $date کو';
  }

  @override
  String get startPreChecked => 'پہلے سے نشان زد';

  @override
  String get startPreCheckedSubtitle =>
      'نئی مدت شروع ہوتے ہی یہ عمل خود بخود مکمل نشان زد ہو جائے گا، جب تک آپ نشان نہ ہٹائیں۔';

  @override
  String get reminder => 'یاد دہانی';

  @override
  String get reminderNone => 'کوئی نہیں';

  @override
  String reminderTime(String time) {
    return 'یاد دہانی: $time';
  }

  @override
  String get reminderPermissionWarning =>
      'یاد دہانی محفوظ ہو گئی، لیکن اطلاعات کی اجازت نہیں ہے۔ الرٹ حاصل کرنے کے لیے سسٹم ترتیبات سے انہیں فعال کریں۔';

  @override
  String get settingsReminders => 'یاد دہانیاں';

  @override
  String get dailyReminder => 'روزانہ یاد دہانی';

  @override
  String get dailyReminderSubtitle =>
      'اپنے اعمال ٹریک کرنے کی ہلکی سی یاد دہانی';

  @override
  String get dailyReminderTimeLabel => 'یاد دہانی کا وقت';

  @override
  String get dailyReminderBody =>
      'آج کے اعمال ٹریک کرنے کے لیے تھوڑا وقت نکالیں۔';

  @override
  String get groupByCategory => 'زمرے کے مطابق';

  @override
  String get flatList => 'سادہ فہرست';

  @override
  String errorGeneric(String error) {
    return 'خرابی: $error';
  }

  @override
  String get todayEmptyHint => 'اپنا پہلا عمل شامل کرنے کے لیے + دبائیں۔';

  @override
  String get noteLabel => 'نوٹ';

  @override
  String get noteHint => 'مثلاً مسجد میں نماز پڑھی';

  @override
  String get completed => 'مکمل';

  @override
  String get notCompleted => 'نامکمل';

  @override
  String progressOf(String progress, String target) {
    return '$target میں سے $progress مکمل';
  }

  @override
  String progressOpen(String count) {
    return '$count مکمل';
  }

  @override
  String get removeFromToday => 'آج سے ہٹائیں';

  @override
  String get removeFromTodaySubtitle =>
      'صرف آج کے لیے چھپائیں۔ کل واپس آ جائے گا۔';

  @override
  String get removeFromTracking => 'ٹریکنگ سے ہٹائیں';

  @override
  String get removeFromTrackingSubtitle =>
      'اپنی فہرست سے مستقل طور پر ہٹائیں۔ تاریخچہ محفوظ رہے گا۔';

  @override
  String get chooseIcon => 'آئیکن منتخب کریں';

  @override
  String get iconNone => 'کوئی نہیں';

  @override
  String get recentlyUsed => 'حال ہی میں استعمال شدہ';

  @override
  String get emojiSectionGeneral => 'عمومی';

  @override
  String get categoryNameHint => 'نام';

  @override
  String get categoryNew => '+ نیا';

  @override
  String get categoryNewSheetTitle => 'نیا زمرہ';

  @override
  String get categoryEditSheetTitle => 'زمرے میں ترمیم';

  @override
  String get addAmal => 'عمل شامل کریں';

  @override
  String get customAmal => 'اپنی مرضی کا عمل';

  @override
  String get amalTasbih => 'تسبیح ۳۳ بار';

  @override
  String get amalIstighfar => 'استغفار';

  @override
  String get amalSurahKahf => 'سورۃ الکہف';

  @override
  String get amalSadaqah => 'صدقہ';

  @override
  String get amalTahajjud => 'تہجد';

  @override
  String get amalDuha => 'نمازِ چاشت';

  @override
  String get amalFajr => 'فجر';

  @override
  String get amalDhuhr => 'ظہر';

  @override
  String get amalAsr => 'عصر';

  @override
  String get amalMaghrib => 'مغرب';

  @override
  String get amalIsha => 'عشاء';

  @override
  String get amalMorningAdhkar => 'صبح کے اذکار';

  @override
  String get amalEveningAdhkar => 'شام کے اذکار';

  @override
  String get amalTilawah => 'تلاوت';

  @override
  String get settingsTitle => 'ترتیبات';

  @override
  String settingsLoadError(String error) {
    return 'ترتیبات لوڈ کرنے میں ناکامی:\n$error';
  }

  @override
  String get sectionDayBoundary => 'دن کی حد';

  @override
  String get rolloverHour => 'دن تبدیل ہونے کا وقت';

  @override
  String get rolloverAtMidnight => 'آج آدھی رات کو ختم ہوتا ہے۔';

  @override
  String rolloverSubtitle(String time) {
    return 'گزشتہ کل کے اعمال $time تک قابل ترمیم رہیں گے۔';
  }

  @override
  String get pickRolloverHour => 'دن تبدیل ہونے کا وقت منتخب کریں';

  @override
  String get sectionWeekMonth => 'ہفتہ اور مہینہ';

  @override
  String get startOfWeek => 'ہفتے کا آغاز';

  @override
  String get startOfMonth => 'مہینے کا آغاز';

  @override
  String get startOfMonthClamped =>
      '۲۸ کے بعد کی تاریخیں چھوٹے مہینوں میں مہینے کی آخری تاریخ شمار ہوں گی۔';

  @override
  String get sectionAppearance => 'ظاہری شکل';

  @override
  String get theme => 'تھیم';

  @override
  String get themeSystem => 'سسٹم';

  @override
  String get themeLight => 'روشن';

  @override
  String get themeDark => 'تاریک';

  @override
  String get sectionLanguage => 'زبان';

  @override
  String get language => 'زبان';

  @override
  String get systemDefault => 'سسٹم کے مطابق';

  @override
  String get aboutTitle => 'محاسبہ';

  @override
  String get aboutSubtitle =>
      'دینی احتساب کی ذاتی ڈائری۔ سارا ڈیٹا اسی ڈیوائس پر رہتا ہے۔';

  @override
  String get statsTitle => 'اعداد و شمار';

  @override
  String statsLoadError(String error) {
    return 'اعداد و شمار لوڈ کرنے میں ناکامی:\n$error';
  }

  @override
  String get perAmal => 'فی عمل';

  @override
  String get thisWeek => 'اس ہفتے';

  @override
  String get thisMonth => 'اس مہینے';

  @override
  String get totalCompletions => 'کل تکمیلات';

  @override
  String get streakCurrent => 'موجودہ';

  @override
  String get streakLongest => 'طویل ترین';

  @override
  String get ratioWeek => 'ہفتہ';

  @override
  String get ratioMonth => 'مہینہ';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'دن',
      one: 'دن',
    );
    return '$_temp0';
  }

  @override
  String streakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ہفتے',
      one: 'ہفتہ',
    );
    return '$_temp0';
  }

  @override
  String streakMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مہینے',
      one: 'مہینہ',
    );
    return '$_temp0';
  }

  @override
  String get frequencyBadgeDaily => 'روزانہ';

  @override
  String get frequencyBadgeWeekly => 'ہفتہ وار';

  @override
  String get frequencyBadgeMonthly => 'ماہانہ';

  @override
  String get statsEmpty =>
      'ابھی کوئی عمل نہیں۔ ٹریکنگ شروع کرنے کے لیے آج ٹیب سے ایک شامل کریں۔';

  @override
  String get statsToday => 'آج';

  @override
  String get statsThisWeek => 'اس ہفتے';

  @override
  String get statsThisMonth => 'اس مہینے';

  @override
  String get statsAllTime => 'شروع سے اب تک';

  @override
  String get statsCustomRange => 'اپنی مرضی کی مدت';

  @override
  String get statsAllCategories => 'سب';

  @override
  String get statsAllAmals => 'سب';

  @override
  String get statsCompleted => 'مکمل';

  @override
  String get statsExpected => 'متوقع';

  @override
  String get statsVsPrevious => 'پچھلی مدت کے مقابلے';

  @override
  String get statsByCategory => 'زمرے کے لحاظ سے';

  @override
  String get statsPerAmal => 'فی عمل';

  @override
  String get statsTotalCaption => 'کل';

  @override
  String statsDaysFraction(String done, String expectedText, num expected) {
    String _temp0 = intl.Intl.pluralLogic(
      expected,
      locale: localeName,
      other: 'دن',
      one: 'دن',
    );
    return '$done/$expectedText $_temp0';
  }

  @override
  String get statsCurrentStreak => 'موجودہ سلسلہ';

  @override
  String get statsBestStreak => 'بہترین سلسلہ';

  @override
  String get statsTotalDays => 'کل دن';

  @override
  String get statsConsistency => 'استقامت';

  @override
  String get statsLast5Weeks => 'گزشتہ ۵ ہفتے';

  @override
  String get statsDailyBreakdown => 'روزانہ تفصیل';

  @override
  String get statsCompletionRate => 'تکمیل کی شرح';

  @override
  String get statsAmountPerDay => 'روزانہ مقدار';

  @override
  String statsCountTotal(String count) {
    return 'کل $count';
  }

  @override
  String statsCountAvg(String amount) {
    return 'اوسط $amount روزانہ';
  }

  @override
  String statsCountBest(String count, String day) {
    return 'بہترین $count – $day';
  }

  @override
  String get statsFilterTime => 'وقت';

  @override
  String get statsFilterCategory => 'زمرہ';

  @override
  String get statsFilterAmal => 'عمل';

  @override
  String get statsStreaks => 'سلسلے';

  @override
  String get statsSelectDateRange => 'تاریخ کی مدت منتخب کریں';

  @override
  String get historyTitle => 'تاریخچہ';

  @override
  String get jumpToDate => 'تاریخ پر جائیں';

  @override
  String historyEmptyDay(String date) {
    return '$date کو کوئی عمل ریکارڈ نہیں ہوا';
  }

  @override
  String get streakUnitD => 'د';

  @override
  String get streakUnitW => 'ہ';

  @override
  String get streakUnitM => 'م';

  @override
  String get mondayShort => 'پیر';

  @override
  String get tuesdayShort => 'منگل';

  @override
  String get wednesdayShort => 'بدھ';

  @override
  String get thursdayShort => 'جمعرات';

  @override
  String get fridayShort => 'جمعہ';

  @override
  String get saturdayShort => 'ہفتہ';

  @override
  String get sundayShort => 'اتوار';

  @override
  String get mondayFull => 'پیر';

  @override
  String get tuesdayFull => 'منگل';

  @override
  String get wednesdayFull => 'بدھ';

  @override
  String get thursdayFull => 'جمعرات';

  @override
  String get fridayFull => 'جمعہ';

  @override
  String get saturdayFull => 'ہفتہ';

  @override
  String get sundayFull => 'اتوار';

  @override
  String get hadith0 =>
      '\"اللہ کے نزدیک سب سے محبوب عمل وہ ہے جو مسلسل کیا جائے، چاہے تھوڑا ہی ہو۔\"\n— بخاری و مسلم';

  @override
  String get hadith2 =>
      '\"جب ابن آدم فوت ہو جاتا ہے تو اس کے اعمال منقطع ہو جاتے ہیں سوائے تین کے: صدقہ جاریہ، علم نافع، یا نیک اولاد جو اس کے لیے دعا کرے۔\"\n— مسلم';

  @override
  String get hadith3 =>
      '\"جس نے دو ٹھنڈی نمازیں (فجر اور عصر) پڑھیں وہ جنت میں داخل ہو گا۔\"\n— بخاری';

  @override
  String get hadith4 =>
      '\"اللہ تمہاری صورتوں اور مالوں کو نہیں دیکھتا بلکہ تمہارے دلوں اور اعمال کو دیکھتا ہے۔\"\n— مسلم';

  @override
  String get hadith6 =>
      '\"آسانی کرو، سختی نہ کرو؛ خوشخبری سناؤ، نفرت نہ دلاؤ۔\"\n— بخاری';

  @override
  String get hadith7 =>
      '\"جو شخص علم کی تلاش میں راستہ چلے، اللہ اس کے لیے جنت کا راستہ آسان کر دیتا ہے۔\"\n— مسلم';

  @override
  String get hadith8 => '\"صدقہ مال کو کم نہیں کرتا۔\"\n— مسلم';

  @override
  String get hadith9 =>
      '\"طاقتور مومن اللہ کے نزدیک کمزور مومن سے بہتر اور زیادہ محبوب ہے، جبکہ دونوں میں خیر ہے۔\"\n— مسلم';

  @override
  String get hadith10 =>
      '\"جو شخص دن میں سو بار \'سبحان اللہ وبحمدہ\' کہے، اس کے گناہ معاف کر دیے جائیں گے چاہے سمندر کی جھاگ جتنے ہوں۔\"\n— بخاری و مسلم';

  @override
  String get hadith12 =>
      '\"جو شخص ہر فرض نماز کے بعد آیۃ الکرسی پڑھے، جنت میں داخلے سے اسے صرف موت ہی روکتی ہے۔\"\n— نسائی';

  @override
  String get hadith13 => '\"اچھی بات صدقہ ہے۔\"\n— بخاری و مسلم';

  @override
  String get hadith14 =>
      '\"جو اللہ اور آخرت کے دن پر ایمان رکھتا ہے وہ اچھی بات کہے یا خاموش رہے۔\"\n— بخاری و مسلم';

  @override
  String get hadith15 =>
      '\"بیوہ اور مسکین کی دیکھ بھال کرنے والا اللہ کی راہ میں مجاہد کی طرح ہے۔\"\n— بخاری و مسلم';

  @override
  String get hadith16 => '\"اپنے بھائی کے سامنے مسکرانا صدقہ ہے۔\"\n— ترمذی';

  @override
  String get hadith17 =>
      '\"تم میں سب سے بہتر وہ ہے جو قرآن سیکھے اور سکھائے۔\"\n— بخاری';

  @override
  String get hadith18 =>
      '\"کسی نے اپنے ہاتھ کی کمائی سے بہتر کھانا نہیں کھایا۔\"\n— بخاری';

  @override
  String get hadith19 =>
      '\"اللہ نرمی فرمانے والا ہے اور ہر معاملے میں نرمی کو پسند کرتا ہے۔\"\n— بخاری و مسلم';

  @override
  String historyDayCompleted(String completed, String total) {
    return '$total میں سے $completed مکمل';
  }

  @override
  String get settingsSchedule => 'شیڈول';

  @override
  String get settingsAppearance => 'ظاہری شکل';

  @override
  String get settingsAboutTagline => 'آپ کا روزمرہ دینی ساتھی';

  @override
  String get settingsRolloverSub => 'نیا دن کب شروع ہوتا ہے';

  @override
  String get settingsAbout => 'ایپ کے بارے میں';

  @override
  String get settingsVersion => 'ورژن';

  @override
  String get settingsDeveloper => 'ڈیولپر';

  @override
  String get settingsSupport => 'مدد';

  @override
  String get settingsRate => 'ایپ کو ریٹ کریں';

  @override
  String get settingsContact => 'ہم سے رابطہ کریں';

  @override
  String get settingsReportBug => 'بگ کی اطلاع دیں';

  @override
  String get settingsRequestFeature => 'فیچر کی درخواست کریں';

  @override
  String settingsSupportFallback(String email) {
    return 'میل نہیں کھل سکی۔ براہ کرم $email پر ای میل کریں۔';
  }

  @override
  String mailFallbackBody(String email) {
    return 'آپ ہمیں $email پر ای میل کر سکتے ہیں۔';
  }

  @override
  String get mailFallbackCopy => 'پتہ کاپی کریں';

  @override
  String get mailFallbackCopied => 'کاپی ہو گیا';

  @override
  String get mailFallbackOpenApp => 'میل ایپ کھولیں';

  @override
  String get settingsPrivacyPolicy => 'رازداری کی پالیسی';

  @override
  String get settingsPrivacyOpenFailed => 'رازداری کی پالیسی نہیں کھل سکی۔';

  @override
  String get hadith20 =>
      '\"جو شخص ایمان اور ثواب کی نیت سے رمضان کے روزے رکھے، اس کے پچھلے گناہ معاف کر دیے جائیں گے۔\"\n— بخاری و مسلم';

  @override
  String get hadith22 =>
      '\"اذان اور اقامت کے درمیان کی دعا رد نہیں ہوتی۔\"\n— ابوداؤد';

  @override
  String get hadith23 =>
      '\"جس نے اللہ کے لیے مسجد بنائی، اللہ اس کے لیے جنت میں گھر بنائے گا۔\"\n— بخاری و مسلم';

  @override
  String get hadith24 =>
      '\"مردوں کی بہترین صفیں پہلی اور عورتوں کی بہترین صفیں آخری ہیں۔\"\n— مسلم';

  @override
  String get hadith25 => '\"روزہ جہنم کی آگ سے ڈھال ہے۔\"\n— نسائی';

  @override
  String get hadith26 =>
      '\"جو بارہ رکعت سنت پڑھے، اس کے لیے جنت میں گھر بنایا جائے گا۔\"\n— مسلم';

  @override
  String get hadith27 =>
      '\"قرآن کا ماہر معزز فرشتوں کے ساتھ ہوگا۔\"\n— بخاری و مسلم';

  @override
  String get hadith29 => '\"بہترین صدقہ پانی پلانا ہے۔\"\n— احمد';

  @override
  String get hadith30 =>
      '\"جو شخص کسی مومن سے ایک تکلیف دور کرے، اللہ قیامت کے دن اس سے ایک تکلیف دور فرمائے گا۔\"\n— مسلم';

  @override
  String get hadith32 => '\"حیا ایمان کا حصہ ہے۔\"\n— بخاری و مسلم';

  @override
  String get hadith34 =>
      '\"جو صبر کرے، اللہ اسے صبر عطا فرماتا ہے۔\"\n— بخاری و مسلم';

  @override
  String get hadith36 =>
      '\"تم میں سے کوئی اس وقت تک مومن نہیں ہو سکتا جب تک وہ اپنے بھائی کے لیے وہی پسند نہ کرے جو اپنے لیے کرتا ہے۔\"\n— بخاری و مسلم';

  @override
  String get hadith37 =>
      '\"بھوکوں کو کھانا کھلاؤ، بیماروں کی عیادت کرو اور قیدیوں کو آزاد کرو۔\"\n— بخاری';

  @override
  String get hadith38 =>
      '\"طاقتور وہ نہیں جو کشتی میں پچھاڑ دے، بلکہ طاقتور وہ ہے جو غصے کے وقت خود پر قابو رکھے۔\"\n— بخاری و مسلم';

  @override
  String get hadith40 =>
      '\"ہر نماز کے بعد تینتیس بار \'سبحان اللہ\'، \'الحمد للہ\' اور \'اللہ اکبر\' کہو۔\"\n— مسلم';

  @override
  String get hadith41 => '\"سب سے افضل ذکر لا الٰہ الا اللہ ہے۔\"\n— ترمذی';

  @override
  String get hadith42 =>
      '\"دو نعمتیں ہیں جن میں بہت سے لوگ خسارے میں ہیں: صحت اور فراغت۔\"\n— بخاری';

  @override
  String get hadith43 =>
      '\"پانچ چیزوں کو پانچ سے پہلے غنیمت جانو: جوانی کو بڑھاپے سے پہلے، صحت کو بیماری سے پہلے، مالداری کو غربت سے پہلے، فراغت کو مشغولیت سے پہلے اور زندگی کو موت سے پہلے۔\"\n— حاکم';

  @override
  String get hadith44 =>
      '\"جو شخص سورۃ الاخلاص دس بار پڑھے، اللہ اس کے لیے جنت میں ایک گھر بنائے گا۔\"\n— احمد';

  @override
  String get hadith45 =>
      '\"فرض نمازوں کے بعد سب سے افضل نماز رات کی نماز ہے۔\"\n— مسلم';

  @override
  String get hadith46 =>
      '\"صدقہ گناہوں کو اس طرح بجھا دیتا ہے جیسے پانی آگ کو بجھاتا ہے۔\"\n— ترمذی';

  @override
  String get hadith47 =>
      '\"صلہ رحمی کرنے والا وہ نہیں جو بدلہ دے، بلکہ وہ ہے جو قطع رحمی ہونے کے باوجود رشتے جوڑے۔\"\n— بخاری';

  @override
  String get hadith49 =>
      '\"جو شخص کھانا کھائے اور کہے: \'تمام تعریفیں اللہ کے لیے ہیں جس نے مجھے یہ کھلایا اور میری کسی طاقت و قوت کے بغیر مجھے عطا کیا\'، اس کے پچھلے گناہ معاف کر دیے جائیں گے۔\"\n— ترمذی';

  @override
  String get hadith53 =>
      '\"کسی بھی نیکی کو حقیر نہ سمجھو، چاہے وہ اپنے بھائی سے خندہ پیشانی سے ملنا ہی ہو۔\"\n— مسلم';

  @override
  String get hadith54 =>
      '\"تم میں سے بہترین وہ ہے جو اپنے گھر والوں کے لیے بہترین ہو۔\"\n— ترمذی';

  @override
  String get hadith55 =>
      '\"جو شخص رات کو سورۃ البقرہ کی آخری دو آیات پڑھے، وہ اس کے لیے کافی ہیں۔\"\n— بخاری و مسلم';

  @override
  String get hadith56 =>
      '\"دنیا متاع ہے، اور دنیا کی بہترین متاع نیک بیوی ہے۔\"\n— مسلم';

  @override
  String get hadith57 =>
      '\"تین دعائیں رد نہیں ہوتیں: روزے دار کی دعا، عادل حاکم کی دعا اور مظلوم کی دعا۔\"\n— ترمذی';

  @override
  String get hadith58 =>
      '\"جو مجھ پر ایک بار درود بھیجے، اللہ اس پر دس بار رحمت نازل فرماتا ہے۔\"\n— مسلم';

  @override
  String get hadith65 => '\"مومن مومن کا آئینہ ہے۔\"\n— ابوداؤد';

  @override
  String get hadith66 =>
      '\"سچائی نیکی کی طرف لے جاتی ہے اور نیکی جنت کی طرف لے جاتی ہے۔\"\n— بخاری و مسلم';

  @override
  String get hadith67 =>
      '\"امانت اس کو لوٹاؤ جس نے تمہیں امانت دی، اور جس نے تمہارے ساتھ خیانت کی اس سے خیانت نہ کرو۔\"\n— ابوداؤد و ترمذی';

  @override
  String get hadith68 =>
      '\"مسلمان کو جو بھی تھکان، بیماری، غم، دکھ، تکلیف یا پریشانی پہنچتی ہے، یہاں تک کہ ایک کانٹا بھی چبھ جائے، اللہ اس کے بدلے اس کے کچھ گناہ معاف فرما دیتا ہے۔\"\n— بخاری و مسلم';

  @override
  String get hadith69 =>
      '\"مسلمان کی اپنے بھائی کے لیے پیٹھ پیچھے کی گئی دعا ہمیشہ قبول ہوتی ہے۔\"\n— مسلم';

  @override
  String get hadith70 =>
      '\"جو شخص اللہ سے تین بار جنت مانگے، جنت کہتی ہے: اے اللہ! اسے جنت میں داخل فرما۔\"\n— ترمذی';

  @override
  String get hadith71 =>
      '\"رمضان کے بعد سب سے افضل روزہ اللہ کے مہینے محرم کا روزہ ہے۔\"\n— مسلم';

  @override
  String get hadith72 =>
      '\"جس نے حج کیا اور کوئی فحش بات یا گناہ نہ کیا، وہ ایسے لوٹتا ہے جیسے اس دن جب اس کی ماں نے اسے جنم دیا تھا۔\"\n— بخاری و مسلم';

  @override
  String get hadith73 =>
      '\"ایک عمرہ دوسرے عمرہ تک، درمیان کے گناہوں کا کفارہ ہے۔\"\n— بخاری و مسلم';

  @override
  String get hadith74 =>
      '\"نیکیوں کی طرف جلدی کرو اس سے پہلے کہ اندھیری رات کے ٹکڑوں جیسے فتنے آ جائیں۔\"\n— مسلم';

  @override
  String get hadith75 =>
      '\"فجر کی دو رکعتیں دنیا اور اس کی ہر چیز سے بہتر ہیں۔\"\n— مسلم';

  @override
  String get hadith77 =>
      '\"اگر تم اللہ پر اس طرح توکل کرو جیسا کہ توکل کا حق ہے، تو وہ تمہیں اسی طرح رزق دے گا جیسا کہ پرندوں کو دیتا ہے۔\"\n— ترمذی';

  @override
  String get hadith78 =>
      '\"جو شخص کسی بیمار کی عیادت کرتا ہے، وہ واپس آنے تک جنت کے میوے چنتا رہتا ہے۔\"\n— مسلم';

  @override
  String get hadith79 =>
      '\"سلام پھیلاؤ، کھانا کھلاؤ، اور رات کو نماز پڑھو جب لوگ سوئے ہوں — تم سلامتی سے جنت میں داخل ہو جاؤ گے۔\"\n— ترمذی';

  @override
  String get hadith80 =>
      '\"جو لوگوں کا شکر نہیں کرتا وہ اللہ کا شکر نہیں کرتا۔\"\n— ترمذی';

  @override
  String get hadith81 =>
      '\"رشک صرف دو شخصوں پر جائز ہے: ایک وہ جسے اللہ نے مال دیا اور وہ اسے حق کی راہ میں خرچ کرتا ہے، اور دوسرا وہ جسے اللہ نے حکمت دی اور وہ اس کے مطابق فیصلے کرتا ہے اور اسے سکھاتا ہے۔\"\n— بخاری و مسلم';

  @override
  String get hadith82 =>
      '\"انسان اپنے دوست کے دین پر ہوتا ہے، پس تم میں سے ہر ایک دیکھ لے کہ وہ کس سے دوستی کرتا ہے۔\"\n— ابوداؤد و ترمذی';

  @override
  String get hadith85 =>
      '\"جو شخص اللہ کی خاطر کوئی چیز چھوڑ دے، اللہ اسے اس سے بہتر چیز عطا فرمائے گا۔\"\n— احمد';

  @override
  String get hadith86 =>
      '\"جو شخص کسی مسلمان کے عیب چھپائے، اللہ قیامت کے دن اس کے عیب چھپائے گا۔\"\n— بخاری و مسلم';

  @override
  String get hadith87 =>
      '\"دنیا میں ایسے رہو جیسے تم اجنبی ہو یا مسافر۔\"\n— بخاری';

  @override
  String get hadith88 =>
      '\"جو شخص کسی تنگ دست پر آسانی کرے، اللہ دنیا اور آخرت میں اس پر آسانی فرمائے گا۔\"\n— مسلم';

  @override
  String get hadith89 => '\"اعمال کا دارومدار نیتوں پر ہے۔\"\n— بخاری و مسلم';

  @override
  String get hadith90 =>
      '\"بدگمانی سے بچو کیونکہ بدگمانی سب سے جھوٹی بات ہے۔\"\n— بخاری و مسلم';

  @override
  String get hadith93 =>
      '\"اکٹھے کھاؤ اور اللہ کا نام لو، تمہارے لیے اس میں برکت ہوگی۔\"\n— ابوداؤد';

  @override
  String get hadith94 =>
      '\"جب بھی کوئی قوم اللہ کا ذکر کرنے کے لیے بیٹھتی ہے تو فرشتے ان کو گھیر لیتے ہیں، رحمت ان کو ڈھانپ لیتی ہے اور سکینت ان پر نازل ہوتی ہے۔\"\n— مسلم';

  @override
  String get hadith95 =>
      '\"اللہ معاف کرنے والے بندے کی عزت ہی بڑھاتا ہے۔\"\n— مسلم';

  @override
  String get hadith96 =>
      '\"اپنی اونٹنی باندھو اور پھر اللہ پر توکل کرو۔\"\n— ترمذی';

  @override
  String get hadith97 =>
      '\"مومن کا معاملہ عجیب ہے — اس کا ہر معاملہ اس کے لیے خیر ہے۔\"\n— مسلم';

  @override
  String get hadith98 =>
      '\"مسلمان مسلمان کا بھائی ہے: وہ اس پر ظلم نہیں کرتا، نہ اسے چھوڑتا ہے، نہ اسے حقیر جانتا ہے۔\"\n— مسلم';

  @override
  String get delete => 'حذف کریں';

  @override
  String get remove => 'ہٹائیں';

  @override
  String get deleteAmalConfirmTitle => 'ٹریکنگ سے ہٹائیں؟';

  @override
  String deleteAmalConfirmBody(String title) {
    return '\"$title\" آپ کی فہرست سے چھپا دیا جائے گا۔ آپ کا تاریخچہ محفوظ رہے گا۔';
  }

  @override
  String get genericError => 'کچھ غلط ہو گیا۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get notificationChannelName => 'اعمال کی یاد دہانیاں';

  @override
  String get notificationChannelDescription =>
      'آپ کے ٹریک کیے گئے اعمال کی روزانہ یاد دہانیاں۔';

  @override
  String get invalidAmalId => 'عمل کی شناخت درست نہیں';

  @override
  String get tutorialSettingsRow => 'محاسبہ کیسے استعمال کریں';

  @override
  String get tutorialSkip => 'چھوڑیں';

  @override
  String get tutorialNext => 'اگلا';

  @override
  String get tutorialDone => 'ہو گیا';

  @override
  String get tutorialTapTitle => 'مکمل کرنے کے لیے دبائیں';

  @override
  String get tutorialTapBody =>
      'ایک بار دبانے سے عمل آج کے لیے مکمل ہو جاتا ہے۔ واپس لینے کے لیے دوبارہ دبائیں۔';

  @override
  String get tutorialEditTitle => 'ترمیم کے لیے دو بار دبائیں';

  @override
  String get tutorialEditBody =>
      'ترمیم کا فارم کھلتا ہے — نام بدلیں، یا یہ بدلیں کہ یہ کتنی بار دہرایا جائے۔';

  @override
  String get tutorialReorderTitle => 'ترتیب بدلنے کے لیے دبا کر رکھیں';

  @override
  String get tutorialReorderBody =>
      'قطار کو دبا کر رکھیں، پھر کھینچیں۔ آپ کی ترتیب محفوظ ہو جاتی ہے۔';

  @override
  String get tutorialRemoveTitle => 'ہٹانے کے لیے سوائپ کریں';

  @override
  String get tutorialRemoveBody =>
      'قطار کو ایک طرف سوائپ کر کے آج کے لیے چھپائیں، یا اس کی ٹریکنگ بند کریں۔';

  @override
  String get tutorialCountTitle => 'تکرار کی گنتی';

  @override
  String get tutorialCountBody =>
      'جن اعمال کا ہدف ایک سے زیادہ ہو، ہر تکرار کے لیے − اور + استعمال کریں۔';

  @override
  String get tutorialViewTitle => 'گروپ یا سادہ فہرست';

  @override
  String get tutorialViewBody =>
      'زمرے کے مطابق گروپ بندی اور ایک سادہ فہرست کے درمیان بدلیں۔';

  @override
  String get tutorialLibraryTitle => 'تیار اعمال شامل کریں';

  @override
  String get tutorialLibraryBody =>
      'اعمال کی لائبریری میں زمرہ وار اعمال دیکھیں، پھر آج کی فہرست میں شامل کرنے کے لیے + دبائیں۔';

  @override
  String get tutorialChallengeLogTitle => 'آج کا اندراج کرنے کے لیے دبائیں';

  @override
  String get tutorialChallengeLogBody =>
      'ایک بار دبانے سے آج کا دن درج ہو جاتا ہے۔ گنتی والے عزم میں ہر بار دبانے سے ایک قدم بڑھتا ہے۔';

  @override
  String get tutorialChallengeOpenTitle => 'کھولنے کے لیے دو بار دبائیں';

  @override
  String get tutorialChallengeOpenBody =>
      'عزم کھلتا ہے — ہر دن دیکھیں، چھوٹا ہوا دن درست کریں، یا اسے حذف کریں۔';

  @override
  String get tutorialChallengeDeleteBody =>
      'عزم حذف کرنے کے لیے کارڈ کو ایک طرف سوائپ کریں۔';

  @override
  String get tutorialChallengeAmountTitle => 'درست مقدار درج کرنا';

  @override
  String get tutorialChallengeAmountBody =>
      '− اور + سے کم زیادہ کریں، یا عدد پر دبا کر درست مقدار لکھیں۔';

  @override
  String get challengeOpenDetailsAction => 'عزم کی تفصیل کھولیں';

  @override
  String get challengesActive => 'جاری';

  @override
  String get challengesPast => 'سابقہ';

  @override
  String challengeJustFinished(int count, String title) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عزم ختم ہوئے — تازہ ترین: $title',
      one: 'عزم ختم ہوا — $title',
    );
    return '$_temp0';
  }

  @override
  String get challengeSectionEnded => 'ختم';

  @override
  String get challengesPastEmpty => 'ابھی کچھ ختم نہیں ہوا۔';

  @override
  String get challengesEmptyTitle => 'ابھی کوئی عزم نہیں';

  @override
  String get challengesEmptyBody =>
      'اپنے لیے ایک ہدف مقرر کریں — جیسے ۷ دن میں ۲۰ رکعت — اور یہاں اس کا حساب رکھیں۔';

  @override
  String get editChallenge => 'عزم میں ترمیم';

  @override
  String get deleteChallenge => 'عزم حذف کریں';

  @override
  String get deleteChallengeConfirm =>
      'کیا یہ عزم اور اس کی تمام درج شدہ پیش رفت حذف کر دی جائے؟';

  @override
  String get challengeShapeQuestion => 'یہ کس قسم کا عزم ہے؟';

  @override
  String get challengeShapeTotal => 'مجموعی ہدف';

  @override
  String get challengeShapeTotalBody =>
      '۱۰۰۰ درود، ۳۰ پارے۔ آپ مقدار درج کرتے ہیں اور وہ جمع ہوتی جاتی ہے۔';

  @override
  String get challengeShapeStreak => 'روزانہ کا سلسلہ';

  @override
  String get challengeShapeStreakBody =>
      'تہجد، باجماعت فجر۔ دن میں ایک نشان، مقدار سے فرق نہیں پڑتا۔';

  @override
  String get challengeTargetLabel => 'ہدف';

  @override
  String get challengeTargetRequired => 'صفر سے زیادہ ہدف درج کریں';

  @override
  String get challengeUnitLabel => 'اکائی (اختیاری)';

  @override
  String get challengeUnitHint => 'رکعت، صفحہ، مرتبہ';

  @override
  String get challengeOneTapAdds => 'ایک بار دبانے پر اضافہ';

  @override
  String get challengeHowManyDays => 'کتنے دن؟';

  @override
  String get challengeReachHowMuch => 'کتنا پورا کرنا ہے؟';

  @override
  String get challengeSpreadOver => 'مدت';

  @override
  String get challengeSpreadEveryDay => 'ہر دن';

  @override
  String get challengeSpreadLonger => 'زیادہ مدت';

  @override
  String get challengeByWhen => 'کب تک؟';

  @override
  String get challengeWindowDuration => 'مقررہ مدت میں';

  @override
  String get challengeByDate => 'مقررہ تاریخ تک';

  @override
  String challengePlanRange(String start, String end) {
    return '$start سے $end';
  }

  @override
  String challengePlanExact(String start, String end) {
    return '$start سے $end – روزانہ ایک، بلا ناغہ';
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
    return '$start سے $end – $window میں سے $target دن — $slack ناغے کی گنجائش';
  }

  @override
  String challengePlanRate(String start, String end, String rate) {
    return '$start سے $end – روزانہ تقریباً $rate';
  }

  @override
  String challengePlanOpen(String start) {
    return '$start سے آغاز – کوئی آخری تاریخ نہیں';
  }

  @override
  String challengeTooTight(
    String target,
    String window,
    num targetCount,
    num windowCount,
  ) {
    return '$target دن $window دن میں نہیں سما سکتے — سلسلے میں روزانہ ایک ہی دن گنا جاتا ہے۔';
  }

  @override
  String challengeDurationLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دن',
      one: 'ایک دن',
    );
    return '$_temp0';
  }

  @override
  String get challengeStartDate => 'آغاز';

  @override
  String get challengeEndDate => 'اختتام';

  @override
  String challengeProgressCount(String done, String target, String unit) {
    return '$target $unit میں سے $done';
  }

  @override
  String challengeProgressPlain(String done, String target) {
    return '$target میں سے $done';
  }

  @override
  String challengeProgressDays(String done, String target) {
    return '$target دن میں سے $done';
  }

  @override
  String challengeDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دن باقی',
      one: 'ایک دن باقی',
    );
    return '$_temp0';
  }

  @override
  String get challengeNoDeadline => 'کوئی آخری تاریخ نہیں';

  @override
  String challengeOnTrack(String rate) {
    return 'صحیح رفتار – روزانہ $rate';
  }

  @override
  String challengeBehind(String rate) {
    return 'پیچھے – روزانہ $rate درکار';
  }

  @override
  String challengeLastDay(String remaining) {
    return 'آخری دن – $remaining باقی';
  }

  @override
  String get challengeReached => 'ہدف مکمل';

  @override
  String get challengeCompleted => 'مکمل';

  @override
  String challengeEnded(String done, String target) {
    return 'ختم – $target میں سے $done';
  }

  @override
  String get challengeExpiredTitle => 'عزم ختم ہوا';

  @override
  String challengeExpiredBody(String title, String done, String target) {
    return '$title $target میں سے $done پر ختم ہوا۔';
  }

  @override
  String get challengeExtend => 'مدت بڑھائیں';

  @override
  String get challengeRestart => 'دوبارہ شروع کریں';

  @override
  String get challengeArchive => 'آرکائیو کریں';

  @override
  String get challengeDailyBreakdown => 'روزانہ ریکارڈ';

  @override
  String challengeNudgeBody(String title, String rate) {
    return '$title: وقت پر مکمل کرنے کے لیے روزانہ $rate۔';
  }

  @override
  String challengeLastDayBody(String title, String remaining) {
    return '$title: آخری دن – $remaining باقی۔';
  }

  @override
  String get challengeGroupGoal => 'آپ کا ہدف';

  @override
  String get challengeGroupShape => 'قسم';

  @override
  String get challengeGroupPlan => 'منصوبہ';

  @override
  String get challengeGroupReminders => 'یاد دہانیاں';

  @override
  String get challengePreview => 'پیش نظارہ';

  @override
  String get challengeTmplTahajjud => '۴۰ راتیں تہجد';

  @override
  String get challengeTmplSalawat => '۱۰۰۰ درود';

  @override
  String get challengeTmplKhatm => '۳۰ دن میں ختم قرآن';

  @override
  String get challengeTmplFajrJamaah => '۳۰ دن باجماعت فجر';

  @override
  String get challengeTmplSadaqah => '۳۰ دن صدقہ';

  @override
  String get challengeTmplJamaah40 => '۴۰ دن پانچوں نمازیں باجماعت';

  @override
  String get challengeTmplOnTime => '۳۰ دن پانچوں نمازیں وقت پر';

  @override
  String get challengeTmplRawatib => '۳۰ دن ۱۲ رکعت سنت';

  @override
  String get challengeTmplTaraweeh => 'رمضان کی ہر رات تراویح';

  @override
  String get challengeTmplLastTenQiyam => 'آخری عشرے میں قیام اللیل';

  @override
  String get challengeTmplIstighfar => '۳۰ دن استغفار';

  @override
  String get challengeTmplAdhkar => '۴۰ دن صبح و شام کے اذکار';

  @override
  String get challengeTmplLearnDuas => '۳۰ دعائیں سیکھنا';

  @override
  String get challengeTmplKhatmYear => 'ایک سال میں ختم قرآن';

  @override
  String get challengeTmplMulk => 'سورۃ الملک حفظ کرنا';

  @override
  String get challengeTmplJuzAmma => 'عم پارہ حفظ کرنا';

  @override
  String get challengeTmplQuran40 => 'قرآن کے ساتھ ۴۰ دن';

  @override
  String get challengeTmplRamadan => 'رمضان کے پورے روزے';

  @override
  String get challengeTmplShawwal => 'شوال کے چھ روزے';

  @override
  String get challengeTmplDhulHijjah => 'ذوالحجہ کے پہلے نو روزے';

  @override
  String get challengeTmplMakeUpFasts => 'قضا روزے رکھنا';

  @override
  String get challengeTmplLastTenSadaqah => 'آخری عشرے میں صدقہ';

  @override
  String get challengeTmplNawawi => 'اربعینِ نووی حفظ کرنا';

  @override
  String get challengeTmplNames99 => 'اللہ کے ۹۹ نام سیکھنا';

  @override
  String get challengeTmplBackbiting => '۳۰ دن غیبت سے پرہیز';

  @override
  String get challengeTmplMuhasaba => '۳۰ راتیں محاسبہ';

  @override
  String get challengeTmplCallParents => '۳۰ دن والدین کو فون کرنا';

  @override
  String get challengeUnitJuz => 'پارے';

  @override
  String get challengeUnitSalawat => 'درود';

  @override
  String get challengeUnitPages => 'صفحات';

  @override
  String get challengeUnitAyat => 'آیات';

  @override
  String get challengeUnitSurahs => 'سورت';

  @override
  String get challengeUnitDuas => 'دعا';

  @override
  String get challengeUnitHadith => 'احادیث';

  @override
  String get challengeUnitNames => 'نام';

  @override
  String get challengeLibraryTitle => 'عزائم کی لائبریری';

  @override
  String get challengeLibrarySearchHint => 'عزائم تلاش کریں';

  @override
  String challengeLibraryNoMatch(String query) {
    return '\"$query\" سے ملتا کوئی عزم نہیں ملا';
  }

  @override
  String challengeLibraryStarted(String date) {
    return 'شروع ہو گیا – $date کو ختم ہو گا';
  }

  @override
  String get challengeLibraryStartedNoDeadline =>
      'شروع ہو گیا – کوئی آخری تاریخ نہیں';

  @override
  String get challengeLibraryRunning => 'جاری';

  @override
  String challengeLibraryStartTooltip(String title) {
    return '$title شروع کریں';
  }

  @override
  String get challengeLibraryPickBanner => 'عزائم کی لائبریری سے چنیں';

  @override
  String challengeLibraryPickBannerSubtitle(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText تیار عزائم',
      one: '$countText تیار عزم',
    );
    return '$_temp0';
  }

  @override
  String get challengeLibraryFilledIn => 'عزائم کی لائبریری سے لیا گیا';

  @override
  String get challengesEmptyBrowse => 'عزائم کی لائبریری دیکھیں';

  @override
  String challengeLibraryDays(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText دن',
      one: 'ایک دن',
    );
    return '$_temp0';
  }

  @override
  String challengeLibraryAmount(String countText, String unit) {
    return '$countText $unit';
  }

  @override
  String challengeLibraryEveryDay(String days) {
    return '$days بلا ناغہ';
  }

  @override
  String challengeLibraryWithin(String goal, String days) {
    return '$days میں $goal';
  }

  @override
  String challengeLibraryNoDeadlineGoal(String goal) {
    return '$goal، کوئی آخری تاریخ نہیں';
  }

  @override
  String get listSeparator => ' – ';

  @override
  String get tierRafiq => 'رفیق';

  @override
  String get tierNasir => 'ناصر';

  @override
  String get tierMuhsin => 'محسن';

  @override
  String get tierAnsar => 'انصار';

  @override
  String get tierRafiqMeaning => '';

  @override
  String get tierNasirMeaning => '';

  @override
  String get tierMuhsinMeaning => '';

  @override
  String get tierAnsarMeaning => '';

  @override
  String get supportCardBody =>
      'مفت، نہ اشتہار نہ اکاؤنٹ۔ آپ چاہیں تو ہدیے کے ذریعے اس کی ترقی میں تعاون کر سکتے ہیں — رقم جتنی چاہیں، جب چاہیں۔';

  @override
  String get supportCta => 'محاسبہ کا ساتھ دیں';

  @override
  String get supportAgain => 'دوبارہ تعاون کریں';

  @override
  String get supporterThanks =>
      'جزاکم اللہ خیرًا — ان شاء اللہ محاسبہ مفت اور اشتہارات سے پاک رہے گا۔';

  @override
  String supporterSince(String tier, String month) {
    return '$month سے $tier';
  }

  @override
  String get supportPromptTitle => 'محاسبہ کا ساتھ دیں';

  @override
  String get supportPromptBody =>
      'محاسبہ مفت ہے، نہ اشتہار نہ اکاؤنٹ۔ آپ چاہیں تو ہدیے کے ذریعے اس کی ترقی میں تعاون کر سکتے ہیں — رقم جتنی چاہیں، جب چاہیں۔ ہر فیچر سب کے لیے کھلا ہے۔';

  @override
  String get supportPromptNow => 'ابھی تعاون کریں';

  @override
  String get supportPromptLater => 'بعد میں یاد دلائیں';

  @override
  String get supportPromptNever => 'دوبارہ نہ پوچھیں';

  @override
  String get tipSheetTitle => 'محاسبہ کا ساتھ دیں';

  @override
  String get tipSheetBody =>
      'ایک رقم منتخب کریں، جتنی بار چاہیں۔ یہ رقم ایپ کے اخراجات میں کام آتی ہے — ان شاء اللہ ایپ مفت اور اشتہارات سے پاک رہے گی۔ شکریے کے طور پر ترتیبات میں آپ کو معاون کے طور پر دکھایا جائے گا۔';

  @override
  String tipSheetSupporterLine(String tier) {
    return '$tier — جزاکم اللہ خیرًا۔';
  }

  @override
  String get tipSheetSupporterAgain => 'جب چاہیں دوبارہ تعاون کر سکتے ہیں۔';

  @override
  String tipSheetStoreNote(String store) {
    return 'ادائیگی $store کے ذریعے ہوتی ہے — آپ کی ادائیگی کی تفصیلات ہم کبھی نہیں دیکھتے۔';
  }

  @override
  String get tipSheetOtherWays =>
      'کوئی اور رقم دینا یا براہِ راست ہمیں ادائیگی کرنا چاہتے ہیں؟';

  @override
  String get tipSheetWriteToUs => 'ہمیں لکھیں';

  @override
  String get supportEmailBody =>
      'السلام علیکم،\n\nبراہِ راست محاسبہ کی ترقی میں تعاون مقصود ہے۔\n\nملک:\nرقم بھیجنے کا طریقہ:\nرقم (اختیاری):';

  @override
  String tipBusy(String store) {
    return '$store کھل رہا ہے…';
  }

  @override
  String get tipThanks =>
      'جزاکم اللہ خیرًا — اللہ تعالیٰ آپ کی طرف سے قبول فرمائے۔';

  @override
  String get tipDone => 'ہو گیا';

  @override
  String get tipFailed => 'خریداری مکمل نہیں ہو سکی۔ کوئی رقم نہیں کٹی۔';

  @override
  String tipPending(String store) {
    return 'آپ کی ادائیگی ابھی $store پر زیرِ التوا ہے — تصدیق ہوتے ہی آپ کا نشان شامل کر دیا جائے گا۔';
  }

  @override
  String get tipUnavailable => 'اس ڈیوائس پر فی الحال خریداری دستیاب نہیں۔';

  @override
  String get todaySupportTitle => 'آج کے تمام اعمال مکمل، الحمد للہ';

  @override
  String get todaySupportBody =>
      'محاسبہ ایپ مفت ہے اور اس میں کوئی اشتہار نہیں۔ اگر یہ آپ کے کام آتی ہے تو آپ ہدیے کے ذریعے اس کی ترقی میں تعاون کر سکتے ہیں۔';

  @override
  String get todaySupportNotNow => 'ابھی نہیں';

  @override
  String supportTotalAmals(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'محاسبہ میں $countText سے زیادہ اعمال درج ہو چکے ہیں',
    );
    return '$_temp0';
  }

  @override
  String supportTotalPeople(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText سے زیادہ لوگ محاسبہ استعمال کر رہے ہیں',
    );
    return '$_temp0';
  }

  @override
  String get optionSetJamaa => 'جماعت';

  @override
  String get optionJamaaAlone => 'تنہا';

  @override
  String get optionJamaaHome => 'گھر میں جماعت';

  @override
  String get optionJamaaMasjid => 'مسجد میں جماعت';

  @override
  String get optionSetOnTime => 'وقت کی پابندی';

  @override
  String get optionOnTimeOnTime => 'وقت پر';

  @override
  String get optionOnTimeLate => 'تاخیر سے';

  @override
  String get optionOnTimeQada => 'قضا';

  @override
  String get optionSetQuranSession => 'قرآن کی نشست';

  @override
  String get optionQuranRecited => 'تلاوت';

  @override
  String get optionQuranMemorised => 'حفظ';

  @override
  String get optionQuranMeaning => 'ترجمے کے ساتھ';

  @override
  String get optionQuranListened => 'سماعت';

  @override
  String get optionSetSadaqahType => 'صدقہ کی قسم';

  @override
  String get optionSadaqahMoney => 'رقم';

  @override
  String get optionSadaqahFood => 'کھانا';

  @override
  String get optionSadaqahTime => 'وقت';

  @override
  String get optionSadaqahOther => 'دیگر';

  @override
  String get optionSetIntensity => 'شدت';

  @override
  String get optionIntensityLight => 'ہلکا';

  @override
  String get optionIntensityModerate => 'درمیانہ';

  @override
  String get optionIntensityIntense => 'بھرپور';

  @override
  String get optionSetNewTitle => 'اختیارات کا نیا مجموعہ';

  @override
  String get optionSetEditTitle => 'اختیارات کے مجموعے میں ترمیم';

  @override
  String get optionSetNameLabel => 'مجموعے کا نام';

  @override
  String get optionSetNameHint => 'مثلاً جماعت';

  @override
  String get optionsLabel => 'اختیارات';

  @override
  String get optionAdd => 'اختیار شامل کریں';

  @override
  String optionHint(int index) {
    return 'اختیار $index';
  }

  @override
  String optionsMaxReached(int max) {
    return 'زیادہ سے زیادہ $max اختیارات۔';
  }

  @override
  String get optionSetPreviewLabel => 'پیش نظارہ — آج کی قطار';

  @override
  String optionSetKeptForHistory(String labels) {
    return 'تاریخچے کے لیے محفوظ: $labels';
  }

  @override
  String get optionSetDelete => 'مجموعہ حذف کریں';

  @override
  String get optionSetDeleteConfirm =>
      'اس مجموعے والے اعمال میں اختیارات دکھائی نہیں دیں گے۔ جو دن آپ پہلے درج کر چکے ہیں، ان کا انتخاب محفوظ رہے گا۔';

  @override
  String get optionSetNameRequired => 'مجموعے کا نام درج کریں';

  @override
  String get optionsMinRequired => 'کم از کم دو اختیارات شامل کریں';

  @override
  String get optionSetNameTooLong => 'مجموعے کا نام بہت طویل ہے';

  @override
  String optionTooLong(int index) {
    return 'اختیار $index بہت طویل ہے';
  }

  @override
  String get optionSetNone => 'کوئی نہیں';

  @override
  String get optionSetNew => 'نیا مجموعہ';

  @override
  String get requireChoiceLabel => 'انتخاب لازمی';

  @override
  String get requireChoiceHelp =>
      'جب تک اختیار منتخب نہ ہو، قطار مکمل نہیں ہوگی';

  @override
  String get requireChoicePickSetFirst => 'پہلے مجموعہ منتخب کریں';

  @override
  String get requireChoiceCountHelp =>
      'گنتی والے اعمال − اور + سے مکمل ہوتے ہیں';

  @override
  String get optionPreviewCaption =>
      'آپ ہر دن آج کی فہرست میں ان میں سے ایک چنیں گے:';

  @override
  String optionsUsedOf(int used, int max) {
    return '$max میں سے $used اختیارات استعمال ہوئے۔';
  }

  @override
  String get choiceNeeded => 'انتخاب درکار';

  @override
  String optionSelected(String label) {
    return '$label، منتخب';
  }

  @override
  String optionNotSelected(String label) {
    return '$label، غیر منتخب';
  }

  @override
  String optionBreakdownTitle(String set) {
    return 'اختیارات کی تفصیل — $set';
  }

  @override
  String optionBreakdownCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اُن $count تکمیلات کا تناسب جن میں انتخاب درج ہوا',
      one: 'اُس ایک تکمیل کا تناسب جس میں انتخاب درج ہوا',
    );
    return '$_temp0';
  }

  @override
  String optionNoChoiceRecorded(int none, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total مکمل دنوں',
      one: 'ایک مکمل دن',
    );
    return 'انتخاب درج نہیں — $_temp0 میں سے $none';
  }

  @override
  String get optionRemovedSuffix => 'ہٹایا گیا';

  @override
  String get optionAllAmals => 'سب';

  @override
  String optionScopedCaption(String amal, int count) {
    return '$amal – $count اندراج';
  }

  @override
  String get optionBreakdownSectionTitle => 'اختیارات کی تفصیل';

  @override
  String optionBreakdownSwipeHint(int count) {
    return '$count مجموعے – سوائپ کریں';
  }

  @override
  String get optionDetailEmpty =>
      'اس مجموعے کے لیے ابھی کوئی انتخاب درج نہیں ہوا۔';

  @override
  String get optionDetailTrendHeading => 'وقت کے ساتھ تبدیلی';

  @override
  String optionDetailTrendReadout(String option, String from, String to) {
    return 'پہلے اور آخری ہفتے کے درمیان $option کا تناسب $from سے $to ہو گیا۔';
  }

  @override
  String get optionDetailByAmalHeading => 'عمل کے لحاظ سے';

  @override
  String optionDetailByAmalReadout(
    String best,
    String bestShare,
    String worst,
    String worstShare,
  ) {
    return 'سب سے زیادہ: $best ($bestShare)؛ سب سے کم: $worst ($worstShare)۔';
  }

  @override
  String get optionDetailRecordsHeading => 'ریکارڈ';

  @override
  String get optionDetailLongestRun => 'طویل ترین سلسلہ';

  @override
  String get optionDetailBestWeek => 'بہترین ہفتہ';

  @override
  String get optionDetailCurrentRun => 'موجودہ سلسلہ';

  @override
  String get optionDetailRecordsCaption =>
      'گزشتہ ایک سال کی بنیاد پر؛ اوپر منتخب کردہ مدت سے قطع نظر۔';

  @override
  String get optionDetailRecentDaysHeading => 'حالیہ دن';

  @override
  String optionDetailRecentDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'گزشتہ $count دن',
      one: 'گزشتہ ایک دن',
    );
    return '$_temp0';
  }

  @override
  String get amalFivePrayers => 'پانچ وقت کی نماز';

  @override
  String get amalJumuah => 'نمازِ جمعہ';

  @override
  String get amalWitr => 'وتر';

  @override
  String get amalQada => 'قضا نمازیں';

  @override
  String get amalFajrSunnah => 'فجر کی سنتیں';

  @override
  String get amalDhuhrSunnah => 'ظہر کی سنتیں';

  @override
  String get amalAsrSunnah => 'عصر کی سنتیں';

  @override
  String get amalMaghribSunnah => 'مغرب کی سنتیں';

  @override
  String get amalIshaSunnah => 'عشاء کی سنتیں';

  @override
  String get amalRawatib => 'سنتِ مؤکدہ';

  @override
  String get amalSiwak => 'مسواک';

  @override
  String get amalWuduSleep => 'سونے سے پہلے وضو';

  @override
  String get amalFridayGhusl => 'جمعہ کا غسل';

  @override
  String get amalIshraq => 'نمازِ اشراق';

  @override
  String get amalWuduPrayer => 'تحیۃ الوضو';

  @override
  String get amalTahiyyah => 'تحیۃ المسجد';

  @override
  String get amalEarlyJumuah => 'جمعہ کے لیے جلدی جانا';

  @override
  String get amalAfterSalah => 'نماز کے بعد کے اذکار';

  @override
  String get amalAfterFajr => 'فجر کے بعد کے اذکار';

  @override
  String get amalAfterDhuhr => 'ظہر کے بعد کے اذکار';

  @override
  String get amalAfterAsr => 'عصر کے بعد کے اذکار';

  @override
  String get amalAfterMaghrib => 'مغرب کے بعد کے اذکار';

  @override
  String get amalAfterIsha => 'عشاء کے بعد کے اذکار';

  @override
  String get amalAyatKursi => 'آیت الکرسی';

  @override
  String get amalKursiFajr => 'فجر کے بعد آیت الکرسی';

  @override
  String get amalKursiDhuhr => 'ظہر کے بعد آیت الکرسی';

  @override
  String get amalKursiAsr => 'عصر کے بعد آیت الکرسی';

  @override
  String get amalKursiMaghrib => 'مغرب کے بعد آیت الکرسی';

  @override
  String get amalKursiIsha => 'عشاء کے بعد آیت الکرسی';

  @override
  String get amalSayyidIstighfar => 'سید الاستغفار';

  @override
  String get amalSalawat => 'درود شریف';

  @override
  String get amalSubhanallah => 'سبحان اللہ وبحمدہ';

  @override
  String get amalTahlil => 'لا الٰہ الا اللہ';

  @override
  String get amalBedtimeAdhkar => 'سونے کے اذکار';

  @override
  String get amalFridaySalawat => 'جمعہ کے دن درود';

  @override
  String get amalHawqala => 'لا حول ولا قوۃ الا باللہ';

  @override
  String get amalTasbihFatimah => 'تسبیح فاطمہ';

  @override
  String get amalWakingAdhkar => 'جاگنے کے اذکار';

  @override
  String get amalDuaAdhan => 'اذان کے بعد کی دعا';

  @override
  String get amalDuaIqamah => 'اذان اور اقامت کے درمیان دعا';

  @override
  String get amalDuaSujood => 'سجدے میں دعا';

  @override
  String get amalDuaParents => 'والدین کے لیے دعا';

  @override
  String get amalDuaOthers => 'دوسروں کے لیے دعا';

  @override
  String get amalFridayHour => 'جمعہ کی آخری گھڑی میں دعا';

  @override
  String get amalLastThird => 'رات کے آخری پہر میں دعا';

  @override
  String get amalMulk => 'سورۃ الملک';

  @override
  String get amalBaqarahEnd => 'سورۃ البقرہ کی آخری دو آیات';

  @override
  String get amalSajdah => 'سورۃ السجدہ';

  @override
  String get amalQuls => 'تینوں قل';

  @override
  String get amalYasin => 'سورۃ یٰس';

  @override
  String get amalWaqiah => 'سورۃ الواقعہ';

  @override
  String get amalHifz => 'حفظِ قرآن';

  @override
  String get amalMurajaah => 'حفظ کی دہرائی';

  @override
  String get amalTafsir => 'تفسیر';

  @override
  String get amalListenQuran => 'قرآن سننا';

  @override
  String get amalTeachQuran => 'قرآن پڑھانا';

  @override
  String get amalMonThu => 'پیر اور جمعرات کا روزہ';

  @override
  String get amalThreeDays => 'ہر مہینے تین روزے';

  @override
  String get amalDailySadaqah => 'روزانہ صدقہ';

  @override
  String get amalFeed => 'کسی کو کھانا کھلانا';

  @override
  String get amalHelpNeed => 'ضرورت مند کی مدد';

  @override
  String get amalOrphan => 'یتیم کی کفالت';

  @override
  String get amalGiveWater => 'پانی پلانا';

  @override
  String get amalLearnHadith => 'ایک حدیث یاد کرنا';

  @override
  String get amalReadBook => 'اسلامی کتاب کا مطالعہ';

  @override
  String get amalSeerah => 'سیرت کا مطالعہ';

  @override
  String get amalClass => 'درس میں شرکت';

  @override
  String get amalArabic => 'عربی سیکھنا';

  @override
  String get amalLearnDua => 'نئی دعا سیکھنا';

  @override
  String get amalShare => 'علم آگے پہنچانا';

  @override
  String get amalFiqh => 'فقہ کا مطالعہ';

  @override
  String get amalMuhasaba => 'رات کا محاسبہ';

  @override
  String get amalSpeakGood => 'اچھی بات کہنا یا خاموش رہنا';

  @override
  String get amalNoBackbiting => 'غیبت سے بچنا';

  @override
  String get amalAnger => 'غصے پر قابو';

  @override
  String get amalGaze => 'نگاہ نیچی رکھنا';

  @override
  String get amalTruthful => 'سچ بولنا';

  @override
  String get amalSmile => 'مسکرانا';

  @override
  String get amalSalam => 'سلام کو عام کرنا';

  @override
  String get amalForgive => 'دوسروں کو معاف کرنا';

  @override
  String get amalGratitude => 'شکر گزاری';

  @override
  String get amalVisitSick => 'بیمار کی عیادت';

  @override
  String get amalNeighbours => 'پڑوسیوں سے حسن سلوک';

  @override
  String get amalRemoveHarm => 'راستے سے تکلیف دہ چیز ہٹانا';

  @override
  String get amalParents => 'والدین سے حسن سلوک';

  @override
  String get amalFamilyTies => 'صلہ رحمی';

  @override
  String get amalHelpHome => 'گھر کے کاموں میں ہاتھ بٹانا';

  @override
  String get amalTeachChildren => 'بچوں کو دین سکھانا';

  @override
  String get amalSpouse => 'شریکِ حیات سے حسن سلوک';

  @override
  String get categoryDua => 'دعا';

  @override
  String get categoryFasting => 'روزہ';

  @override
  String get categoryKnowledge => 'علم';

  @override
  String get categoryCharacter => 'اخلاق';

  @override
  String get categoryFamily => 'خاندان';

  @override
  String get libraryTitle => 'اعمال کی لائبریری';

  @override
  String get librarySearchHint => 'اعمال تلاش کریں';

  @override
  String get libraryAll => 'سب';

  @override
  String get libraryAdded => 'آج کی فہرست میں شامل ہو گیا';

  @override
  String libraryAddedShowsOn(String days) {
    return 'شامل ہو گیا – $days کو نظر آئے گا';
  }

  @override
  String libraryNoMatch(String query) {
    return '\"$query\" سے ملتا کوئی عمل نہیں ملا';
  }

  @override
  String libraryCreateNamed(String query) {
    return '\"$query\" بنائیں';
  }

  @override
  String get libraryPickBanner => 'اعمال کی لائبریری سے چنیں';

  @override
  String libraryPickBannerSubtitle(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText تیار اعمال',
      one: '$countText تیار عمل',
    );
    return '$_temp0';
  }

  @override
  String get libraryFilledIn => 'اعمال کی لائبریری سے لیا گیا';

  @override
  String get libraryChange => 'تبدیل کریں';

  @override
  String get libraryEditAction => 'ترمیم';

  @override
  String libraryWeeklyAny(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ہفتے میں $countText دن',
      one: 'ہفتے میں ایک بار',
    );
    return '$_temp0';
  }

  @override
  String libraryMonthlyAny(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مہینے میں $countText دن',
      one: 'مہینے میں ایک بار',
    );
    return '$_temp0';
  }

  @override
  String libraryTimes(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText بار',
    );
    return '$_temp0';
  }

  @override
  String get libraryAnyAmount => 'کوئی بھی تعداد';

  @override
  String libraryAddTooltip(String title) {
    return '$title شامل کریں';
  }

  @override
  String get libraryOnList => 'آپ کی فہرست میں ہے';

  @override
  String get todayEmptyBrowse => 'اعمال کی لائبریری دیکھیں';

  @override
  String get settingsBackup => 'بیک اپ';

  @override
  String get backupExport => 'بیک اپ لیں';

  @override
  String get backupExportSubtitle => 'اپنے سارے ڈیٹا کی ایک کاپی محفوظ کریں';

  @override
  String get backupRestore => 'بیک اپ سے بحال کریں';

  @override
  String get backupRestoreSubtitle => 'اس ڈیوائس کا ڈیٹا کسی بیک اپ سے بدل دیں';

  @override
  String get backupRestoreConfirmTitle => 'یہ بیک اپ بحال کریں؟';

  @override
  String get backupRestoreConfirmBody =>
      'اس ڈیوائس پر محاسبہ کا سارا ڈیٹا بیک اپ سے بدل جائے گا۔ اسے واپس نہیں کیا جا سکے گا۔';

  @override
  String get backupRestoreConfirmAction => 'بحال کریں';

  @override
  String get backupRestored => 'بیک اپ بحال ہو گیا';

  @override
  String get backupNotABackup => 'یہ فائل محاسبہ کا بیک اپ نہیں ہے۔';

  @override
  String get backupNewerVersion =>
      'یہ بیک اپ محاسبہ کے نئے ورژن سے بنایا گیا ہے۔ ایپ اپ ڈیٹ کریں، پھر دوبارہ کوشش کریں۔';

  @override
  String get backupRestoreFailed =>
      'بیک اپ بحال نہیں ہو سکا۔ آپ کا ڈیٹا جوں کا توں ہے۔';

  @override
  String get challengeOutOfDays => 'باقی دن کافی نہیں';

  @override
  String get excusedDays => 'عذر کے دن';

  @override
  String get excusedReasonPeriod => 'حیض';

  @override
  String get excusedReasonPostpartum => 'نفاس';

  @override
  String get excusedReasonIllness => 'بیماری';

  @override
  String get excusedReasonTravel => 'سفر';

  @override
  String get excusedReasonPregnancy => 'حمل اور رضاعت';

  @override
  String get excusedMenuStart => 'عذر کے دن شروع کریں';

  @override
  String get excusedMenuEnd => 'عذر کے دن ختم کریں';

  @override
  String get excusedMenuSettings => 'عذر کے دنوں کی ترتیبات';

  @override
  String excusedBannerTitle(String day) {
    return 'عذر کے دن – دن $day';
  }

  @override
  String excusedBannerSince(String date) {
    return '$date سے';
  }

  @override
  String get excusedBannerSinceToday => 'آج سے';

  @override
  String excusedPausedToday(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'آج $countText اعمال موقوف',
      one: 'آج $countText عمل موقوف',
    );
    return '$_temp0';
  }

  @override
  String get excusedPrayersStayOn => 'نمازیں جاری';

  @override
  String get excusedEnd => 'ختم کریں';

  @override
  String get excusedPausedGroup => 'موقوف';

  @override
  String excusedCounted(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText شمار ہوئے',
      one: '$countText شمار ہوا',
    );
    return '$_temp0';
  }

  @override
  String get excusedShowLess => 'کم دکھائیں';

  @override
  String get excusedRowHint =>
      'عذر کی وجہ سے موقوف ہے۔ اگر آپ نے یہ کر لیا ہے تو \"کر لیا\" دبائیں۔';

  @override
  String get excusedRowHintPartial =>
      'عذر کی وجہ سے موقوف ہے۔ اگر آپ نے مزید کیا ہے تو \"+\" دبائیں۔';

  @override
  String get excusedDidIt => 'کر لیا';

  @override
  String get excusedCountItToday => 'آج کے لیے شمار کریں؟';

  @override
  String get excusedCountItDay => 'اس دن کے لیے شمار کریں؟';

  @override
  String get excusedCountItBody =>
      'یہ عام دن کی طرح آپ کے سلسلے میں شامل ہوگا۔';

  @override
  String get excusedCountIt => 'شمار کریں';

  @override
  String get excusedNoLongerExcused => 'عذر ختم ہو گیا؟';

  @override
  String excusedCountedSnack(String amal) {
    return '$amal آج کے لیے شمار ہو گیا۔';
  }

  @override
  String get excusedCountedTag => 'شمار ہوا';

  @override
  String get excusedUndo => 'واپس لیں';

  @override
  String get excusedTodayOnly =>
      'عذر صرف آج کے لیے ہے، کل سے سب کچھ معمول کے مطابق ہوگا۔';

  @override
  String get excusedDayLine => 'عذر کا دن';

  @override
  String get excusedStartTitle => 'عذر کے دن شروع کریں';

  @override
  String get excusedHowItWorks => 'یہ کیسے کام کرتا ہے';

  @override
  String get excusedReason => 'وجہ';

  @override
  String get excusedNewReason => 'نئی وجہ';

  @override
  String get excusedFirstDay => 'عذر کا پہلا دن';

  @override
  String get excusedToday => 'آج';

  @override
  String get excusedYesterday => 'گزشتہ کل';

  @override
  String get excusedPickDate => 'تاریخ منتخب کریں';

  @override
  String get excusedSuggestedSetup => 'تجویز کردہ ترتیب';

  @override
  String get excusedSetupLastTime => 'پچھلی بار کی آپ کی ترتیب';

  @override
  String get excusedYourSetup => 'آپ کی ترتیب';

  @override
  String excusedAmalsPause(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText اعمال موقوف',
      one: '$countText عمل موقوف',
    );
    return '$_temp0';
  }

  @override
  String get excusedChange => 'تبدیل کریں';

  @override
  String get excusedChoose => 'منتخب کریں';

  @override
  String get excusedNothingPausesYet => 'ابھی کچھ موقوف نہیں';

  @override
  String get excusedChooseFirst =>
      'پہلے منتخب کریں کہ اس وجہ میں کیا موقوف ہو۔';

  @override
  String get excusedSavedForNextTime => 'اگلی بار کے لیے محفوظ ہو گیا۔';

  @override
  String get excusedStart => 'شروع کریں';

  @override
  String excusedOverlaps(String range) {
    return 'یہ تاریخیں $range کے عذر کے دنوں سے ٹکراتی ہیں۔';
  }

  @override
  String excusedStartedSnack(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText اعمال موقوف ہو گئے۔ آپ کے سلسلے انتظار کریں گے۔',
      one: '$countText عمل موقوف ہو گیا۔ آپ کے سلسلے انتظار کریں گے۔',
    );
    return '$_temp0';
  }

  @override
  String get excusedWhatPauses => 'کیا موقوف ہو';

  @override
  String get excusedDone => 'ہو گیا';

  @override
  String get excusedCategoryHeader => 'زمرہ';

  @override
  String get excusedPauseHeader => 'موقوف';

  @override
  String excusedStateAll(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تمام $countText موقوف',
    );
    return '$_temp0';
  }

  @override
  String excusedStateSome(num count, String countText, String totalText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$totalText میں سے $countText موقوف',
    );
    return '$_temp0';
  }

  @override
  String get excusedStateNone => 'کوئی موقوف نہیں';

  @override
  String excusedStateOne(String amal) {
    return '$amal موقوف';
  }

  @override
  String excusedAlwaysOn(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText ہمیشہ جاری',
    );
    return '$_temp0';
  }

  @override
  String get excusedChallenges => 'عزائم';

  @override
  String get excusedLockedSnack =>
      'پانچ وقت کی نماز صرف حیض اور نفاس میں موقوف ہوتی ہے۔';

  @override
  String get excusedNoteQuranPeriod =>
      'حیض کے دوران قرآن کی تلاوت کے بارے میں علما کی آرا مختلف ہیں۔ اپنے مسلک کی پیروی کریں۔';

  @override
  String get excusedNoteQuranPostpartum =>
      'نفاس کے دوران قرآن کی تلاوت کے بارے میں علما کی آرا مختلف ہیں۔ اپنے مسلک کی پیروی کریں۔';

  @override
  String get excusedNoteSalahIllness =>
      'پانچ وقت کی نماز جاری رہتی ہے۔ بیٹھ کر یا لیٹ کر پڑھی گئی نماز شمار ہوتی ہے۔';

  @override
  String get excusedNoteSalahTravel =>
      'پانچ وقت کی نماز جاری رہتی ہے۔ قصر کر کے پڑھی گئی نماز شمار ہوتی ہے۔';

  @override
  String get excusedNoteSunnahTravel =>
      'سفر میں بہت سے لوگ نفل نمازیں چھوڑ دیتے ہیں، سوائے فجر کی سنتوں اور وتر کے۔';

  @override
  String get excusedNoteSalahPregnancy =>
      'حمل اور رضاعت میں روزے کی رخصت ہے، نماز کی نہیں۔';

  @override
  String get excusedNoteSalahCustom =>
      'صرف حیض اور نفاس میں پانچ وقت کی نماز موقوف ہوتی ہے۔';

  @override
  String get excusedNew => 'نیا';

  @override
  String excusedNowDay(String day) {
    return 'ابھی عذر ہے – دن $day';
  }

  @override
  String get excusedNotNow => 'ابھی عذر کے دن نہیں';

  @override
  String get excusedNotNowBody =>
      'جب آپ کے عذر کے دن شروع ہوں تو یہاں سے یا آج ٹیب کے مینو سے شروع کریں۔ نیچے دیے گئے اعمال موقوف ہو جائیں گے اور کچھ بھی چھوٹا ہوا شمار نہیں ہوگا۔';

  @override
  String excusedSince(String date) {
    return '$date سے';
  }

  @override
  String excusedStartsOn(String date) {
    return '$date سے شروع';
  }

  @override
  String excusedPlannedSnack(String date) {
    return 'عذر کے دن $date سے شروع ہوں گے۔';
  }

  @override
  String get excusedResetToSuggested => 'تجویز کردہ ترتیب بحال کریں';

  @override
  String get excusedHide => 'شروع کرتے وقت چھپائیں';

  @override
  String get excusedShow => 'شروع کرتے وقت دکھائیں';

  @override
  String get excusedRename => 'نام بدلیں';

  @override
  String get excusedDeleteReason => 'وجہ حذف کریں';

  @override
  String get excusedEndFirst => 'پہلے عذر کے دن ختم کریں۔';

  @override
  String get excusedHidden => 'پوشیدہ';

  @override
  String get excusedHiddenLine =>
      'عذر کے دن شروع کرتے وقت یہ نظر نہیں آتی۔ دوبارہ دکھانے کے لیے مینو استعمال کریں۔';

  @override
  String excusedPauseForReason(num count, String countText, String reason) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$reason میں $countText اعمال موقوف ہوتے ہیں',
      one: '$reason میں $countText عمل موقوف ہوتا ہے',
    );
    return '$_temp0';
  }

  @override
  String excusedNothingForReason(String reason) {
    return '$reason میں ابھی کچھ موقوف نہیں ہوتا';
  }

  @override
  String get excusedSuggested => 'تجویز کردہ';

  @override
  String get excusedResetSnack => 'تجویز کردہ ترتیب بحال ہو گئی۔';

  @override
  String get excusedSavedAsYouGo =>
      'ساتھ ساتھ محفوظ ہوتا ہے اور اگلی بار استعمال ہوگا۔';

  @override
  String get excusedChoicesReplace =>
      'آپ کا انتخاب ہماری تجاویز کی جگہ لے لیتا ہے۔';

  @override
  String get excusedPast => 'گزشتہ عذر کے دن';

  @override
  String excusedPastSummary(num count, String countText, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText درج – تازہ ترین $range',
    );
    return '$_temp0';
  }

  @override
  String get excusedNoneYet => 'ابھی کوئی نہیں';

  @override
  String get excusedFooter => 'اطلاعات میں کبھی عذر کے دنوں کا ذکر نہیں ہوتا۔';

  @override
  String excusedAddedSnack(String name) {
    return '\"$name\" شامل ہو گئی۔ منتخب کریں کہ اس میں کیا موقوف ہو۔';
  }

  @override
  String excusedDeletedReasonSnack(String name) {
    return '\"$name\" حذف ہو گئی۔';
  }

  @override
  String get excusedRenameReason => 'وجہ کا نام بدلیں';

  @override
  String get excusedName => 'نام';

  @override
  String get excusedIcon => 'آئیکن';

  @override
  String get excusedMore => 'مزید';

  @override
  String get excusedCreate => 'بنائیں';

  @override
  String get excusedNameTaken => 'اس نام کی وجہ پہلے سے موجود ہے۔';

  @override
  String get excusedChooseIcon => 'آئیکن منتخب کریں';

  @override
  String get excusedIconsHealth => 'صحت';

  @override
  String get excusedIconsTravel => 'سفر';

  @override
  String get excusedIconsFamily => 'خاندان اور گھر';

  @override
  String get excusedIconsStudy => 'تعلیم اور کام';

  @override
  String get excusedIconsRest => 'آرام اور مزاج';

  @override
  String get excusedIconsWorship => 'عبادت';

  @override
  String get excusedIconsNature => 'فطرت';

  @override
  String get excusedEndTitle => 'عذر کے دن ختم کریں';

  @override
  String excusedEndSubtitle(String reason, String day, String date) {
    return '$reason – دن $day – $date سے';
  }

  @override
  String get excusedWhenEnded => 'عذر کب ختم ہوا؟';

  @override
  String get excusedWhichToday => 'آج کے کن اعمال میں عذر تھا؟';

  @override
  String get excusedWhichYesterday => 'گزشتہ کل کے کن اعمال میں عذر تھا؟';

  @override
  String excusedWhichOn(String date) {
    return '$date کو کن اعمال میں عذر تھا؟';
  }

  @override
  String get excusedEndNote =>
      'اگر عذر دن کے دوران ختم ہو تو کون سی نمازیں واجب ہیں، اس میں مسالک کا اختلاف ہے۔ اپنے مسلک کی پیروی کریں۔';

  @override
  String get excusedAllCountToday => 'آج سب کچھ معمول کے مطابق شمار ہوگا۔';

  @override
  String get excusedAllCountYesterday =>
      'گزشتہ کل سب کچھ معمول کے مطابق شمار ہوگا۔';

  @override
  String excusedAllCountOn(String date) {
    return '$date کو سب کچھ معمول کے مطابق شمار ہوگا۔';
  }

  @override
  String get excusedWontCount => 'چھوٹا ہوا شمار نہیں ہوگا:';

  @override
  String get excusedCountToday => 'آج معمول کے مطابق شمار ہوگا:';

  @override
  String get excusedCountYesterday => 'گزشتہ کل معمول کے مطابق شمار ہوگا:';

  @override
  String excusedCountOn(String date) {
    return '$date کو معمول کے مطابق شمار ہوگا:';
  }

  @override
  String get excusedNothingMissedToday =>
      'آج کا کچھ بھی چھوٹا ہوا شمار نہیں ہوگا۔';

  @override
  String get excusedNothingMissedYesterday =>
      'گزشتہ کل کا کچھ بھی چھوٹا ہوا شمار نہیں ہوگا۔';

  @override
  String excusedNothingMissedOn(String date) {
    return '$date کا کچھ بھی چھوٹا ہوا شمار نہیں ہوگا۔';
  }

  @override
  String get excusedTodayNormal => 'آج عام دن کی طرح شمار ہوگا۔';

  @override
  String get excusedDaysAfterNormal =>
      'اس کے بعد کے دن معمول کے مطابق شمار ہوں گے۔';

  @override
  String get excusedListSeparator => '، ';

  @override
  String excusedListAnd(String items, String last) {
    return '$items اور $last';
  }

  @override
  String excusedRamadanOffer(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'عذر کے $countText دن اس کے ہدف سے کم ہو گئے۔ آپ انہیں اپنے قضا روزوں میں شامل کر سکتے ہیں۔',
      one:
          'عذر کا $countText دن اس کے ہدف سے کم ہو گیا۔ آپ اسے اپنے قضا روزوں میں شامل کر سکتے ہیں۔',
    );
    return '$_temp0';
  }

  @override
  String excusedRamadanAdd(String countText, String title) {
    return '\"$title\" میں $countText شامل کریں';
  }

  @override
  String excusedRamadanAdded(String title) {
    return '\"$title\" میں شامل ہو گئے';
  }

  @override
  String get excusedEndedSnack =>
      'عذر کے دن ختم ہو گئے۔ آج سب کچھ معمول کے مطابق شمار ہوگا۔';

  @override
  String excusedEndedOneSnack(String amal) {
    return 'عذر کے دن ختم ہو گئے۔ $amal آج کے لیے موقوف رہے گا۔';
  }

  @override
  String excusedEndedManySnack(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عذر کے دن ختم ہو گئے۔ $countText اعمال آج کے لیے موقوف رہیں گے۔',
    );
    return '$_temp0';
  }

  @override
  String get excusedEndedEarlierSnack =>
      'عذر کے دن ختم ہو گئے۔ آج معمول کے مطابق شمار ہوگا۔';

  @override
  String get excusedPastEmpty => 'ابھی تک عذر کا کوئی دن درج نہیں۔';

  @override
  String excusedRangeNow(String start) {
    return '$start – اب تک';
  }

  @override
  String excusedDayCount(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText دن',
    );
    return '$_temp0';
  }

  @override
  String excusedDaysSoFar(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اب تک $countText دن',
    );
    return '$_temp0';
  }

  @override
  String get excusedAddDays => 'دن شامل کریں';

  @override
  String get excusedEditTitle => 'عذر کے دنوں میں ترمیم';

  @override
  String get excusedAddTitle => 'عذر کے دن شامل کریں';

  @override
  String get excusedFirstDayLabel => 'پہلا دن';

  @override
  String get excusedLastDayLabel => 'آخری دن';

  @override
  String get excusedStillGoing => 'ابھی جاری ہے';

  @override
  String get excusedEndNow => 'ابھی ختم کریں';

  @override
  String get excusedDelete => 'حذف کریں';

  @override
  String get excusedDeletedSnack => 'حذف ہو گیا۔';

  @override
  String get excusedSavedSnack => 'محفوظ ہو گیا۔';

  @override
  String get excusedPreviousDay => 'پچھلا دن';

  @override
  String get excusedNextDay => 'اگلا دن';

  @override
  String get excusedInfoTitle => 'عذر کے دن کیسے کام کرتے ہیں';

  @override
  String get excusedInfoIntro =>
      'جب آپ کو کچھ عبادات میں عذر ہو تو آپ کے اعمال موقوف ہو سکتے ہیں۔ موقوف دن نہ مکمل شمار ہوتے ہیں نہ چھوٹے ہوئے، اس لیے آپ کے سلسلے آپ کا انتظار کرتے ہیں۔';

  @override
  String get excusedInfo1Title => 'کب استعمال کریں';

  @override
  String get excusedInfo1Body =>
      'جب آپ کو کچھ عبادات میں عذر ہو: حیض کے دنوں میں، زچگی کے بعد، بیماری یا سفر میں، یا حمل اور رضاعت کے دوران۔';

  @override
  String get excusedInfo2Title => 'آغاز';

  @override
  String get excusedInfo2Body =>
      'آج ٹیب پر ⋮ دبائیں، پھر \"عذر کے دن شروع کریں\"، یا ترتیبات › عذر کے دن سے شروع کریں۔ وجہ اور پہلا دن منتخب کریں: آج، گزشتہ کل یا اس سے پہلے کی کوئی تاریخ۔ ایک وقت میں ایک ہی وجہ چلتی ہے۔ اگر دو وجوہات ہوں تو وہ منتخب کریں جس میں زیادہ اعمال موقوف ہوتے ہوں۔';

  @override
  String get excusedInfo3Title => 'عذر کے دوران';

  @override
  String get excusedInfo3Body =>
      'موقوف اعمال آج ٹیب میں سب سے نیچے ایک \"موقوف\" گروپ میں جمع ہو جاتے ہیں، اور ان کی یاد دہانیاں رک جاتی ہیں۔ باقی سب کچھ معمول کے مطابق چلتا ہے۔';

  @override
  String get excusedInfo4Title => 'اگر آپ موقوف عمل کر لیں';

  @override
  String get excusedInfo4Body =>
      '\"کر لیا\" دبائیں، پھر \"شمار کریں\"۔ یہ عام دن کی طرح شمار ہوگا اور آپ کا سلسلہ بڑھے گا۔';

  @override
  String get excusedInfo5Title => 'اختتام';

  @override
  String get excusedInfo5Body =>
      'آج ٹیب کے بینر پر \"ختم کریں\" دبائیں اور منتخب کریں کہ عذر کب ختم ہوا۔ اگر یہ دن کے دوران ختم ہوا ہو تو ان اعمال پر نشان لگائیں جن میں اس دن ابھی عذر تھا۔ باقی معمول کے مطابق شمار ہوں گے۔';

  @override
  String get excusedInfo6Title => 'کیا موقوف ہو';

  @override
  String get excusedInfo6Body =>
      'ہر وجہ کی اپنی فہرست ہوتی ہے جو اگلی بار کے لیے محفوظ رہتی ہے۔ ہماری تجویز: حیض اور نفاس میں نماز اور روزہ، بیماری اور سفر میں روزہ اور نمازِ جمعہ، اور حمل اور رضاعت میں روزہ۔ کوئی بھی فہرست ترتیبات › عذر کے دن میں بدلیں۔ پانچ وقت کی نماز صرف حیض اور نفاس میں موقوف ہوتی ہے۔ تبدیلی آپ کے گزشتہ عذر کے دنوں پر بھی لاگو ہوتی ہے۔';

  @override
  String get excusedInfo7Title => 'آپ کی اپنی وجوہات';

  @override
  String get excusedInfo7Body =>
      'وجوہات کی فہرست کے آخر سے اپنے نام اور آئیکن کے ساتھ نئی وجہ شامل کریں۔ جب تک آپ منتخب نہ کریں، اس میں کچھ موقوف نہیں ہوگا۔ جن وجوہات کی ضرورت نہ ہو، انہیں وجہ کے ساتھ والے ⋮ سے چھپا دیں۔';

  @override
  String get excusedInfo8Title => 'عزائم';

  @override
  String get excusedInfo8Body =>
      'موقوف عزم بھی انتظار کرتا ہے: عذر کے ہر دن کے بدلے اس کی آخری تاریخ ایک دن آگے بڑھ جاتی ہے۔ تاریخوں سے بندھے عزائم، جیسے رمضان، آگے نہیں بڑھ سکتے، اس لیے ان کا ہدف کم ہو جاتا ہے۔ رمضان کے چھوٹے ہوئے روزے آپ \"قضا روزے رکھنا\" میں شامل کر سکتے ہیں۔';

  @override
  String get excusedInfo9Title => 'گزشتہ عذر کے دن';

  @override
  String get excusedInfo9Body =>
      'انہیں ترتیبات › عذر کے دن › گزشتہ عذر کے دن میں دیکھیں، درست کریں یا شامل کریں۔';

  @override
  String get excusedInfo10Title => 'رازداری';

  @override
  String get excusedInfo10Body =>
      'محاسبہ آپ کے عذر کے دن کبھی کہیں نہیں بھیجتا۔ اطلاعات میں ان کا کبھی ذکر نہیں ہوتا، اور آج ٹیب کا بینر کبھی وجہ نہیں بتاتا۔ محاسبہ کے باقی ڈیٹا کی طرح یہ بھی ان بیک اپ میں شامل ہوتے ہیں جو آپ لیتے ہیں، اور آپ کے فون کے اپنے بیک اپ میں بھی۔';

  @override
  String get excusedInfo11Title => 'شرعی احکام کے بارے میں';

  @override
  String get excusedInfo11Body =>
      'محاسبہ شرعی احکام نہیں بتاتا۔ کچھ مسائل میں علما کی آرا مختلف ہیں، جیسے حیض کے دوران قرآن پڑھنا، یا عذر دن کے دوران ختم ہو تو کون سی نمازیں واجب ہیں۔ اپنے مسلک کی پیروی کریں، اور کسی قابلِ اعتماد عالم سے پوچھیں۔';

  @override
  String excusedNotCounted(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عذر کے $countText دن شمار نہیں ہوئے',
      one: 'عذر کا $countText دن شمار نہیں ہوا',
    );
    return '$_temp0';
  }

  @override
  String excusedWaited(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText دن انتظار کیا',
    );
    return '$_temp0';
  }

  @override
  String get excusedLegend => 'عذر';

  @override
  String get excusedChallengePill => 'موقوف – عذر';

  @override
  String excusedDaysAdded(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عذر کی وجہ سے +$countText دن',
    );
    return '$_temp0';
  }

  @override
  String excusedCameOff(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عذر کے $countText دن ہدف سے کم ہو گئے',
      one: 'عذر کا $countText دن ہدف سے کم ہو گیا',
    );
    return '$_temp0';
  }

  @override
  String get excusedTodayCounted => 'آج شمار ہوا';

  @override
  String get excusedPausesWhen => 'عذر میں موقوف';

  @override
  String get excusedNever => 'کبھی نہیں';
}
