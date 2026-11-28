// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Azerbaijani (`az`).
class AppLocalizationsAz extends AppLocalizations {
  AppLocalizationsAz([String locale = 'az']) : super(locale);

  @override
  String get repeatsOnDaysHint => 'Seçilmiş günlərdə təkrarlanır';

  @override
  String get newDayStarted => 'Yeni gün başladı';

  @override
  String get appTitle => 'Mühasibə';

  @override
  String get tabToday => 'Bu gün';

  @override
  String get tabStats => 'Statistika';

  @override
  String get tabHistory => 'Tarixçə';

  @override
  String get tabSettings => 'Ayarlar';

  @override
  String get tabChallenge => 'Hədəf';

  @override
  String get tabInsights => 'Statistika';

  @override
  String get insightsTitle => 'Statistika';

  @override
  String get insightsOverview => 'Ümumi baxış';

  @override
  String get insightsDaily => 'Günlük';

  @override
  String get insightsArchive => 'Arxiv';

  @override
  String get archivedEmpty =>
      'Burada hələ heç nə yoxdur. İzləmədən çıxardığınız əməllər burada qalır və onları geri qaytara bilərsiniz.';

  @override
  String archivedStoppedOn(String date) {
    return '$date tarixində çıxarıldı';
  }

  @override
  String get archivedRestore => 'Geri qaytar';

  @override
  String archivedRestored(String title) {
    return '\"$title\" siyahınıza qaytarıldı.';
  }

  @override
  String get newChallenge => 'Yeni hədəf';

  @override
  String get newAmal => 'Yeni əməl';

  @override
  String get editAmal => 'Əməli redaktə et';

  @override
  String get newAmalTitle => 'Yeni əməl';

  @override
  String get save => 'Saxla';

  @override
  String get cancel => 'Ləğv et';

  @override
  String get close => 'Bağla';

  @override
  String get ok => 'OK';

  @override
  String get clear => 'Təmizlə';

  @override
  String get titleLabel => 'Başlıq';

  @override
  String get titleRequired => 'Başlığı daxil edin';

  @override
  String get titleTooLong => 'Başlıq çox uzundur';

  @override
  String get frequencyLabel => 'Tezlik';

  @override
  String get frequencyDaily => 'Gündəlik';

  @override
  String get frequencyWeekly => 'Həftəlik';

  @override
  String get frequencyMonthly => 'Aylıq';

  @override
  String get categoryLabel => 'Kateqoriya';

  @override
  String get categoryOther => 'Digər';

  @override
  String get categorySalah => 'Namaz';

  @override
  String get categoryDhikr => 'Zikr';

  @override
  String get categoryQuran => 'Quran';

  @override
  String get categoryCharity => 'Sədəqə';

  @override
  String get categorySunnah => 'Sünnə';

  @override
  String get timesPerPeriod => 'Dövr ərzində neçə dəfə';

  @override
  String get custom => 'Fərdi';

  @override
  String get customTargetHint => 'məs. 50';

  @override
  String get targetAny => 'Sərbəst';

  @override
  String get targetAnyHelp =>
      'Hədəf yoxdur — istənilən miqdar tamamlanmış sayılır';

  @override
  String get dayOfWeek => 'Həftənin günü';

  @override
  String get anyDay => 'İstənilən';

  @override
  String get anyDayHint => 'İstənilən gün (bu gün göstərilir, sabah gizlənir)';

  @override
  String onlyDayHint(String day) {
    return 'Yalnız $day';
  }

  @override
  String get dateOfMonth => 'Ayın tarixi';

  @override
  String get repeatMode => 'Təkrar';

  @override
  String get onSetDays => 'Seçilmiş günlərdə';

  @override
  String get onSetDates => 'Seçilmiş tarixlərdə';

  @override
  String get anyDayMode => 'İstənilən gün';

  @override
  String get datesOfMonth => 'Tarixlər';

  @override
  String get daysPerWeekQuestion => 'Həftədə neçə gün?';

  @override
  String get daysPerMonthQuestion => 'Ayda neçə gün?';

  @override
  String get pickAtLeastOneDay => 'Ən azı bir gün seçin';

  @override
  String get pickAtLeastOneDate => 'Ən azı bir tarix seçin';

  @override
  String get previewDaily => 'Hər gün təkrarlanır';

  @override
  String previewWeeklyDays(String days) {
    return '$days günləri təkrarlanır';
  }

  @override
  String previewWeeklyAny(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün',
    );
    return 'Həftədə istənilən $_temp0 təkrarlanır';
  }

  @override
  String previewMonthlyDates(int count, String dates) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hər ayın $dates günlərində təkrarlanır',
      one: 'Hər ayın $dates günündə təkrarlanır',
    );
    return '$_temp0';
  }

  @override
  String previewMonthlyAny(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün',
    );
    return 'Ayda istənilən $_temp0 təkrarlanır';
  }

  @override
  String get anyDate => 'İstənilən';

  @override
  String get anyDateHint =>
      'İstənilən tarix (bu gün göstərilir, sabah gizlənir)';

  @override
  String onlyDateHint(String date) {
    return 'Yalnız $date tarixində';
  }

  @override
  String get startPreChecked => 'Əvvəlcədən işarələnsin';

  @override
  String get startPreCheckedSubtitle =>
      'Yeni dövr başlayanda bu əməl, siz işarəni götürənə qədər tamamlanmış sayılır.';

  @override
  String get reminder => 'Xatırlatma';

  @override
  String get reminderNone => 'Yoxdur';

  @override
  String reminderTime(String time) {
    return 'Xatırlatma: $time';
  }

  @override
  String get reminderPermissionWarning =>
      'Xatırlatma saxlanıldı, lakin bildirişlərə icazə verilməyib. Xəbərdarlıq almaq üçün onları sistem ayarlarında aktiv edin.';

  @override
  String get settingsReminders => 'Xatırlatmalar';

  @override
  String get dailyReminder => 'Gündəlik xatırlatma';

  @override
  String get dailyReminderSubtitle => 'Əməllərinizi qeyd etməyi xatırladır';

  @override
  String get dailyReminderTimeLabel => 'Xatırlatma saatı';

  @override
  String get dailyReminderBody =>
      'Bir dəqiqə ayırıb bugünkü əməllərinizi qeyd edin.';

  @override
  String get groupByCategory => 'Kateqoriyalara görə qruplaşdır';

  @override
  String get flatList => 'Sadə siyahı';

  @override
  String errorGeneric(String error) {
    return 'Xəta: $error';
  }

  @override
  String get todayEmptyHint =>
      'İlk əməlinizi əlavə etmək üçün + düyməsinə toxunun.';

  @override
  String get noteLabel => 'Qeyd';

  @override
  String get noteHint => 'məs. Məsciddə namaz qıldım';

  @override
  String get completed => 'tamamlandı';

  @override
  String get notCompleted => 'tamamlanmadı';

  @override
  String progressOf(String progress, String target) {
    return '$progress/$target tamamlandı';
  }

  @override
  String progressOpen(String count) {
    return '$count tamamlandı';
  }

  @override
  String get removeFromToday => 'Bu gündən çıxar';

  @override
  String get removeFromTodaySubtitle =>
      'Yalnız bu gün üçün gizlənir. Sabah geri qayıdır.';

  @override
  String get removeFromTracking => 'İzləmədən çıxar';

  @override
  String get removeFromTrackingSubtitle =>
      'Siyahınızdan həmişəlik çıxarılır. Tarixçə saxlanılır.';

  @override
  String get chooseIcon => 'Simvol seçin';

  @override
  String get iconNone => 'Yoxdur';

  @override
  String get recentlyUsed => 'Son istifadə olunanlar';

  @override
  String get emojiSectionGeneral => 'Ümumi';

  @override
  String get categoryNameHint => 'Ad';

  @override
  String get categoryNew => '+ Yeni';

  @override
  String get categoryNewSheetTitle => 'Yeni kateqoriya';

  @override
  String get categoryEditSheetTitle => 'Kateqoriyanı redaktə et';

  @override
  String get addAmal => 'Əməl əlavə et';

  @override
  String get customAmal => 'Fərdi əməl';

  @override
  String get amalTasbih => 'Təsbih 33x';

  @override
  String get amalIstighfar => 'İstiğfar';

  @override
  String get amalSurahKahf => 'Kəhf surəsi';

  @override
  String get amalSadaqah => 'Sədəqə';

  @override
  String get amalTahajjud => 'Təhəccüd';

  @override
  String get amalDuha => 'Zuha namazı';

  @override
  String get amalFajr => 'Sübh';

  @override
  String get amalDhuhr => 'Zöhr';

  @override
  String get amalAsr => 'Əsr';

  @override
  String get amalMaghrib => 'Məğrib';

  @override
  String get amalIsha => 'İşa';

  @override
  String get amalMorningAdhkar => 'Səhər zikrləri';

  @override
  String get amalEveningAdhkar => 'Axşam zikrləri';

  @override
  String get amalTilawah => 'Tilavət';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String settingsLoadError(String error) {
    return 'Ayarları yükləmək mümkün olmadı:\n$error';
  }

  @override
  String get sectionDayBoundary => 'Gün sərhədi';

  @override
  String get rolloverHour => 'Keçid saatı';

  @override
  String get rolloverAtMidnight => 'Gün gecəyarısı başa çatır.';

  @override
  String rolloverSubtitle(String time) {
    return 'Dünənki əməllər $time-dək redaktə oluna bilər.';
  }

  @override
  String get pickRolloverHour => 'Günün keçid saatını seçin';

  @override
  String get sectionWeekMonth => 'Həftə və ay';

  @override
  String get startOfWeek => 'Həftənin başlanğıcı';

  @override
  String get startOfMonth => 'Ayın başlanğıcı';

  @override
  String get startOfMonthClamped =>
      '28-dən sonrakı günlər qısa aylarda ayın son gününə uyğunlaşdırılır.';

  @override
  String get sectionAppearance => 'Görünüş';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Açıq';

  @override
  String get themeDark => 'Tünd';

  @override
  String get sectionLanguage => 'Dil';

  @override
  String get language => 'Dil';

  @override
  String get systemDefault => 'Sistem dili';

  @override
  String get aboutTitle => 'Mühasibə';

  @override
  String get aboutSubtitle =>
      'Şəxsi dini mühasibə gündəliyi. Bütün məlumatlar bu cihazda qalır.';

  @override
  String get statsTitle => 'Statistika';

  @override
  String statsLoadError(String error) {
    return 'Statistikanı yükləmək mümkün olmadı:\n$error';
  }

  @override
  String get perAmal => 'Hər əməl üçün';

  @override
  String get thisWeek => 'Bu həftə';

  @override
  String get thisMonth => 'Bu ay';

  @override
  String get totalCompletions => 'ümumi tamamlanma';

  @override
  String get streakCurrent => 'Cari';

  @override
  String get streakLongest => 'Ən uzun';

  @override
  String get ratioWeek => 'Həftə';

  @override
  String get ratioMonth => 'Ay';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'gün',
      one: 'gün',
    );
    return '$_temp0';
  }

  @override
  String streakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'həftə',
      one: 'həftə',
    );
    return '$_temp0';
  }

  @override
  String streakMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ay',
      one: 'ay',
    );
    return '$_temp0';
  }

  @override
  String get frequencyBadgeDaily => 'gündəlik';

  @override
  String get frequencyBadgeWeekly => 'həftəlik';

  @override
  String get frequencyBadgeMonthly => 'aylıq';

  @override
  String get statsEmpty =>
      'Hələ əməl yoxdur. İzləməyə başlamaq üçün «Bu gün» bölməsində əməl əlavə edin.';

  @override
  String get statsToday => 'Bu gün';

  @override
  String get statsThisWeek => 'Bu həftə';

  @override
  String get statsThisMonth => 'Bu ay';

  @override
  String get statsAllTime => 'Bütün dövr';

  @override
  String get statsCustomRange => 'Fərdi aralıq';

  @override
  String get statsAllCategories => 'Hamısı';

  @override
  String get statsAllAmals => 'Hamısı';

  @override
  String get statsCompleted => 'Tamamlandı';

  @override
  String get statsExpected => 'Gözlənilən';

  @override
  String get statsVsPrevious => 'Əvvəlkinə nisbətən';

  @override
  String get statsByCategory => 'Kateqoriyaya görə';

  @override
  String get statsPerAmal => 'Hər əməl üçün';

  @override
  String get statsTotalCaption => 'cəmi';

  @override
  String statsDaysFraction(String done, String expectedText, num expected) {
    String _temp0 = intl.Intl.pluralLogic(
      expected,
      locale: localeName,
      other: 'gün',
      one: 'gün',
    );
    return '$done/$expectedText $_temp0';
  }

  @override
  String get statsCurrentStreak => 'Cari seriya';

  @override
  String get statsBestStreak => 'Ən yaxşı seriya';

  @override
  String get statsTotalDays => 'Cəmi gün';

  @override
  String get statsConsistency => 'Ardıcıllıq';

  @override
  String get statsLast5Weeks => 'Son 5 həftə';

  @override
  String get statsDailyBreakdown => 'Günlük bölgü';

  @override
  String get statsCompletionRate => 'Tamamlanma faizi';

  @override
  String get statsAmountPerDay => 'Günlük miqdar';

  @override
  String statsCountTotal(String count) {
    return 'Cəmi $count';
  }

  @override
  String statsCountAvg(String amount) {
    return 'Gündə orta $amount';
  }

  @override
  String statsCountBest(String count, String day) {
    return 'Ən çox $count · $day';
  }

  @override
  String get statsFilterTime => 'Vaxt';

  @override
  String get statsFilterCategory => 'Kateqoriya';

  @override
  String get statsFilterAmal => 'Əməl';

  @override
  String get statsStreaks => 'Seriyalar';

  @override
  String get statsSelectDateRange => 'Tarix aralığını seçin';

  @override
  String get historyTitle => 'Tarixçə';

  @override
  String get jumpToDate => 'Tarixə keç';

  @override
  String historyEmptyDay(String date) {
    return '$date tarixində əməl izlənməyib';
  }

  @override
  String get streakUnitD => 'g';

  @override
  String get streakUnitW => 'h';

  @override
  String get streakUnitM => 'a';

  @override
  String get mondayShort => 'B.e';

  @override
  String get tuesdayShort => 'Ç.a';

  @override
  String get wednesdayShort => 'Ç';

  @override
  String get thursdayShort => 'C.a';

  @override
  String get fridayShort => 'C';

  @override
  String get saturdayShort => 'Ş';

  @override
  String get sundayShort => 'B';

  @override
  String get mondayFull => 'Bazar ertəsi';

  @override
  String get tuesdayFull => 'Çərşənbə axşamı';

  @override
  String get wednesdayFull => 'Çərşənbə';

  @override
  String get thursdayFull => 'Cümə axşamı';

  @override
  String get fridayFull => 'Cümə';

  @override
  String get saturdayFull => 'Şənbə';

  @override
  String get sundayFull => 'Bazar';

  @override
  String get hadith0 =>
      '\"Allahın ən sevdiyi əməllər az da olsa davamlı olanlardır.\"\n— Buxari və Müslim';

  @override
  String get hadith2 =>
      '\"Adəm övladı öldüyü zaman əməlləri üç şeydən başqa kəsilir: davamlı sədəqə, faydalı elm və ya onun üçün dua edən saleh övlad.\"\n— Müslim';

  @override
  String get hadith3 =>
      '\"Kim iki sərin namazı (sübh və əsr) qılarsa, cənnətə daxil olar.\"\n— Buxari';

  @override
  String get hadith4 =>
      '\"Allah sizin xarici görünüşünüzə və var-dövlətinizə baxmır, O sizin ürəklərinizə və əməllərinizə baxır.\"\n— Müslim';

  @override
  String get hadith6 =>
      '\"Asanlaşdırın, çətinləşdirməyin; müjdə verin, insanları uzaqlaşdırmayın.\"\n— Buxari';

  @override
  String get hadith7 =>
      '\"Kim elm axtarışı yoluna çıxarsa, Allah onun üçün cənnət yolunu asanlaşdırar.\"\n— Müslim';

  @override
  String get hadith8 => '\"Sədəqə malı azaltmaz.\"\n— Müslim';

  @override
  String get hadith9 =>
      '\"Güclü mömin Allah yanında zəif mömindən daha xeyirli və daha sevimlidir, hər ikisində də xeyir var.\"\n— Müslim';

  @override
  String get hadith10 =>
      '\"Kim gündə yüz dəfə \'Sübhanallahi və bihəmdihi\' desə, günahları dəniz köpüyü qədər olsa belə, bağışlanar.\"\n— Buxari və Müslim';

  @override
  String get hadith12 =>
      '\"Kim hər fərz namazdan sonra Ayətül-Kürsi oxusa, onu cənnətə girməkdən yalnız ölüm saxlayar.\"\n— Nəsai';

  @override
  String get hadith13 => '\"Gözəl söz sədəqədir.\"\n— Buxari və Müslim';

  @override
  String get hadith14 =>
      '\"Allaha və axirət gününə iman gətirən ya xeyir danışsın, ya da sussun.\"\n— Buxari və Müslim';

  @override
  String get hadith15 =>
      '\"Dul qadına və ya yoxsula baxan şəxs Allah yolunda cihad edən kimidir.\"\n— Buxari və Müslim';

  @override
  String get hadith16 =>
      '\"Qardaşının üzünə gülümsəmən sədəqədir.\"\n— Tirmizi';

  @override
  String get hadith17 =>
      '\"Sizin ən xeyirliniz Quranı öyrənən və öyrədəndir.\"\n— Buxari';

  @override
  String get hadith18 =>
      '\"Heç kəs öz əlinin zəhməti ilə qazandığından yaxşı yemək yeməmişdir.\"\n— Buxari';

  @override
  String get hadith19 =>
      '\"Allah mülayimdir və hər işdə mülayimliyi sevir.\"\n— Buxari və Müslim';

  @override
  String historyDayCompleted(String completed, String total) {
    return '$completed/$total tamamlandı';
  }

  @override
  String get settingsSchedule => 'Cədvəl';

  @override
  String get settingsAppearance => 'Görünüş';

  @override
  String get settingsAboutTagline => 'Gündəlik dini yoldaşınız';

  @override
  String get settingsRolloverSub => 'Yeni günün başlama vaxtı';

  @override
  String get settingsAbout => 'Haqqında';

  @override
  String get settingsVersion => 'Versiya';

  @override
  String get settingsDeveloper => 'Tərtibatçı';

  @override
  String get settingsSupport => 'Dəstək';

  @override
  String get settingsRate => 'Tətbiqi qiymətləndir';

  @override
  String get settingsContact => 'Bizimlə əlaqə';

  @override
  String get settingsReportBug => 'Xəta bildir';

  @override
  String get settingsRequestFeature => 'Funksiya təklif et';

  @override
  String settingsSupportFallback(String email) {
    return 'Poçt tətbiqi açılmadı. Zəhmət olmasa $email ünvanına yazın.';
  }

  @override
  String mailFallbackBody(String email) {
    return 'Bizə $email ünvanına yaza bilərsiniz.';
  }

  @override
  String get mailFallbackCopy => 'Ünvanı kopyala';

  @override
  String get mailFallbackCopied => 'Kopyalandı';

  @override
  String get mailFallbackOpenApp => 'Poçt tətbiqini aç';

  @override
  String get settingsPrivacyPolicy => 'Məxfilik siyasəti';

  @override
  String get settingsPrivacyOpenFailed => 'Məxfilik siyasəti açıla bilmədi.';

  @override
  String get hadith20 =>
      '\"Kim Ramazan orucunu iman və savab ümidi ilə tutarsa, keçmiş günahları bağışlanar.\"\n— Buxari və Müslim';

  @override
  String get hadith22 =>
      '\"Azan ilə iqamə arasındakı dua rədd edilməz.\"\n— Əbu Davud';

  @override
  String get hadith23 =>
      '\"Kim Allah üçün bir məscid tikərsə, Allah onun üçün cənnətdə bir ev tikər.\"\n— Buxari və Müslim';

  @override
  String get hadith24 =>
      '\"Kişilər üçün ən yaxşı cərgələr birinci cərgələr, qadınlar üçün ən yaxşı cərgələr isə son cərgələrdir.\"\n— Müslim';

  @override
  String get hadith25 => '\"Oruc cəhənnəm atəşindən bir qalxandır.\"\n— Nəsai';

  @override
  String get hadith26 =>
      '\"Kim on iki rükət sünnət namazı qılarsa, onun üçün cənnətdə bir ev tikilər.\"\n— Müslim';

  @override
  String get hadith27 =>
      '\"Quranı mahir oxuyan şəxs şərəfli mələklərlə birlikdə olar.\"\n— Buxari və Müslim';

  @override
  String get hadith29 => '\"Sədəqənin ən yaxşısı su içirməkdir.\"\n— Əhməd';

  @override
  String get hadith30 =>
      '\"Kim bir möminin bir çətinliyini aradan qaldırarsa, Allah da Qiyamət günü onun bir çətinliyini aradan qaldırar.\"\n— Müslim';

  @override
  String get hadith32 => '\"Həya imandandır.\"\n— Buxari və Müslim';

  @override
  String get hadith34 =>
      '\"Kim səbr edərsə, Allah ona səbr verər.\"\n— Buxari və Müslim';

  @override
  String get hadith36 =>
      '\"Heç biriniz özünə istədiyini qardaşına da istəmədikcə həqiqi mənada iman gətirmiş olmaz.\"\n— Buxari və Müslim';

  @override
  String get hadith37 =>
      '\"Acları doyurun, xəstələri ziyarət edin və əsirləri azad edin.\"\n— Buxari';

  @override
  String get hadith38 =>
      '\"Güclü insan güləşdə qalib gələn deyil, qəzəb anında özünə hakim olandır.\"\n— Buxari və Müslim';

  @override
  String get hadith40 =>
      '\"Hər namazdan sonra otuz üç dəfə \'Sübhanallah\', \'Əlhəmdulillah\' və \'Allahu Əkbər\' deyin.\"\n— Müslim';

  @override
  String get hadith41 =>
      '\"Ən yaxşı zikr \'La ilahə illəllah\'dır.\"\n— Tirmizi';

  @override
  String get hadith42 =>
      '\"İnsanların çoxunun israf etdiyi iki nemət var: sağlamlıq və boş vaxt.\"\n— Buxari';

  @override
  String get hadith43 =>
      '\"Beş şeydən əvvəl beş şeyi qənimət bilin: qocalıqdan əvvəl gəncliyi, xəstəlikdən əvvəl sağlamlığı, yoxsulluqdan əvvəl varlığı, məşğuliyyətdən əvvəl boş vaxtı və ölümdən əvvəl həyatı.\"\n— Hakim';

  @override
  String get hadith44 =>
      '\"Kim İxlas surəsini on dəfə oxuyarsa, Allah onun üçün cənnətdə bir ev tikər.\"\n— Əhməd';

  @override
  String get hadith45 =>
      '\"Fərz namazlardan sonra ən yaxşı namaz gecə namazıdır.\"\n— Müslim';

  @override
  String get hadith46 =>
      '\"Sədəqə suyun odu söndürdüyü kimi günahları söndürür.\"\n— Tirmizi';

  @override
  String get hadith47 =>
      '\"Qohumluq əlaqəsini saxlayan ona qarşılıq verən deyil, əlaqəsi kəsilsə belə onu davam etdirəndir.\"\n— Buxari';

  @override
  String get hadith49 =>
      '\"Kim yemək yeyib: \'Bu yeməyi mənə yedirdən və heç bir güc və qüvvətim olmadan bunu mənə nəsib edən Allaha həmd olsun\' deyərsə, keçmiş günahları bağışlanar.\"\n— Tirmizi';

  @override
  String get hadith53 =>
      '\"Heç bir yaxşılığı kiçik görmə, hətta qardaşını gülər üzlə qarşılamaq olsa belə.\"\n— Müslim';

  @override
  String get hadith54 =>
      '\"Sizin ən xeyirliniz ailəsinə ən yaxşı davrananınızdır.\"\n— Tirmizi';

  @override
  String get hadith55 =>
      '\"Kim gecə Bəqərə surəsinin son iki ayəsini oxusa, bu ona kifayət edər.\"\n— Buxari və Müslim';

  @override
  String get hadith56 =>
      '\"Dünya bir nemətdir, ən yaxşı neməti isə saleh qadındır.\"\n— Müslim';

  @override
  String get hadith57 =>
      '\"Üç dua geri qaytarılmaz: oruclunun duası, ədalətli hökmdarın duası və məzlumun duası.\"\n— Tirmizi';

  @override
  String get hadith58 =>
      '\"Kim mənə bir dəfə salavat göndərsə, Allah ona on dəfə rəhmət edər.\"\n— Müslim';

  @override
  String get hadith65 => '\"Mömin möminin güzgüsüdür.\"\n— Əbu Davud';

  @override
  String get hadith66 =>
      '\"Doğruluq yaxşılığa aparır, yaxşılıq isə cənnətə aparır.\"\n— Buxari və Müslim';

  @override
  String get hadith67 =>
      '\"Əmanəti sənə etibar edənə qaytar, sənə xəyanət edənə xəyanət etmə.\"\n— Əbu Davud və Tirmizi';

  @override
  String get hadith68 =>
      '\"Müsəlmana üz verən elə bir yorğunluq, xəstəlik, kədər, qəm, əziyyət və sıxıntı yoxdur ki, hətta batan bir tikan olsa belə, Allah bununla onun günahlarının bir qismini bağışlamasın.\"\n— Buxari və Müslim';

  @override
  String get hadith69 =>
      '\"Müsəlmanın qardaşı üçün onun yoxluğunda etdiyi dua həmişə qəbul olunar.\"\n— Müslim';

  @override
  String get hadith70 =>
      '\"Kim Allahdan üç dəfə cənnət istəsə, cənnət deyər: Allahım, onu cənnətə daxil et.\"\n— Tirmizi';

  @override
  String get hadith71 =>
      '\"Ramazandan sonra ən fəzilətli oruc Allahın ayı Məhərrəm orucudur.\"\n— Müslim';

  @override
  String get hadith72 =>
      '\"Kim həcc edib çirkin söz danışmasa və günah etməsə, anasının onu doğduğu gündəki kimi qayıdar.\"\n— Buxari və Müslim';

  @override
  String get hadith73 =>
      '\"Bir ümrə digər ümrəyə qədər aralarındakı günahların kəffarəsidir.\"\n— Buxari və Müslim';

  @override
  String get hadith74 =>
      '\"Qaranlıq gecənin parçaları kimi fitnələr gəlməzdən əvvəl xeyirli işlərə tələsin.\"\n— Müslim';

  @override
  String get hadith75 =>
      '\"Sübh namazının iki rükəti dünyadan və ondakı hər şeydən xeyirlidir.\"\n— Müslim';

  @override
  String get hadith77 =>
      '\"Əgər siz Allaha layiqincə təvəkkül etsəydiniz, O, quşlara ruzi verdiyi kimi sizə də ruzi verərdi.\"\n— Tirmizi';

  @override
  String get hadith78 =>
      '\"Kim xəstəni ziyarət etsə, qayıdana qədər cənnət bağındadır.\"\n— Müslim';

  @override
  String get hadith79 =>
      '\"Salamı yayın, yemək verin və insanlar yatarkən gecə namazı qılın — cənnətə salamatlıqla girərsiniz.\"\n— Tirmizi';

  @override
  String get hadith80 =>
      '\"İnsanlara təşəkkür etməyən Allaha da şükür etməz.\"\n— Tirmizi';

  @override
  String get hadith81 =>
      '\"Yalnız iki nəfərə qibtə etmək olar: Allahın mal verdiyi və onu haqq yolunda xərcləyən adama, bir də Allahın hikmət verdiyi və onunla hökm edib onu öyrədən adama.\"\n— Buxari və Müslim';

  @override
  String get hadith82 =>
      '\"İnsan dostunun dini üzərindədir, ona görə hər biriniz kiminlə dost olduğuna baxsın.\"\n— Əbu Davud və Tirmizi';

  @override
  String get hadith85 =>
      '\"Kim Allah xatirinə bir şeyi tərk edərsə, Allah ona ondan daha yaxşısını verər.\"\n— Əhməd';

  @override
  String get hadith86 =>
      '\"Kim müsəlmanın eybini gizlətsə, Allah Qiyamət günü onun eybini gizlədər.\"\n— Buxari və Müslim';

  @override
  String get hadith87 => '\"Dünyada qərib və ya yolçu kimi ol.\"\n— Buxari';

  @override
  String get hadith88 =>
      '\"Kim çətinlikdə olana asanlıq göstərsə, Allah da ona dünyada və axirətdə asanlıq göstərər.\"\n— Müslim';

  @override
  String get hadith89 =>
      '\"Əməllərin mükafatı niyyətlərə görədir.\"\n— Buxari və Müslim';

  @override
  String get hadith90 =>
      '\"Gümandan çəkinin, çünki güman sözlərin ən yalanıdır.\"\n— Buxari və Müslim';

  @override
  String get hadith93 =>
      '\"Birlikdə yeyin və Allahın adını çəkin, sizin üçün bərəkətli olacaq.\"\n— Əbu Davud';

  @override
  String get hadith94 =>
      '\"Hər hansı bir qövm Allahı zikr edərək otursa, mütləq mələklər onları əhatə edər, rəhmət onları bürüyər və sükunət onların üstünə enər.\"\n— Müslim';

  @override
  String get hadith95 =>
      '\"Allah bağışlayan qulun ancaq izzətini artırar.\"\n— Müslim';

  @override
  String get hadith96 =>
      '\"Dəvəni bağla, sonra Allaha təvəkkül et.\"\n— Tirmizi';

  @override
  String get hadith97 =>
      '\"Möminin işi heyrətamizdir — hər şey onun üçün xeyirdir.\"\n— Müslim';

  @override
  String get hadith98 =>
      '\"Müsəlman müsəlmanın qardaşıdır: ona zülm etməz, onu yardımsız qoymaz, ona xor baxmaz.\"\n— Müslim';

  @override
  String get delete => 'Sil';

  @override
  String get remove => 'Çıxar';

  @override
  String get deleteAmalConfirmTitle => 'İzləmədən çıxarılsın?';

  @override
  String deleteAmalConfirmBody(String title) {
    return '\"$title\" siyahınızdan gizlədiləcək. Tarixçəniz saxlanılacaq.';
  }

  @override
  String get genericError => 'Xəta baş verdi. Zəhmət olmasa yenidən cəhd edin.';

  @override
  String get notificationChannelName => 'Əməl xatırlatmaları';

  @override
  String get notificationChannelDescription =>
      'İzlədiyiniz əməllər üçün gündəlik xatırlatmalar.';

  @override
  String get invalidAmalId => 'Yanlış əməl identifikatoru';

  @override
  String get tutorialSettingsRow => 'Mühasibədən necə istifadə etməli';

  @override
  String get tutorialSkip => 'Keç';

  @override
  String get tutorialNext => 'İrəli';

  @override
  String get tutorialDone => 'Hazır';

  @override
  String get tutorialTapTitle => 'Tamamlamaq üçün toxunun';

  @override
  String get tutorialTapBody =>
      'Bir toxunuş əməli bu gün üçün tamamlanmış kimi işarələyir. Geri almaq üçün yenidən toxunun.';

  @override
  String get tutorialEditTitle => 'Redaktə üçün iki dəfə toxunun';

  @override
  String get tutorialEditBody =>
      'Redaktə formasını açır — adını və ya təkrarlanma tezliyini dəyişin.';

  @override
  String get tutorialReorderTitle => 'Sıralamaq üçün basıb saxlayın';

  @override
  String get tutorialReorderBody =>
      'Sətri basıb saxlayın, sonra sürükləyin. Sıralama yadda saxlanılır.';

  @override
  String get tutorialRemoveTitle => 'Silmək üçün sürüşdürün';

  @override
  String get tutorialRemoveBody =>
      'Sətri yana sürüşdürərək bu gün üçün gizlədin və ya izləməni dayandırın.';

  @override
  String get tutorialCountTitle => 'Təkrarların sayılması';

  @override
  String get tutorialCountBody =>
      'Hədəfi birdən çox olan əməllərdə hər təkrar üçün − və + düymələrindən istifadə edin.';

  @override
  String get tutorialViewTitle => 'Qruplaşdır və ya sadə siyahı';

  @override
  String get tutorialViewBody =>
      'Kateqoriyalara görə qruplaşdırma ilə vahid sadə siyahı arasında keçid edin.';

  @override
  String get tutorialLibraryTitle => 'Hazır əməllər əlavə edin';

  @override
  String get tutorialLibraryBody =>
      'Əməl kitabxanasını kateqoriyalar üzrə nəzərdən keçirin, sonra «Bu gün» siyahısına əlavə etmək üçün + düyməsinə toxunun.';

  @override
  String get tutorialChallengeLogTitle => 'Bu günü qeyd etmək üçün toxunun';

  @override
  String get tutorialChallengeLogBody =>
      'Bir toxunuş bu günü qeyd edir. Sayılan hədəfdə hər toxunuş bir addım əlavə edir.';

  @override
  String get tutorialChallengeOpenTitle => 'Açmaq üçün iki dəfə toxunun';

  @override
  String get tutorialChallengeOpenBody =>
      'Hədəfi açır — hər günü görün, buraxdığınız günü düzəldin və ya onu silin.';

  @override
  String get tutorialChallengeDeleteBody =>
      'Hədəfi silmək üçün kartı yana sürüşdürün.';

  @override
  String get tutorialChallengeAmountTitle => 'Dəqiq miqdarın qeydi';

  @override
  String get tutorialChallengeAmountBody =>
      'Addım-addım dəyişmək üçün − və + düymələrindən istifadə edin, ya da rəqəmə toxunub dəqiq miqdarı yazın.';

  @override
  String get challengeOpenDetailsAction => 'Hədəf təfərrüatlarını aç';

  @override
  String get challengesActive => 'Davam edən';

  @override
  String get challengesPast => 'Keçmiş';

  @override
  String challengeJustFinished(int count, String title) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hədəf bitdi — sonuncusu: $title',
      one: '$title bitdi',
    );
    return '$_temp0';
  }

  @override
  String get challengeSectionEnded => 'Bitdi';

  @override
  String get challengesPastEmpty => 'Hələ bitmiş hədəf yoxdur.';

  @override
  String get challengesEmptyTitle => 'Hələ hədəf yoxdur';

  @override
  String get challengesEmptyBody =>
      'Özünüz üçün bir hədəf qoyun — məsələn, 7 gündə 20 rükət — və onu burada izləyin.';

  @override
  String get editChallenge => 'Hədəfi redaktə et';

  @override
  String get deleteChallenge => 'Hədəfi sil';

  @override
  String get deleteChallengeConfirm =>
      'Bu hədəf və onun bütün qeydləri silinsin?';

  @override
  String get challengeShapeQuestion => 'Bu necə bir hədəfdir?';

  @override
  String get challengeShapeTotal => 'Çatmaq istədiyiniz say';

  @override
  String get challengeShapeTotalBody =>
      '1000 salavat, 30 cüz. Qeyd etdiyiniz miqdarlar toplanır.';

  @override
  String get challengeShapeStreak => 'Günbəgün seriya';

  @override
  String get challengeShapeStreakBody =>
      'Təhəccüd, camaatla sübh namazı. Gündə bir işarə, miqdarın fərqi yoxdur.';

  @override
  String get challengeTargetLabel => 'Hədəf sayı';

  @override
  String get challengeTargetRequired => 'Sıfırdan böyük hədəf daxil edin';

  @override
  String get challengeUnitLabel => 'Vahid (məcburi deyil)';

  @override
  String get challengeUnitHint => 'rükət, səhifə, dəfə';

  @override
  String get challengeOneTapAdds => 'Hər toxunuşda əlavə olunur';

  @override
  String get challengeHowManyDays => 'Neçə gün?';

  @override
  String get challengeReachHowMuch => 'Nə qədər toplamalı?';

  @override
  String get challengeSpreadOver => 'Müddət';

  @override
  String get challengeSpreadEveryDay => 'Hər gün';

  @override
  String get challengeSpreadLonger => 'Daha uzun müddət';

  @override
  String get challengeByWhen => 'Nə vaxta qədər?';

  @override
  String get challengeWindowDuration => 'Müddət ərzində';

  @override
  String get challengeByDate => 'Konkret tarixədək';

  @override
  String challengePlanRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String challengePlanExact(String start, String end) {
    return '$start – $end · gündə bir, hər gün';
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
    return '$start – $end · $target/$window gün — $slack gün buraxa bilərsiniz';
  }

  @override
  String challengePlanRate(String start, String end, String rate) {
    return '$start – $end · gündə təxminən $rate';
  }

  @override
  String challengePlanOpen(String start) {
    return '$start tarixində başlayır · müddətsiz';
  }

  @override
  String challengeTooTight(
    String target,
    String window,
    num targetCount,
    num windowCount,
  ) {
    return '$target gün $window günə sığmır — seriyada gündə yalnız bir dəfə sayılır.';
  }

  @override
  String challengeDurationLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün',
    );
    return '$_temp0';
  }

  @override
  String get challengeStartDate => 'Başlayır';

  @override
  String get challengeEndDate => 'Bitir';

  @override
  String challengeProgressCount(String done, String target, String unit) {
    return '$done/$target $unit';
  }

  @override
  String challengeProgressPlain(String done, String target) {
    return '$done/$target';
  }

  @override
  String challengeProgressDays(String done, String target) {
    return '$done/$target gün';
  }

  @override
  String challengeDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün qalıb',
    );
    return '$_temp0';
  }

  @override
  String get challengeNoDeadline => 'Müddətsiz';

  @override
  String challengeOnTrack(String rate) {
    return 'Plan üzrə · $rate/gün';
  }

  @override
  String challengeBehind(String rate) {
    return 'Geridə · gündə $rate lazımdır';
  }

  @override
  String challengeLastDay(String remaining) {
    return 'Son gün · $remaining qalıb';
  }

  @override
  String get challengeReached => 'Hədəfə çatıldı';

  @override
  String get challengeCompleted => 'Tamamlandı';

  @override
  String challengeEnded(String done, String target) {
    return 'Bitdi · $done/$target';
  }

  @override
  String get challengeExpiredTitle => 'Hədəf başa çatdı';

  @override
  String challengeExpiredBody(String title, String done, String target) {
    return '$title $done/$target ilə başa çatdı.';
  }

  @override
  String get challengeExtend => 'Uzat';

  @override
  String get challengeRestart => 'Yenidən başla';

  @override
  String get challengeArchive => 'Arxivləşdir';

  @override
  String get challengeDailyBreakdown => 'Günlər üzrə qeydlər';

  @override
  String challengeNudgeBody(String title, String rate) {
    return '$title: vaxtında bitirmək üçün gündə $rate lazımdır.';
  }

  @override
  String challengeLastDayBody(String title, String remaining) {
    return '$title: son gün — $remaining qalıb.';
  }

  @override
  String get challengeGroupGoal => 'Hədəf';

  @override
  String get challengeGroupShape => 'Növ';

  @override
  String get challengeGroupPlan => 'Plan';

  @override
  String get challengeGroupReminders => 'Xatırlatmalar';

  @override
  String get challengePreview => 'Önizləmə';

  @override
  String get challengeTmplTahajjud => '40 gecə təhəccüd';

  @override
  String get challengeTmplSalawat => '1000 salavat';

  @override
  String get challengeTmplKhatm => '30 gündə Quran xətmi';

  @override
  String get challengeTmplFajrJamaah => '30 gün camaatla sübh';

  @override
  String get challengeTmplSadaqah => '30 gün sədəqə';

  @override
  String get challengeTmplJamaah40 => '40 gün camaatla beş vaxt namaz';

  @override
  String get challengeTmplOnTime => '30 gün hər namaz vaxtında';

  @override
  String get challengeTmplRawatib => '30 gün 12 rükət sünnət';

  @override
  String get challengeTmplTaraweeh => 'Ramazanda hər gecə təravih';

  @override
  String get challengeTmplLastTenQiyam => 'Son on gecənin ehyası';

  @override
  String get challengeTmplIstighfar => '30 gün istiğfar';

  @override
  String get challengeTmplAdhkar => '40 gün səhər və axşam zikrləri';

  @override
  String get challengeTmplLearnDuas => '30 dua öyrənmək';

  @override
  String get challengeTmplKhatmYear => 'Bir ildə Quran xətmi';

  @override
  String get challengeTmplMulk => 'Mülk surəsini əzbərləmək';

  @override
  String get challengeTmplJuzAmma => 'Əmmə cüzünü əzbərləmək';

  @override
  String get challengeTmplQuran40 => 'Quranla 40 gün';

  @override
  String get challengeTmplRamadan => 'Ramazan boyu oruc';

  @override
  String get challengeTmplShawwal => 'Altı gün Şəvval orucu';

  @override
  String get challengeTmplDhulHijjah => 'Zilhiccənin ilk doqquz günü';

  @override
  String get challengeTmplMakeUpFasts => 'Qəza oruclarını tutmaq';

  @override
  String get challengeTmplLastTenSadaqah => 'Son on gecə sədəqə';

  @override
  String get challengeTmplNawawi => 'Nəvəvinin 40 hədisini əzbərləmək';

  @override
  String get challengeTmplNames99 => 'Allahın 99 adını öyrənmək';

  @override
  String get challengeTmplBackbiting => 'Qeybətsiz 30 gün';

  @override
  String get challengeTmplMuhasaba => '30 gecə mühasibə';

  @override
  String get challengeTmplCallParents => '30 gün valideynlərə zəng etmək';

  @override
  String get challengeUnitJuz => 'cüz';

  @override
  String get challengeUnitSalawat => 'salavat';

  @override
  String get challengeUnitPages => 'səhifə';

  @override
  String get challengeUnitAyat => 'ayə';

  @override
  String get challengeUnitSurahs => 'surə';

  @override
  String get challengeUnitDuas => 'dua';

  @override
  String get challengeUnitHadith => 'hədis';

  @override
  String get challengeUnitNames => 'ad';

  @override
  String get challengeLibraryTitle => 'Hədəf kitabxanası';

  @override
  String get challengeLibrarySearchHint => 'Hədəf axtarın';

  @override
  String challengeLibraryNoMatch(String query) {
    return '“$query” ilə uyğun hədəf yoxdur';
  }

  @override
  String challengeLibraryStarted(String date) {
    return 'Başlandı · son gün: $date';
  }

  @override
  String get challengeLibraryStartedNoDeadline => 'Başlandı · müddətsiz';

  @override
  String get challengeLibraryRunning => 'Davam edir';

  @override
  String challengeLibraryStartTooltip(String title) {
    return 'Başla: $title';
  }

  @override
  String get challengeLibraryPickBanner => 'Hədəf kitabxanasından seçin';

  @override
  String challengeLibraryPickBannerSubtitle(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText hazır hədəf',
      one: '$countText hazır hədəf',
    );
    return '$_temp0';
  }

  @override
  String get challengeLibraryFilledIn => 'Hədəf kitabxanasından dolduruldu';

  @override
  String get challengesEmptyBrowse => 'Hədəf kitabxanasına baxın';

  @override
  String challengeLibraryDays(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText gün',
    );
    return '$_temp0';
  }

  @override
  String challengeLibraryAmount(String countText, String unit) {
    return '$countText $unit';
  }

  @override
  String challengeLibraryEveryDay(String days) {
    return '$days ərzində hər gün';
  }

  @override
  String challengeLibraryWithin(String goal, String days) {
    return '$days ərzində $goal';
  }

  @override
  String challengeLibraryNoDeadlineGoal(String goal) {
    return '$goal, müddətsiz';
  }

  @override
  String get listSeparator => ' · ';

  @override
  String get tierRafiq => 'Rafiq';

  @override
  String get tierNasir => 'Nasir';

  @override
  String get tierMuhsin => 'Möhsün';

  @override
  String get tierAnsar => 'Ənsar';

  @override
  String get tierRafiqMeaning => 'yoldaş';

  @override
  String get tierNasirMeaning => 'dəstəkçi';

  @override
  String get tierMuhsinMeaning => 'xeyirxah';

  @override
  String get tierAnsarMeaning => 'köməkçi';

  @override
  String get supportCardBody =>
      'Pulsuzdur, reklamsızdır və hesab tələb etmir. İstəsəniz, töhfə ilə inkişafına dəstək ola bilərsiniz — istədiyiniz məbləğdə, istədiyiniz vaxt.';

  @override
  String get supportCta => 'Mühasibəyə dəstək ol';

  @override
  String get supportAgain => 'Yenidən dəstək ol';

  @override
  String get supporterThanks =>
      'Allah razı olsun — inşallah, Mühasibə pulsuz və reklamsız qalacaq.';

  @override
  String supporterSince(String tier, String month) {
    return '$month tarixindən bəri $tier';
  }

  @override
  String get supportPromptTitle => 'Mühasibəyə dəstək olun';

  @override
  String get supportPromptBody =>
      'Mühasibə pulsuzdur, reklamsızdır və hesab tələb etmir. İstəsəniz, töhfə ilə inkişafına dəstək ola bilərsiniz — istədiyiniz məbləğdə, istədiyiniz vaxt. Heç bir funksiya buna bağlı deyil.';

  @override
  String get supportPromptNow => 'İndi dəstək ol';

  @override
  String get supportPromptLater => 'Sonra xatırlat';

  @override
  String get supportPromptNever => 'Bir daha soruşma';

  @override
  String get tipSheetTitle => 'Mühasibəyə dəstək olun';

  @override
  String get tipSheetBody =>
      'Bir məbləğ seçin, istədiyiniz qədər tez-tez. Töhfələr tətbiqin saxlanmasına sərf olunur — inşallah, tətbiq pulsuz və reklamsız qalacaq. Təşəkkür olaraq Ayarlarda dəstəkçi kimi göstəriləcəksiniz.';

  @override
  String tipSheetSupporterLine(String tier) {
    return '$tier — Allah razı olsun.';
  }

  @override
  String get tipSheetSupporterAgain =>
      'İstədiyiniz vaxt yenidən dəstək ola bilərsiniz.';

  @override
  String tipSheetStoreNote(String store) {
    return 'Ödənişi $store həyata keçirir — ödəniş məlumatlarınızı biz heç vaxt görmürük.';
  }

  @override
  String get tipSheetOtherWays =>
      'Başqa məbləğdə töhfə vermək və ya birbaşa bizə ödəmək istəyirsiniz?';

  @override
  String get tipSheetWriteToUs => 'Bizə yazın';

  @override
  String get supportEmailBody =>
      'Əssəlamu əleykum,\n\nMühasibənin inkişafını birbaşa dəstəkləmək istəyirəm.\n\nÖlkə:\nGöndərmə üsulu:\nMəbləğ (məcburi deyil):';

  @override
  String tipBusy(String store) {
    return '$store açılır…';
  }

  @override
  String get tipThanks => 'Allah razı olsun — Allah sizdən qəbul etsin.';

  @override
  String get tipDone => 'Hazır';

  @override
  String get tipFailed => 'Ödəniş baş tutmadı. Heç bir məbləğ tutulmayıb.';

  @override
  String tipPending(String store) {
    return 'Töhfəniz $store tərəfində gözləmədədir — təsdiqlənən kimi nişanınız əlavə olunacaq.';
  }

  @override
  String get tipUnavailable => 'Hazırda bu cihazda alış mümkün deyil.';

  @override
  String get todaySupportTitle =>
      'Bugünkü əməllərin hamısı tamamlandı, əlhəmdulillah';

  @override
  String get todaySupportBody =>
      'Mühasibə pulsuz və reklamsızdır. Faydalı bilirsinizsə, töhfə ilə inkişafına dəstək ola bilərsiniz.';

  @override
  String get todaySupportNotNow => 'İndi yox';

  @override
  String supportTotalAmals(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mühasibə ilə $countText+ əməl qeyd olunub',
    );
    return '$_temp0';
  }

  @override
  String supportTotalPeople(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText+ nəfər istifadə edir',
    );
    return '$_temp0';
  }

  @override
  String get optionSetJamaa => 'Camaat';

  @override
  String get optionJamaaAlone => 'Tək';

  @override
  String get optionJamaaHome => 'Evdə camaatla';

  @override
  String get optionJamaaMasjid => 'Məsciddə camaatla';

  @override
  String get optionSetOnTime => 'Vaxtında';

  @override
  String get optionOnTimeOnTime => 'Vaxtında';

  @override
  String get optionOnTimeLate => 'Gecikmiş';

  @override
  String get optionOnTimeQada => 'Qəza';

  @override
  String get optionSetQuranSession => 'Quranla məşğuliyyət';

  @override
  String get optionQuranRecited => 'Oxundu';

  @override
  String get optionQuranMemorised => 'Əzbərləndi';

  @override
  String get optionQuranMeaning => 'Mənası ilə';

  @override
  String get optionQuranListened => 'Dinlənildi';

  @override
  String get optionSetSadaqahType => 'Sədəqə növü';

  @override
  String get optionSadaqahMoney => 'Pul';

  @override
  String get optionSadaqahFood => 'Yemək';

  @override
  String get optionSadaqahTime => 'Vaxt';

  @override
  String get optionSadaqahOther => 'Digər';

  @override
  String get optionSetIntensity => 'Dərəcə';

  @override
  String get optionIntensityLight => 'Yüngül';

  @override
  String get optionIntensityModerate => 'Orta';

  @override
  String get optionIntensityIntense => 'Güclü';

  @override
  String get optionSetNewTitle => 'Yeni variant dəsti';

  @override
  String get optionSetEditTitle => 'Variant dəstini redaktə et';

  @override
  String get optionSetNameLabel => 'Dəstin adı';

  @override
  String get optionSetNameHint => 'məs. Camaat';

  @override
  String get optionsLabel => 'Variantlar';

  @override
  String get optionAdd => 'Variant əlavə et';

  @override
  String optionHint(int index) {
    return 'Variant $index';
  }

  @override
  String optionsMaxReached(int max) {
    return 'Maksimum $max variant.';
  }

  @override
  String get optionSetPreviewLabel => 'Önizləmə — «Bu gün» sətri';

  @override
  String optionSetKeptForHistory(String labels) {
    return 'Tarixçə üçün saxlanıb: $labels';
  }

  @override
  String get optionSetDelete => 'Dəsti sil';

  @override
  String get optionSetDeleteConfirm =>
      'Bu dəstdən istifadə edən əməllər artıq variant göstərməyəcək. Artıq qeydə alınmış günlər öz seçimini saxlayacaq.';

  @override
  String get optionSetNameRequired => 'Dəstə ad verin';

  @override
  String get optionsMinRequired => 'Ən azı iki variant əlavə edin';

  @override
  String get optionSetNameTooLong => 'Dəstin adı çox uzundur';

  @override
  String optionTooLong(int index) {
    return 'Variant $index çox uzundur';
  }

  @override
  String get optionSetNone => 'Yoxdur';

  @override
  String get optionSetNew => 'Yeni dəst';

  @override
  String get requireChoiceLabel => 'Seçim məcburi olsun';

  @override
  String get requireChoiceHelp =>
      'Variant seçilənə qədər sətir işarələnməyəcək';

  @override
  String get requireChoicePickSetFirst => 'Əvvəlcə dəst seçin';

  @override
  String get requireChoiceCountHelp => 'Sayılan əməllər − və + ilə tamamlanır';

  @override
  String get optionPreviewCaption =>
      'Hər gün «Bu gün» siyahısında bunlardan birini seçəcəksiniz:';

  @override
  String optionsUsedOf(int used, int max) {
    return '$max variantdan $used istifadə olunub.';
  }

  @override
  String get choiceNeeded => 'Seçim lazımdır';

  @override
  String optionSelected(String label) {
    return '$label, seçilib';
  }

  @override
  String optionNotSelected(String label) {
    return '$label, seçilməyib';
  }

  @override
  String optionBreakdownTitle(String set) {
    return 'Variant bölgüsü — $set';
  }

  @override
  String optionBreakdownCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Seçim qeyd olunmuş $count tamamlanma üzrə paylar',
    );
    return '$_temp0';
  }

  @override
  String optionNoChoiceRecorded(int none, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total tamamlanmış gündən',
    );
    return 'Seçim qeyd olunmayıb: $_temp0 $none gün';
  }

  @override
  String get optionRemovedSuffix => 'silinib';

  @override
  String get optionAllAmals => 'Hamısı';

  @override
  String optionScopedCaption(String amal, int count) {
    return '$amal · $count qeyd';
  }

  @override
  String get optionBreakdownSectionTitle => 'Variant bölgüsü';

  @override
  String optionBreakdownSwipeHint(int count) {
    return '$count dəst · sürüşdürün';
  }

  @override
  String get optionDetailEmpty => 'Bu dəst üçün hələ seçim qeydə alınmayıb.';

  @override
  String get optionDetailTrendHeading => 'Necə dəyişib';

  @override
  String optionDetailTrendReadout(String option, String from, String to) {
    return '$option payı ilk həftədə $from, son həftədə $to olub.';
  }

  @override
  String get optionDetailByAmalHeading => 'Əmələ görə';

  @override
  String optionDetailByAmalReadout(
    String best,
    String bestShare,
    String worst,
    String worstShare,
  ) {
    return 'Ən yüksək: $best ($bestShare); ən aşağı: $worst ($worstShare).';
  }

  @override
  String get optionDetailRecordsHeading => 'Rekordlar';

  @override
  String get optionDetailLongestRun => 'Ən uzun seriya';

  @override
  String get optionDetailBestWeek => 'Ən yaxşı həftə';

  @override
  String get optionDetailCurrentRun => 'Cari seriya';

  @override
  String get optionDetailRecordsCaption =>
      'Son bir il əsasında hesablanır; yuxarıdakı dövr filtrindən asılı deyil.';

  @override
  String get optionDetailRecentDaysHeading => 'Son günlər';

  @override
  String optionDetailRecentDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Son $count gün',
      one: 'Son 1 gün',
    );
    return '$_temp0';
  }

  @override
  String get amalFivePrayers => 'Beş vaxt namaz';

  @override
  String get amalJumuah => 'Cümə namazı';

  @override
  String get amalWitr => 'Vitr namazı';

  @override
  String get amalQada => 'Qəza namazları';

  @override
  String get amalFajrSunnah => 'Sübhün sünnəti';

  @override
  String get amalDhuhrSunnah => 'Zöhrün sünnəti';

  @override
  String get amalAsrSunnah => 'Əsrin sünnəti';

  @override
  String get amalMaghribSunnah => 'Məğribin sünnəti';

  @override
  String get amalIshaSunnah => 'İşanın sünnəti';

  @override
  String get amalRawatib => 'Müəkkəd sünnətlər';

  @override
  String get amalSiwak => 'Misvak';

  @override
  String get amalWuduSleep => 'Yatmazdan əvvəl dəstəmaz';

  @override
  String get amalFridayGhusl => 'Cümə qüslü';

  @override
  String get amalIshraq => 'İşraq namazı';

  @override
  String get amalWuduPrayer => 'Dəstəmazdan sonra iki rükət';

  @override
  String get amalTahiyyah => 'Təhiyyətül-məscid';

  @override
  String get amalEarlyJumuah => 'Cüməyə erkən getmək';

  @override
  String get amalAfterSalah => 'Namazdan sonrakı zikrlər';

  @override
  String get amalAfterFajr => 'Sübhdən sonrakı zikrlər';

  @override
  String get amalAfterDhuhr => 'Zöhrdən sonrakı zikrlər';

  @override
  String get amalAfterAsr => 'Əsrdən sonrakı zikrlər';

  @override
  String get amalAfterMaghrib => 'Məğribdən sonrakı zikrlər';

  @override
  String get amalAfterIsha => 'İşadan sonrakı zikrlər';

  @override
  String get amalAyatKursi => 'Ayətül-Kürsi';

  @override
  String get amalKursiFajr => 'Sübhdən sonra Ayətül-Kürsi';

  @override
  String get amalKursiDhuhr => 'Zöhrdən sonra Ayətül-Kürsi';

  @override
  String get amalKursiAsr => 'Əsrdən sonra Ayətül-Kürsi';

  @override
  String get amalKursiMaghrib => 'Məğribdən sonra Ayətül-Kürsi';

  @override
  String get amalKursiIsha => 'İşadan sonra Ayətül-Kürsi';

  @override
  String get amalSayyidIstighfar => 'Seyyidül-istiğfar';

  @override
  String get amalSalawat => 'Salavat';

  @override
  String get amalSubhanallah => 'Sübhanallahi və bihəmdihi';

  @override
  String get amalTahlil => 'La ilahə illəllah';

  @override
  String get amalBedtimeAdhkar => 'Yatmazdan əvvəl zikrlər';

  @override
  String get amalFridaySalawat => 'Cümə günü salavat';

  @override
  String get amalHawqala => 'La həvlə və la quvvətə';

  @override
  String get amalTasbihFatimah => 'Fatimə təsbihi';

  @override
  String get amalWakingAdhkar => 'Oyandıqdan sonra zikrlər';

  @override
  String get amalDuaAdhan => 'Azandan sonra dua';

  @override
  String get amalDuaIqamah => 'Azanla iqamə arasında dua';

  @override
  String get amalDuaSujood => 'Səcdədə dua';

  @override
  String get amalDuaParents => 'Valideynlər üçün dua';

  @override
  String get amalDuaOthers => 'Başqaları üçün dua';

  @override
  String get amalFridayHour => 'Cümənin son saatında dua';

  @override
  String get amalLastThird => 'Gecənin son üçdə birində dua';

  @override
  String get amalMulk => 'Mülk surəsi';

  @override
  String get amalBaqarahEnd => 'Bəqərənin son iki ayəsi';

  @override
  String get amalSajdah => 'Səcdə surəsi';

  @override
  String get amalQuls => 'İxlas, Fələq və Nas';

  @override
  String get amalYasin => 'Yasin surəsi';

  @override
  String get amalWaqiah => 'Vaqiə surəsi';

  @override
  String get amalHifz => 'Quran əzbəri';

  @override
  String get amalMurajaah => 'Əzbərin təkrarı';

  @override
  String get amalTafsir => 'Təfsir';

  @override
  String get amalListenQuran => 'Quran dinləmək';

  @override
  String get amalTeachQuran => 'Quran öyrətmək';

  @override
  String get amalMonThu => 'Bazar ertəsi və cümə axşamı orucu';

  @override
  String get amalThreeDays => 'Ayda üç gün oruc';

  @override
  String get amalDailySadaqah => 'Gündəlik sədəqə';

  @override
  String get amalFeed => 'Kimisə doyurmaq';

  @override
  String get amalHelpNeed => 'Ehtiyacı olana kömək';

  @override
  String get amalOrphan => 'Yetimə qayğı';

  @override
  String get amalGiveWater => 'Su vermək';

  @override
  String get amalLearnHadith => 'Bir hədis öyrənmək';

  @override
  String get amalReadBook => 'İslami kitab oxumaq';

  @override
  String get amalSeerah => 'Siyəri öyrənmək';

  @override
  String get amalClass => 'Dərsdə iştirak etmək';

  @override
  String get amalArabic => 'Ərəb dilini öyrənmək';

  @override
  String get amalLearnDua => 'Yeni dua öyrənmək';

  @override
  String get amalShare => 'Öyrəndiyini paylaşmaq';

  @override
  String get amalFiqh => 'Fiqh öyrənmək';

  @override
  String get amalMuhasaba => 'Gecə mühasibəsi';

  @override
  String get amalSpeakGood => 'Ya xeyir danış, ya sus';

  @override
  String get amalNoBackbiting => 'Qeybətdən çəkinmək';

  @override
  String get amalAnger => 'Qəzəbi cilovlamaq';

  @override
  String get amalGaze => 'Gözü haramdan qorumaq';

  @override
  String get amalTruthful => 'Doğru danışmaq';

  @override
  String get amalSmile => 'Təbəssüm';

  @override
  String get amalSalam => 'Salamı yaymaq';

  @override
  String get amalForgive => 'Başqalarını bağışlamaq';

  @override
  String get amalGratitude => 'Şükür';

  @override
  String get amalVisitSick => 'Xəstə ziyarəti';

  @override
  String get amalNeighbours => 'Qonşuya yaxşılıq';

  @override
  String get amalRemoveHarm => 'Yoldan əziyyət verən şeyi götürmək';

  @override
  String get amalParents => 'Valideynlərə yaxşılıq';

  @override
  String get amalFamilyTies => 'Sileyi-rəhm';

  @override
  String get amalHelpHome => 'Ev işlərində kömək';

  @override
  String get amalTeachChildren => 'Uşaqlara din öyrətmək';

  @override
  String get amalSpouse => 'Həyat yoldaşına yaxşı münasibət';

  @override
  String get categoryDua => 'Dua';

  @override
  String get categoryFasting => 'Oruc';

  @override
  String get categoryKnowledge => 'Elm';

  @override
  String get categoryCharacter => 'Əxlaq';

  @override
  String get categoryFamily => 'Ailə';

  @override
  String get libraryTitle => 'Əməl kitabxanası';

  @override
  String get librarySearchHint => 'Əməl axtarın';

  @override
  String get libraryAll => 'Hamısı';

  @override
  String get libraryAdded => '«Bu gün» siyahısına əlavə edildi';

  @override
  String libraryAddedShowsOn(String days) {
    return 'Əlavə edildi · göstəriləcək: $days';
  }

  @override
  String libraryNoMatch(String query) {
    return '“$query” ilə uyğun əməl yoxdur';
  }

  @override
  String libraryCreateNamed(String query) {
    return '“$query” yaradın';
  }

  @override
  String get libraryPickBanner => 'Əməl kitabxanasından seçin';

  @override
  String libraryPickBannerSubtitle(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText hazır əməl',
      one: '$countText hazır əməl',
    );
    return '$_temp0';
  }

  @override
  String get libraryFilledIn => 'Əməl kitabxanasından dolduruldu';

  @override
  String get libraryChange => 'Dəyiş';

  @override
  String get libraryEditAction => 'Redaktə et';

  @override
  String libraryWeeklyAny(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Həftədə $countText gün',
      one: 'Həftədə bir dəfə',
    );
    return '$_temp0';
  }

  @override
  String libraryMonthlyAny(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ayda $countText gün',
      one: 'Ayda bir dəfə',
    );
    return '$_temp0';
  }

  @override
  String libraryTimes(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText dəfə',
    );
    return '$_temp0';
  }

  @override
  String get libraryAnyAmount => 'İstənilən miqdar';

  @override
  String libraryAddTooltip(String title) {
    return '$title əlavə edin';
  }

  @override
  String get libraryOnList => 'Siyahınızdadır';

  @override
  String get todayEmptyBrowse => 'Əməl kitabxanasına baxın';

  @override
  String get settingsBackup => 'Ehtiyat nüsxə';

  @override
  String get backupExport => 'Ehtiyat nüsxə yarat';

  @override
  String get backupExportSubtitle => 'Bütün məlumatlarınızın surətini saxlayır';

  @override
  String get backupRestore => 'Ehtiyat nüsxədən bərpa et';

  @override
  String get backupRestoreSubtitle =>
      'Bu cihazdakı məlumatları ehtiyat nüsxə ilə əvəz edir';

  @override
  String get backupRestoreConfirmTitle => 'Bu ehtiyat nüsxə bərpa edilsin?';

  @override
  String get backupRestoreConfirmBody =>
      'Bu cihazda Mühasibədəki bütün məlumatlar ehtiyat nüsxə ilə əvəz olunacaq. Bunu geri qaytarmaq mümkün olmayacaq.';

  @override
  String get backupRestoreConfirmAction => 'Bərpa et';

  @override
  String get backupRestored => 'Ehtiyat nüsxə bərpa olundu';

  @override
  String get backupNotABackup => 'Bu fayl Mühasibənin ehtiyat nüsxəsi deyil.';

  @override
  String get backupNewerVersion =>
      'Bu ehtiyat nüsxə Mühasibənin daha yeni versiyası ilə yaradılıb. Tətbiqi yeniləyin, sonra yenidən cəhd edin.';

  @override
  String get backupRestoreFailed =>
      'Ehtiyat nüsxəni bərpa etmək mümkün olmadı. Məlumatlarınız dəyişməyib.';

  @override
  String get challengeOutOfDays => 'Qalan günlər çatmır';

  @override
  String get excusedDays => 'Üzrlü günlər';

  @override
  String get excusedReasonPeriod => 'Aybaşı';

  @override
  String get excusedReasonPostpartum => 'Zahılıq';

  @override
  String get excusedReasonIllness => 'Xəstəlik';

  @override
  String get excusedReasonTravel => 'Səfər';

  @override
  String get excusedReasonPregnancy => 'Hamiləlik və əmizdirmə';

  @override
  String get excusedMenuStart => 'Üzrlü günləri başlat';

  @override
  String get excusedMenuEnd => 'Üzrlü günləri bitir';

  @override
  String get excusedMenuSettings => 'Üzrlü günlər ayarları';

  @override
  String excusedBannerTitle(String day) {
    return 'Üzrlü günlər · $day gündür';
  }

  @override
  String excusedBannerSince(String date) {
    return '$date tarixindən bəri';
  }

  @override
  String get excusedBannerSinceToday => 'Bu gündən bəri';

  @override
  String excusedPausedToday(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText əməl fasilədədir',
    );
    return 'bu gün $_temp0';
  }

  @override
  String get excusedPrayersStayOn => 'namazlar davam edir';

  @override
  String get excusedEnd => 'Bitir';

  @override
  String get excusedPausedGroup => 'Fasilədə';

  @override
  String excusedCounted(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText sayıldı',
    );
    return '$_temp0';
  }

  @override
  String get excusedShowLess => 'Daha az göstər';

  @override
  String get excusedRowHint =>
      'Üzrlü olduğunuz müddətdə fasilədədir. Etmisinizsə, «Etdim» düyməsinə toxunun.';

  @override
  String get excusedRowHintPartial =>
      'Üzrlü olduğunuz müddətdə fasilədədir. Daha çox etmisinizsə, «+» düyməsinə toxunun.';

  @override
  String get excusedDidIt => 'Etdim';

  @override
  String get excusedCountItToday => 'Bu gün üçün sayılsın?';

  @override
  String get excusedCountItDay => 'Bu tarix üçün sayılsın?';

  @override
  String get excusedCountItBody => 'Adi gündəki kimi seriyanıza əlavə olunur.';

  @override
  String get excusedCountIt => 'Sayılsın';

  @override
  String get excusedNoLongerExcused => 'Artıq üzrlü deyilsiniz?';

  @override
  String excusedCountedSnack(String amal) {
    return '$amal bu gün üçün sayıldı.';
  }

  @override
  String get excusedCountedTag => 'Sayıldı';

  @override
  String get excusedUndo => 'Geri al';

  @override
  String get excusedTodayOnly =>
      'Yalnız bu gün üzrlüdür. Sabah hər şey adi qaydaya qayıdır.';

  @override
  String get excusedDayLine => 'Üzrlü gün';

  @override
  String get excusedStartTitle => 'Üzrlü günləri başlat';

  @override
  String get excusedHowItWorks => 'Necə işləyir';

  @override
  String get excusedReason => 'Səbəb';

  @override
  String get excusedNewReason => 'Yeni səbəb';

  @override
  String get excusedFirstDay => 'İlk üzrlü gün';

  @override
  String get excusedToday => 'Bu gün';

  @override
  String get excusedYesterday => 'Dünən';

  @override
  String get excusedPickDate => 'Tarix seç';

  @override
  String get excusedSuggestedSetup => 'Tövsiyə olunan ayar';

  @override
  String get excusedSetupLastTime => 'Keçən dəfəki ayarınız';

  @override
  String get excusedYourSetup => 'Öz ayarınız';

  @override
  String excusedAmalsPause(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText əmələ fasilə verilir',
    );
    return '$_temp0';
  }

  @override
  String get excusedChange => 'Dəyiş';

  @override
  String get excusedChoose => 'Seç';

  @override
  String get excusedNothingPausesYet => 'Hələ heç nəyə fasilə verilmir';

  @override
  String get excusedChooseFirst =>
      'Əvvəlcə bu səbəb üçün nələrə fasilə veriləcəyini seçin.';

  @override
  String get excusedSavedForNextTime => 'Növbəti dəfə üçün yadda saxlanıldı.';

  @override
  String get excusedStart => 'Başlat';

  @override
  String excusedOverlaps(String range) {
    return '$range tarixlərindəki üzrlü günlərlə üst-üstə düşür.';
  }

  @override
  String excusedStartedSnack(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText əmələ fasilə verildi. Seriyalarınız sizi gözləyəcək.',
    );
    return '$_temp0';
  }

  @override
  String get excusedWhatPauses => 'Nələrə fasilə verilir';

  @override
  String get excusedDone => 'Hazır';

  @override
  String get excusedCategoryHeader => 'Kateqoriya';

  @override
  String get excusedPauseHeader => 'Fasilə';

  @override
  String excusedStateAll(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText əməlin hamısına fasilə verilir',
    );
    return '$_temp0';
  }

  @override
  String excusedStateSome(num count, String countText, String totalText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$totalText əməldən $countText əmələ fasilə verilir',
    );
    return '$_temp0';
  }

  @override
  String get excusedStateNone => 'Heç birinə fasilə verilmir';

  @override
  String excusedStateOne(String amal) {
    return '$amal üçün fasilə verilir';
  }

  @override
  String excusedAlwaysOn(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText əməl həmişə aktivdir',
    );
    return '$_temp0';
  }

  @override
  String get excusedChallenges => 'Hədəflər';

  @override
  String get excusedLockedSnack =>
      'Beş vaxt namaza yalnız Aybaşı və Zahılıq zamanı fasilə verilir.';

  @override
  String get excusedNoteQuranPeriod =>
      'Aybaşı zamanı Quran oxumaq barədə alimlərin fikirləri fərqlidir. Öz məzhəbinizə uyğun hərəkət edin.';

  @override
  String get excusedNoteQuranPostpartum =>
      'Zahılıq dövründə Quran oxumaq barədə alimlərin fikirləri fərqlidir. Öz məzhəbinizə uyğun hərəkət edin.';

  @override
  String get excusedNoteSalahIllness =>
      'Beş vaxt namaz davam edir. Oturaraq və ya uzanaraq qılınan namazlar da sayılır.';

  @override
  String get excusedNoteSalahTravel =>
      'Beş vaxt namaz davam edir. Qısaldılaraq qılınan namazlar da sayılır.';

  @override
  String get excusedNoteSunnahTravel =>
      'Çoxları səfərdə sübhün sünnəti və vitrdən başqa nafilə namazları qılmır.';

  @override
  String get excusedNoteSalahPregnancy =>
      'Hamiləlik və əmizdirmə zamanı orucdan üzrlü sayılırsınız, namazdan yox.';

  @override
  String get excusedNoteSalahCustom =>
      'Beş vaxt namaza fasilə yalnız Aybaşı və Zahılıq zamanı verilir.';

  @override
  String get excusedNew => 'YENİ';

  @override
  String excusedNowDay(String day) {
    return 'Hazırda üzrlüsünüz · $day gündür';
  }

  @override
  String get excusedNotNow => 'Hazırda üzrlü deyilsiniz';

  @override
  String get excusedNotNowBody =>
      'Üzrlü günləriniz başlayanda buradan və ya «Bu gün» bölməsindəki menyudan başladın. Aşağıdakı əməllərə fasilə verilir və heç nə buraxılmış sayılmır.';

  @override
  String excusedSince(String date) {
    return '$date tarixindən bəri';
  }

  @override
  String excusedStartsOn(String date) {
    return '$date tarixində başlayır';
  }

  @override
  String excusedPlannedSnack(String date) {
    return 'Üzrlü günlər $date tarixində başlayır.';
  }

  @override
  String get excusedResetToSuggested => 'Tövsiyə olunana qaytar';

  @override
  String get excusedHide => 'Başlayarkən gizlət';

  @override
  String get excusedShow => 'Başlayarkən göstər';

  @override
  String get excusedRename => 'Adını dəyiş';

  @override
  String get excusedDeleteReason => 'Səbəbi sil';

  @override
  String get excusedEndFirst => 'Əvvəlcə üzrlü günləri bitirin.';

  @override
  String get excusedHidden => 'Gizli';

  @override
  String get excusedHiddenLine =>
      'Başlayarkən göstərilmir. Yenidən göstərmək üçün menyudan istifadə edin.';

  @override
  String excusedPauseForReason(num count, String countText, String reason) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$reason üçün $countText əmələ fasilə verilir',
    );
    return '$_temp0';
  }

  @override
  String excusedNothingForReason(String reason) {
    return '$reason üçün hələ heç nəyə fasilə verilmir';
  }

  @override
  String get excusedSuggested => 'Tövsiyə olunan';

  @override
  String get excusedResetSnack => 'Tövsiyə olunan ayara qaytarıldı.';

  @override
  String get excusedSavedAsYouGo =>
      'Dəyişikliklər dərhal yadda saxlanılır və növbəti dəfə istifadə olunur.';

  @override
  String get excusedChoicesReplace => 'Seçimləriniz tövsiyələrimizi əvəz edir.';

  @override
  String get excusedPast => 'Keçmiş üzrlü günlər';

  @override
  String excusedPastSummary(num count, String countText, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText qeyd · sonuncu: $range',
    );
    return '$_temp0';
  }

  @override
  String get excusedNoneYet => 'Hələ yoxdur';

  @override
  String get excusedFooter =>
      'Bildirişlərdə üzrlü günlərin adı heç vaxt çəkilmir.';

  @override
  String excusedAddedSnack(String name) {
    return '«$name» əlavə edildi. Onun üçün nələrə fasilə veriləcəyini seçin.';
  }

  @override
  String excusedDeletedReasonSnack(String name) {
    return '«$name» silindi.';
  }

  @override
  String get excusedRenameReason => 'Səbəbin adını dəyiş';

  @override
  String get excusedName => 'Ad';

  @override
  String get excusedIcon => 'Simvol';

  @override
  String get excusedMore => 'Daha çox';

  @override
  String get excusedCreate => 'Yarat';

  @override
  String get excusedNameTaken => 'Bu adda səbəbiniz artıq var.';

  @override
  String get excusedChooseIcon => 'Simvol seçin';

  @override
  String get excusedIconsHealth => 'Sağlamlıq';

  @override
  String get excusedIconsTravel => 'Səyahət';

  @override
  String get excusedIconsFamily => 'Ailə və ev';

  @override
  String get excusedIconsStudy => 'Təhsil və iş';

  @override
  String get excusedIconsRest => 'İstirahət və əhval';

  @override
  String get excusedIconsWorship => 'İbadət';

  @override
  String get excusedIconsNature => 'Təbiət';

  @override
  String get excusedEndTitle => 'Üzrlü günləri bitir';

  @override
  String excusedEndSubtitle(String reason, String day, String date) {
    return '$reason · $day gündür · $date tarixindən bəri';
  }

  @override
  String get excusedWhenEnded => 'Nə vaxt bitdi?';

  @override
  String get excusedWhichToday => 'Bu gün hansı əməllərdən üzrlü idiniz?';

  @override
  String get excusedWhichYesterday => 'Dünən hansı əməllərdən üzrlü idiniz?';

  @override
  String excusedWhichOn(String date) {
    return '$date tarixində hansı əməllərdən üzrlü idiniz?';
  }

  @override
  String get excusedEndNote =>
      'Üzrlü hal gün ərzində bitdikdə hansı namazların qılınmalı olduğu barədə məzhəblərin rəyi fərqlidir. Öz məzhəbinizə uyğun hərəkət edin.';

  @override
  String get excusedAllCountToday => 'Bu gün hər şey həmişəki kimi sayılır.';

  @override
  String get excusedAllCountYesterday =>
      'Dünən üçün hər şey həmişəki kimi sayılır.';

  @override
  String excusedAllCountOn(String date) {
    return '$date tarixində hər şey həmişəki kimi sayılır.';
  }

  @override
  String get excusedWontCount => 'Buraxılmış sayılmır:';

  @override
  String get excusedCountToday => 'Bu gün həmişəki kimi sayılır:';

  @override
  String get excusedCountYesterday => 'Dünən üçün həmişəki kimi sayılır:';

  @override
  String excusedCountOn(String date) {
    return '$date tarixində həmişəki kimi sayılır:';
  }

  @override
  String get excusedNothingMissedToday => 'Bu gün heç nə buraxılmış sayılmır.';

  @override
  String get excusedNothingMissedYesterday =>
      'Dünən üçün heç nə buraxılmış sayılmır.';

  @override
  String excusedNothingMissedOn(String date) {
    return '$date tarixində heç nə buraxılmış sayılmır.';
  }

  @override
  String get excusedTodayNormal => 'Bu gün adi gün kimi sayılır.';

  @override
  String get excusedDaysAfterNormal =>
      'Ondan sonrakı günlər həmişəki kimi sayılır.';

  @override
  String get excusedListSeparator => ', ';

  @override
  String excusedListAnd(String items, String last) {
    return '$items və $last';
  }

  @override
  String excusedRamadanOffer(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countText üzrlü gün hədəf sayından çıxıldı. Onları qəza oruclarınıza əlavə edə bilərsiniz.',
      one:
          '$countText üzrlü gün hədəf sayından çıxıldı. Onu qəza oruclarınıza əlavə edə bilərsiniz.',
    );
    return '$_temp0';
  }

  @override
  String excusedRamadanAdd(String countText, String title) {
    return '«$title» hədəfinə $countText gün əlavə et';
  }

  @override
  String excusedRamadanAdded(String title) {
    return '«$title» hədəfinə əlavə edildi';
  }

  @override
  String get excusedEndedSnack =>
      'Üzrlü günlər bitdi. Bu gün hər şey həmişəki kimi sayılır.';

  @override
  String excusedEndedOneSnack(String amal) {
    return 'Üzrlü günlər bitdi. $amal bu gün fasilədə qalır.';
  }

  @override
  String excusedEndedManySnack(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText əməl bu gün fasilədə qalır.',
    );
    return 'Üzrlü günlər bitdi. $_temp0';
  }

  @override
  String get excusedEndedEarlierSnack =>
      'Üzrlü günlər bitdi. Bu gün həmişəki kimi sayılır.';

  @override
  String get excusedPastEmpty => 'Hələ üzrlü gün yoxdur.';

  @override
  String excusedRangeNow(String start) {
    return '$start – indi';
  }

  @override
  String excusedDayCount(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText gün',
    );
    return '$_temp0';
  }

  @override
  String excusedDaysSoFar(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText gündür davam edir',
    );
    return '$_temp0';
  }

  @override
  String get excusedAddDays => 'Gün əlavə et';

  @override
  String get excusedEditTitle => 'Üzrlü günləri redaktə et';

  @override
  String get excusedAddTitle => 'Üzrlü gün əlavə et';

  @override
  String get excusedFirstDayLabel => 'İlk gün';

  @override
  String get excusedLastDayLabel => 'Son gün';

  @override
  String get excusedStillGoing => 'Davam edir';

  @override
  String get excusedEndNow => 'İndi bitir';

  @override
  String get excusedDelete => 'Sil';

  @override
  String get excusedDeletedSnack => 'Silindi.';

  @override
  String get excusedSavedSnack => 'Saxlanıldı.';

  @override
  String get excusedPreviousDay => 'Əvvəlki gün';

  @override
  String get excusedNextDay => 'Növbəti gün';

  @override
  String get excusedInfoTitle => 'Üzrlü günlər necə işləyir';

  @override
  String get excusedInfoIntro =>
      'Bəzi ibadətlərdən üzrlü olduğunuz zaman əməllərinizə fasilə verilə bilər. Fasilədəki günlər nə yerinə yetirilmiş, nə də buraxılmış sayılır, buna görə seriyalarınız sizi gözləyir.';

  @override
  String get excusedInfo1Title => 'Nə vaxt istifadə etməli';

  @override
  String get excusedInfo1Body =>
      'Bəzi ibadətlərdən üzrlü olduğunuz zaman: aybaşı və ya zahılıq dövründə, xəstə olanda və ya səfərdə, hamiləlik və ya əmizdirmə dövründə.';

  @override
  String get excusedInfo2Title => 'Başlamaq';

  @override
  String get excusedInfo2Body =>
      '«Bu gün» bölməsində ⋮ işarəsinə, sonra «Üzrlü günləri başlat» seçiminə toxunun, ya da «Ayarlar › Üzrlü günlər» bölməsindən başladın. Səbəbi və ilk günü seçin: bu gün, dünən və ya daha əvvəlki tarix. Eyni anda yalnız bir səbəb aktiv ola bilər. İki səbəb birdən varsa, daha çox şeyə fasilə verəni seçin.';

  @override
  String get excusedInfo3Title => 'Üzrlü olduğunuz müddətdə';

  @override
  String get excusedInfo3Body =>
      'Fasilədəki əməllər «Bu gün» siyahısının ən altında vahid «Fasilədə» qrupunda toplanır və onların xatırlatmaları dayanır. Qalan hər şey həmişəki kimi işləyir.';

  @override
  String get excusedInfo4Title => 'Fasilədəki əməli yerinə yetirsəniz';

  @override
  String get excusedInfo4Body =>
      '«Etdim», sonra «Sayılsın» düyməsinə toxunun. Adi gün kimi sayılır və seriyanız artır.';

  @override
  String get excusedInfo5Title => 'Bitirmək';

  @override
  String get excusedInfo5Body =>
      '«Bu gün» bölməsindəki məlumat zolağında «Bitir» düyməsinə toxunun və nə vaxt bitdiyini seçin. Gün ərzində bitibsə, həmin gün hələ üzrlü olduğunuz əməlləri işarələyin. Qalanları həmişəki kimi sayılır.';

  @override
  String get excusedInfo6Title => 'Nələrə fasilə verilir';

  @override
  String get excusedInfo6Body =>
      'Hər səbəbin növbəti dəfə üçün yadda saxlanılan öz siyahısı var. Aybaşı və Zahılıq üçün namaz və orucları, Xəstəlik və Səfər üçün oruc və cümə namazını, Hamiləlik və əmizdirmə üçün isə orucu tövsiyə edirik. İstənilən siyahını «Ayarlar › Üzrlü günlər» bölməsində dəyişə bilərsiniz. Beş vaxt namaza yalnız Aybaşı və Zahılıq zamanı fasilə verilir. Dəyişiklik keçmiş üzrlü günlərinizə də tətbiq olunur.';

  @override
  String get excusedInfo7Title => 'Öz səbəbləriniz';

  @override
  String get excusedInfo7Body =>
      'Səbəblər siyahısının ən altından istədiyiniz ad və simvolla yeni səbəb əlavə edin. Siz seçənə qədər onun üçün heç nəyə fasilə verilmir. Lazım olmayan səbəbləri yanındakı ⋮ işarəsindən gizlədin.';

  @override
  String get excusedInfo8Title => 'Hədəflər';

  @override
  String get excusedInfo8Body =>
      'Fasilədəki hədəf də gözləyir: hər üzrlü gün üçün onun son tarixi bir gün uzadılır. Ramazan kimi konkret tarixlərə bağlı hədəflər sürüşə bilməz, ona görə əvəzində onların hədəf sayı azalır. Tuta bilmədiyiniz Ramazan oruclarını «Qəza oruclarını tutmaq» hədəfinə əlavə edə bilərsiniz.';

  @override
  String get excusedInfo9Title => 'Keçmiş üzrlü günlər';

  @override
  String get excusedInfo9Body =>
      'Onlara «Ayarlar › Üzrlü günlər › Keçmiş üzrlü günlər» bölməsində baxa, düzəliş edə və ya yenilərini əlavə edə bilərsiniz.';

  @override
  String get excusedInfo10Title => 'Məxfilik';

  @override
  String get excusedInfo10Body =>
      'Mühasibə üzrlü günlərinizi heç yerə göndərmir. Bildirişlərdə onların adı heç vaxt çəkilmir, «Bu gün» bölməsindəki məlumat zolağı da səbəbi heç vaxt göstərmir. Mühasibədəki digər məlumatlarınız kimi, onlar da yaratdığınız ehtiyat nüsxələrə və telefonunuzun öz ehtiyat nüsxəsinə daxildir.';

  @override
  String get excusedInfo11Title => 'Şəri hökmlər haqqında';

  @override
  String get excusedInfo11Body =>
      'Mühasibə şəri hökm vermir. Aybaşı zamanı Quran oxumaq və ya üzrlü hal gün ərzində bitdikdə hansı namazların qılınmalı olduğu kimi bəzi məsələlərdə alimlərin fikirləri fərqlidir. Öz məzhəbinizə uyğun hərəkət edin və etibar etdiyiniz alimdən soruşun.';

  @override
  String excusedNotCounted(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText üzrlü gün nəzərə alınmadı',
    );
    return '$_temp0';
  }

  @override
  String excusedWaited(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText gün gözlədi',
    );
    return '$_temp0';
  }

  @override
  String get excusedLegend => 'Üzrlü';

  @override
  String get excusedChallengePill => 'Fasilədə · üzrlü';

  @override
  String excusedDaysAdded(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$countText gün',
    );
    return 'Üzrlü günlər üçün $_temp0';
  }

  @override
  String excusedCameOff(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText üzrlü gün hədəf sayından çıxıldı',
    );
    return '$_temp0';
  }

  @override
  String get excusedTodayCounted => 'bu gün sayıldı';

  @override
  String get excusedPausesWhen => 'Üzrlü günlərdə fasilə';

  @override
  String get excusedNever => 'Heç vaxt';
}
