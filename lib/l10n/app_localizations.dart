import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_az.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_bs.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ha.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_kk.dart';
import 'app_localizations_ku.dart';
import 'app_localizations_ky.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_ps.dart';
import 'app_localizations_so.dart';
import 'app_localizations_sq.dart';
import 'app_localizations_sw.dart';
import 'app_localizations_tg.dart';
import 'app_localizations_tk.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_uz.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('az'),
    Locale('bn'),
    Locale('bs'),
    Locale('en'),
    Locale('fa'),
    Locale('fr'),
    Locale('ha'),
    Locale('hi'),
    Locale('id'),
    Locale('kk'),
    Locale('ku'),
    Locale('ky'),
    Locale('ms'),
    Locale('ps'),
    Locale('so'),
    Locale('sq'),
    Locale('sw'),
    Locale('tg'),
    Locale('tk'),
    Locale('tr'),
    Locale('ur'),
    Locale('uz'),
  ];

  /// Weekly day-picker subtitle when more than one weekday is selected
  ///
  /// In en, this message translates to:
  /// **'Repeats on the selected days'**
  String get repeatsOnDaysHint;

  /// Toast shown when the muhasaba day rolls over while the app is open
  ///
  /// In en, this message translates to:
  /// **'A new day has begun'**
  String get newDayStarted;

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Muhasaba'**
  String get appTitle;

  /// No description provided for @tabToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get tabToday;

  /// No description provided for @tabStats.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get tabStats;

  /// No description provided for @tabHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get tabHistory;

  /// No description provided for @tabSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get tabSettings;

  /// Bottom navigation label for the Challenge tab
  ///
  /// In en, this message translates to:
  /// **'Challenge'**
  String get tabChallenge;

  /// Bottom navigation label for the merged Stats + History tab
  ///
  /// In en, this message translates to:
  /// **'Insights'**
  String get tabInsights;

  /// App bar title of the merged Insights screen
  ///
  /// In en, this message translates to:
  /// **'Insights'**
  String get insightsTitle;

  /// Insights sub-tab showing aggregate stats
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get insightsOverview;

  /// Insights sub-tab showing one editable day at a time
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get insightsDaily;

  /// Insights sub-tab listing amal the user has stopped tracking
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get insightsArchive;

  /// Archive sub-tab empty state, shown when nothing has been stopped
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet. Amal you remove from tracking appear here, so you can bring them back.'**
  String get archivedEmpty;

  /// Secondary line on an archived amal card: the day it was removed from tracking
  ///
  /// In en, this message translates to:
  /// **'Stopped on {date}'**
  String archivedStoppedOn(String date);

  /// Action on an archived amal card: put it back on the tracked list
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get archivedRestore;

  /// Confirmation shown after an archived amal is restored
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" is back on your list.'**
  String archivedRestored(String title);

  /// FAB label and app bar title for creating a challenge
  ///
  /// In en, this message translates to:
  /// **'New challenge'**
  String get newChallenge;

  /// No description provided for @newAmal.
  ///
  /// In en, this message translates to:
  /// **'New amal'**
  String get newAmal;

  /// No description provided for @editAmal.
  ///
  /// In en, this message translates to:
  /// **'Edit amal'**
  String get editAmal;

  /// No description provided for @newAmalTitle.
  ///
  /// In en, this message translates to:
  /// **'New amal'**
  String get newAmalTitle;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Button that closes a dialog
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// Button above the number keyboard that dismisses it
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @titleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get titleLabel;

  /// No description provided for @titleRequired.
  ///
  /// In en, this message translates to:
  /// **'Title is required'**
  String get titleRequired;

  /// No description provided for @titleTooLong.
  ///
  /// In en, this message translates to:
  /// **'Title is too long'**
  String get titleTooLong;

  /// No description provided for @frequencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get frequencyLabel;

  /// No description provided for @frequencyDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get frequencyDaily;

  /// No description provided for @frequencyWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get frequencyWeekly;

  /// No description provided for @frequencyMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get frequencyMonthly;

  /// No description provided for @categoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get categoryLabel;

  /// No description provided for @categoryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get categoryOther;

  /// No description provided for @categorySalah.
  ///
  /// In en, this message translates to:
  /// **'Salah'**
  String get categorySalah;

  /// No description provided for @categoryDhikr.
  ///
  /// In en, this message translates to:
  /// **'Dhikr'**
  String get categoryDhikr;

  /// No description provided for @categoryQuran.
  ///
  /// In en, this message translates to:
  /// **'Quran'**
  String get categoryQuran;

  /// No description provided for @categoryCharity.
  ///
  /// In en, this message translates to:
  /// **'Charity'**
  String get categoryCharity;

  /// No description provided for @categorySunnah.
  ///
  /// In en, this message translates to:
  /// **'Sunnah'**
  String get categorySunnah;

  /// No description provided for @timesPerPeriod.
  ///
  /// In en, this message translates to:
  /// **'Times per period'**
  String get timesPerPeriod;

  /// No description provided for @custom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get custom;

  /// No description provided for @customTargetHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 50'**
  String get customTargetHint;

  /// Times-per-period chip meaning the amal has no goal — any amount completes it
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get targetAny;

  /// Helper line shown under the times-per-period chips when Any is selected
  ///
  /// In en, this message translates to:
  /// **'No goal — any amount marks it done'**
  String get targetAnyHelp;

  /// No description provided for @dayOfWeek.
  ///
  /// In en, this message translates to:
  /// **'Day of week'**
  String get dayOfWeek;

  /// No description provided for @anyDay.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get anyDay;

  /// No description provided for @anyDayHint.
  ///
  /// In en, this message translates to:
  /// **'Any day (stays visible today, hides next day)'**
  String get anyDayHint;

  /// No description provided for @onlyDayHint.
  ///
  /// In en, this message translates to:
  /// **'Only {day}'**
  String onlyDayHint(String day);

  /// No description provided for @dateOfMonth.
  ///
  /// In en, this message translates to:
  /// **'Date of month'**
  String get dateOfMonth;

  /// No description provided for @repeatMode.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get repeatMode;

  /// No description provided for @onSetDays.
  ///
  /// In en, this message translates to:
  /// **'On set days'**
  String get onSetDays;

  /// No description provided for @onSetDates.
  ///
  /// In en, this message translates to:
  /// **'On set dates'**
  String get onSetDates;

  /// No description provided for @anyDayMode.
  ///
  /// In en, this message translates to:
  /// **'Any day'**
  String get anyDayMode;

  /// No description provided for @datesOfMonth.
  ///
  /// In en, this message translates to:
  /// **'Dates'**
  String get datesOfMonth;

  /// No description provided for @daysPerWeekQuestion.
  ///
  /// In en, this message translates to:
  /// **'On how many days a week?'**
  String get daysPerWeekQuestion;

  /// No description provided for @daysPerMonthQuestion.
  ///
  /// In en, this message translates to:
  /// **'On how many days a month?'**
  String get daysPerMonthQuestion;

  /// No description provided for @pickAtLeastOneDay.
  ///
  /// In en, this message translates to:
  /// **'Pick at least one day'**
  String get pickAtLeastOneDay;

  /// No description provided for @pickAtLeastOneDate.
  ///
  /// In en, this message translates to:
  /// **'Pick at least one date'**
  String get pickAtLeastOneDate;

  /// No description provided for @previewDaily.
  ///
  /// In en, this message translates to:
  /// **'Repeats every day'**
  String get previewDaily;

  /// No description provided for @previewWeeklyDays.
  ///
  /// In en, this message translates to:
  /// **'Repeats every {days}'**
  String previewWeeklyDays(String days);

  /// No description provided for @previewWeeklyAny.
  ///
  /// In en, this message translates to:
  /// **'Repeats any {count, plural, =1{1 day} other{{count} days}} a week'**
  String previewWeeklyAny(int count);

  /// No description provided for @previewMonthlyDates.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Repeats on day {dates} of each month} other{Repeats on days {dates} of each month}}'**
  String previewMonthlyDates(int count, String dates);

  /// No description provided for @previewMonthlyAny.
  ///
  /// In en, this message translates to:
  /// **'Repeats any {count, plural, =1{1 day} other{{count} days}} a month'**
  String previewMonthlyAny(int count);

  /// No description provided for @anyDate.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get anyDate;

  /// No description provided for @anyDateHint.
  ///
  /// In en, this message translates to:
  /// **'Any date (stays visible today, hides next day)'**
  String get anyDateHint;

  /// No description provided for @onlyDateHint.
  ///
  /// In en, this message translates to:
  /// **'Only on the {date}'**
  String onlyDateHint(String date);

  /// No description provided for @startPreChecked.
  ///
  /// In en, this message translates to:
  /// **'Start pre-checked'**
  String get startPreChecked;

  /// No description provided for @startPreCheckedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'When a new period starts, this amal is marked complete by default until you uncheck it.'**
  String get startPreCheckedSubtitle;

  /// No description provided for @reminder.
  ///
  /// In en, this message translates to:
  /// **'Reminder'**
  String get reminder;

  /// No description provided for @reminderNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get reminderNone;

  /// No description provided for @reminderTime.
  ///
  /// In en, this message translates to:
  /// **'Reminder: {time}'**
  String reminderTime(String time);

  /// No description provided for @reminderPermissionWarning.
  ///
  /// In en, this message translates to:
  /// **'Reminder saved, but notifications are not permitted. Enable them in system settings to get alerts.'**
  String get reminderPermissionWarning;

  /// No description provided for @settingsReminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get settingsReminders;

  /// No description provided for @dailyReminder.
  ///
  /// In en, this message translates to:
  /// **'Daily reminder'**
  String get dailyReminder;

  /// No description provided for @dailyReminderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A gentle nudge to track your deeds'**
  String get dailyReminderSubtitle;

  /// No description provided for @dailyReminderTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Reminder time'**
  String get dailyReminderTimeLabel;

  /// No description provided for @dailyReminderBody.
  ///
  /// In en, this message translates to:
  /// **'Take a moment to track today\'s deeds.'**
  String get dailyReminderBody;

  /// No description provided for @groupByCategory.
  ///
  /// In en, this message translates to:
  /// **'Group by category'**
  String get groupByCategory;

  /// No description provided for @flatList.
  ///
  /// In en, this message translates to:
  /// **'Flat list'**
  String get flatList;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String errorGeneric(String error);

  /// No description provided for @todayEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Tap + to add your first amal.'**
  String get todayEmptyHint;

  /// No description provided for @noteLabel.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get noteLabel;

  /// No description provided for @noteHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Prayed at the masjid'**
  String get noteHint;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'completed'**
  String get completed;

  /// No description provided for @notCompleted.
  ///
  /// In en, this message translates to:
  /// **'not completed'**
  String get notCompleted;

  /// No description provided for @progressOf.
  ///
  /// In en, this message translates to:
  /// **'{progress} of {target} completed'**
  String progressOf(String progress, String target);

  /// Accessibility label for an amal with no goal, e.g. '12 completed'
  ///
  /// In en, this message translates to:
  /// **'{count} completed'**
  String progressOpen(String count);

  /// No description provided for @removeFromToday.
  ///
  /// In en, this message translates to:
  /// **'Remove from today'**
  String get removeFromToday;

  /// No description provided for @removeFromTodaySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Hide just for this day. It returns tomorrow.'**
  String get removeFromTodaySubtitle;

  /// No description provided for @removeFromTracking.
  ///
  /// In en, this message translates to:
  /// **'Remove from tracking'**
  String get removeFromTracking;

  /// No description provided for @removeFromTrackingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Permanently remove from your list. History is kept.'**
  String get removeFromTrackingSubtitle;

  /// No description provided for @chooseIcon.
  ///
  /// In en, this message translates to:
  /// **'Choose icon'**
  String get chooseIcon;

  /// No description provided for @iconNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get iconNone;

  /// No description provided for @recentlyUsed.
  ///
  /// In en, this message translates to:
  /// **'Recently Used'**
  String get recentlyUsed;

  /// No description provided for @emojiSectionGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get emojiSectionGeneral;

  /// No description provided for @categoryNameHint.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get categoryNameHint;

  /// No description provided for @categoryNew.
  ///
  /// In en, this message translates to:
  /// **'+ New'**
  String get categoryNew;

  /// No description provided for @categoryNewSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'New category'**
  String get categoryNewSheetTitle;

  /// No description provided for @categoryEditSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit category'**
  String get categoryEditSheetTitle;

  /// No description provided for @addAmal.
  ///
  /// In en, this message translates to:
  /// **'Add Amal'**
  String get addAmal;

  /// No description provided for @customAmal.
  ///
  /// In en, this message translates to:
  /// **'Custom Amal'**
  String get customAmal;

  /// No description provided for @amalTasbih.
  ///
  /// In en, this message translates to:
  /// **'Tasbih 33x'**
  String get amalTasbih;

  /// No description provided for @amalIstighfar.
  ///
  /// In en, this message translates to:
  /// **'Istighfar'**
  String get amalIstighfar;

  /// No description provided for @amalSurahKahf.
  ///
  /// In en, this message translates to:
  /// **'Surah Kahf'**
  String get amalSurahKahf;

  /// No description provided for @amalSadaqah.
  ///
  /// In en, this message translates to:
  /// **'Sadaqah'**
  String get amalSadaqah;

  /// No description provided for @amalTahajjud.
  ///
  /// In en, this message translates to:
  /// **'Tahajjud'**
  String get amalTahajjud;

  /// No description provided for @amalDuha.
  ///
  /// In en, this message translates to:
  /// **'Duha'**
  String get amalDuha;

  /// No description provided for @amalFajr.
  ///
  /// In en, this message translates to:
  /// **'Fajr'**
  String get amalFajr;

  /// No description provided for @amalDhuhr.
  ///
  /// In en, this message translates to:
  /// **'Dhuhr'**
  String get amalDhuhr;

  /// No description provided for @amalAsr.
  ///
  /// In en, this message translates to:
  /// **'Asr'**
  String get amalAsr;

  /// No description provided for @amalMaghrib.
  ///
  /// In en, this message translates to:
  /// **'Maghrib'**
  String get amalMaghrib;

  /// No description provided for @amalIsha.
  ///
  /// In en, this message translates to:
  /// **'Isha'**
  String get amalIsha;

  /// No description provided for @amalMorningAdhkar.
  ///
  /// In en, this message translates to:
  /// **'Morning Adhkar'**
  String get amalMorningAdhkar;

  /// No description provided for @amalEveningAdhkar.
  ///
  /// In en, this message translates to:
  /// **'Evening Adhkar'**
  String get amalEveningAdhkar;

  /// No description provided for @amalTilawah.
  ///
  /// In en, this message translates to:
  /// **'Tilawah'**
  String get amalTilawah;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load settings:\n{error}'**
  String settingsLoadError(String error);

  /// No description provided for @sectionDayBoundary.
  ///
  /// In en, this message translates to:
  /// **'Day boundary'**
  String get sectionDayBoundary;

  /// No description provided for @rolloverHour.
  ///
  /// In en, this message translates to:
  /// **'Rollover hour'**
  String get rolloverHour;

  /// No description provided for @rolloverAtMidnight.
  ///
  /// In en, this message translates to:
  /// **'Today ends at midnight.'**
  String get rolloverAtMidnight;

  /// No description provided for @rolloverSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Yesterday\'s amal stay editable until {time}.'**
  String rolloverSubtitle(String time);

  /// No description provided for @pickRolloverHour.
  ///
  /// In en, this message translates to:
  /// **'Pick the hour the day rolls over'**
  String get pickRolloverHour;

  /// No description provided for @sectionWeekMonth.
  ///
  /// In en, this message translates to:
  /// **'Week & month'**
  String get sectionWeekMonth;

  /// No description provided for @startOfWeek.
  ///
  /// In en, this message translates to:
  /// **'Start of week'**
  String get startOfWeek;

  /// No description provided for @startOfMonth.
  ///
  /// In en, this message translates to:
  /// **'Start of month'**
  String get startOfMonth;

  /// No description provided for @startOfMonthClamped.
  ///
  /// In en, this message translates to:
  /// **'Days past the 28th are clamped to the last day of shorter months.'**
  String get startOfMonthClamped;

  /// No description provided for @sectionAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get sectionAppearance;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @sectionLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get sectionLanguage;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @systemDefault.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get systemDefault;

  /// No description provided for @aboutTitle.
  ///
  /// In en, this message translates to:
  /// **'Muhasaba'**
  String get aboutTitle;

  /// No description provided for @aboutSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A personal deen accountability journal. All data stays on this device.'**
  String get aboutSubtitle;

  /// No description provided for @statsTitle.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get statsTitle;

  /// No description provided for @statsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load stats:\n{error}'**
  String statsLoadError(String error);

  /// No description provided for @perAmal.
  ///
  /// In en, this message translates to:
  /// **'Per amal'**
  String get perAmal;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get thisWeek;

  /// No description provided for @thisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get thisMonth;

  /// No description provided for @totalCompletions.
  ///
  /// In en, this message translates to:
  /// **'total completions'**
  String get totalCompletions;

  /// No description provided for @streakCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get streakCurrent;

  /// No description provided for @streakLongest.
  ///
  /// In en, this message translates to:
  /// **'Longest'**
  String get streakLongest;

  /// No description provided for @ratioWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get ratioWeek;

  /// No description provided for @ratioMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get ratioMonth;

  /// No description provided for @streakDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{day} other{days}}'**
  String streakDays(int count);

  /// No description provided for @streakWeeks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{week} other{weeks}}'**
  String streakWeeks(int count);

  /// No description provided for @streakMonths.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{month} other{months}}'**
  String streakMonths(int count);

  /// No description provided for @frequencyBadgeDaily.
  ///
  /// In en, this message translates to:
  /// **'daily'**
  String get frequencyBadgeDaily;

  /// No description provided for @frequencyBadgeWeekly.
  ///
  /// In en, this message translates to:
  /// **'weekly'**
  String get frequencyBadgeWeekly;

  /// No description provided for @frequencyBadgeMonthly.
  ///
  /// In en, this message translates to:
  /// **'monthly'**
  String get frequencyBadgeMonthly;

  /// No description provided for @statsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No amal yet. Add one on Today to start tracking.'**
  String get statsEmpty;

  /// No description provided for @statsToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get statsToday;

  /// No description provided for @statsThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This Week'**
  String get statsThisWeek;

  /// No description provided for @statsThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get statsThisMonth;

  /// No description provided for @statsAllTime.
  ///
  /// In en, this message translates to:
  /// **'All Time'**
  String get statsAllTime;

  /// No description provided for @statsCustomRange.
  ///
  /// In en, this message translates to:
  /// **'Custom Range'**
  String get statsCustomRange;

  /// No description provided for @statsAllCategories.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get statsAllCategories;

  /// No description provided for @statsAllAmals.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get statsAllAmals;

  /// No description provided for @statsCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get statsCompleted;

  /// No description provided for @statsExpected.
  ///
  /// In en, this message translates to:
  /// **'Expected'**
  String get statsExpected;

  /// No description provided for @statsVsPrevious.
  ///
  /// In en, this message translates to:
  /// **'vs Previous'**
  String get statsVsPrevious;

  /// No description provided for @statsByCategory.
  ///
  /// In en, this message translates to:
  /// **'By Category'**
  String get statsByCategory;

  /// No description provided for @statsPerAmal.
  ///
  /// In en, this message translates to:
  /// **'Per Amal'**
  String get statsPerAmal;

  /// Caption under the period total on an amal with no goal. Lowercase; rendered in small caps-height text.
  ///
  /// In en, this message translates to:
  /// **'total'**
  String get statsTotalCaption;

  /// How many days of the period an amal with no goal was done, e.g. '6/7 days'. done and expectedText are pre-localized digits; expected only drives the plural.
  ///
  /// In en, this message translates to:
  /// **'{done}/{expectedText} {expected, plural, =1{day} other{days}}'**
  String statsDaysFraction(String done, String expectedText, num expected);

  /// No description provided for @statsCurrentStreak.
  ///
  /// In en, this message translates to:
  /// **'Current Streak'**
  String get statsCurrentStreak;

  /// No description provided for @statsBestStreak.
  ///
  /// In en, this message translates to:
  /// **'Best Streak'**
  String get statsBestStreak;

  /// No description provided for @statsTotalDays.
  ///
  /// In en, this message translates to:
  /// **'Total Days'**
  String get statsTotalDays;

  /// No description provided for @statsConsistency.
  ///
  /// In en, this message translates to:
  /// **'Consistency'**
  String get statsConsistency;

  /// No description provided for @statsLast5Weeks.
  ///
  /// In en, this message translates to:
  /// **'Last 5 weeks'**
  String get statsLast5Weeks;

  /// No description provided for @statsDailyBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Daily Breakdown'**
  String get statsDailyBreakdown;

  /// No description provided for @statsCompletionRate.
  ///
  /// In en, this message translates to:
  /// **'Completion rate'**
  String get statsCompletionRate;

  /// Subtitle of the Daily Breakdown card when the bars show amounts, not completion rate
  ///
  /// In en, this message translates to:
  /// **'Amount per day'**
  String get statsAmountPerDay;

  /// Sum of the amounts on screen
  ///
  /// In en, this message translates to:
  /// **'Total {count}'**
  String statsCountTotal(String count);

  /// Average amount per elapsed day, one decimal place
  ///
  /// In en, this message translates to:
  /// **'Avg {amount}/day'**
  String statsCountAvg(String amount);

  /// Largest single day in the period; day is a short weekday in week view, else a short month and day
  ///
  /// In en, this message translates to:
  /// **'Best {count} · {day}'**
  String statsCountBest(String count, String day);

  /// No description provided for @statsFilterTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get statsFilterTime;

  /// No description provided for @statsFilterCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get statsFilterCategory;

  /// No description provided for @statsFilterAmal.
  ///
  /// In en, this message translates to:
  /// **'Amal'**
  String get statsFilterAmal;

  /// No description provided for @statsStreaks.
  ///
  /// In en, this message translates to:
  /// **'Streaks'**
  String get statsStreaks;

  /// No description provided for @statsSelectDateRange.
  ///
  /// In en, this message translates to:
  /// **'Select date range'**
  String get statsSelectDateRange;

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historyTitle;

  /// No description provided for @jumpToDate.
  ///
  /// In en, this message translates to:
  /// **'Jump to date'**
  String get jumpToDate;

  /// No description provided for @historyEmptyDay.
  ///
  /// In en, this message translates to:
  /// **'No amal tracked on {date}'**
  String historyEmptyDay(String date);

  /// No description provided for @streakUnitD.
  ///
  /// In en, this message translates to:
  /// **'d'**
  String get streakUnitD;

  /// No description provided for @streakUnitW.
  ///
  /// In en, this message translates to:
  /// **'w'**
  String get streakUnitW;

  /// No description provided for @streakUnitM.
  ///
  /// In en, this message translates to:
  /// **'m'**
  String get streakUnitM;

  /// No description provided for @mondayShort.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get mondayShort;

  /// No description provided for @tuesdayShort.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get tuesdayShort;

  /// No description provided for @wednesdayShort.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get wednesdayShort;

  /// No description provided for @thursdayShort.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get thursdayShort;

  /// No description provided for @fridayShort.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get fridayShort;

  /// No description provided for @saturdayShort.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get saturdayShort;

  /// No description provided for @sundayShort.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get sundayShort;

  /// No description provided for @mondayFull.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get mondayFull;

  /// No description provided for @tuesdayFull.
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get tuesdayFull;

  /// No description provided for @wednesdayFull.
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get wednesdayFull;

  /// No description provided for @thursdayFull.
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get thursdayFull;

  /// No description provided for @fridayFull.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get fridayFull;

  /// No description provided for @saturdayFull.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get saturdayFull;

  /// No description provided for @sundayFull.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get sundayFull;

  /// No description provided for @hadith0.
  ///
  /// In en, this message translates to:
  /// **'\"The most beloved deeds to Allah are those done consistently, even if small.\"\n— Bukhari & Muslim'**
  String get hadith0;

  /// No description provided for @hadith2.
  ///
  /// In en, this message translates to:
  /// **'\"When the son of Adam dies, his deeds come to an end except three: ongoing charity, beneficial knowledge, or a righteous child who prays for him.\"\n— Muslim'**
  String get hadith2;

  /// No description provided for @hadith3.
  ///
  /// In en, this message translates to:
  /// **'\"Whoever prays the two cool prayers (Fajr and Asr) will enter Paradise.\"\n— Bukhari'**
  String get hadith3;

  /// No description provided for @hadith4.
  ///
  /// In en, this message translates to:
  /// **'\"Allah does not look at your appearance or your wealth, but He looks at your hearts and your deeds.\"\n— Muslim'**
  String get hadith4;

  /// No description provided for @hadith6.
  ///
  /// In en, this message translates to:
  /// **'\"Make things easy and do not make them difficult; give glad tidings and do not scare people away.\"\n— Bukhari'**
  String get hadith6;

  /// No description provided for @hadith7.
  ///
  /// In en, this message translates to:
  /// **'\"He who treads a path in search of knowledge, Allah will make easy for him the path to Paradise.\"\n— Muslim'**
  String get hadith7;

  /// No description provided for @hadith8.
  ///
  /// In en, this message translates to:
  /// **'\"Charity does not decrease wealth.\"\n— Muslim'**
  String get hadith8;

  /// No description provided for @hadith9.
  ///
  /// In en, this message translates to:
  /// **'\"The strong believer is better and more beloved to Allah than the weak believer, while there is good in both.\"\n— Muslim'**
  String get hadith9;

  /// No description provided for @hadith10.
  ///
  /// In en, this message translates to:
  /// **'\"Whoever says \'SubhanAllah wa bihamdihi\' a hundred times a day will have his sins forgiven even if they were like the foam of the sea.\"\n— Bukhari & Muslim'**
  String get hadith10;

  /// No description provided for @hadith12.
  ///
  /// In en, this message translates to:
  /// **'\"Whoever recites Ayat al-Kursi after every obligatory prayer, nothing prevents him from entering Paradise except death.\"\n— Nasa\'i'**
  String get hadith12;

  /// No description provided for @hadith13.
  ///
  /// In en, this message translates to:
  /// **'\"A good word is charity.\"\n— Bukhari & Muslim'**
  String get hadith13;

  /// No description provided for @hadith14.
  ///
  /// In en, this message translates to:
  /// **'\"Whoever believes in Allah and the Last Day, let him speak good or remain silent.\"\n— Bukhari & Muslim'**
  String get hadith14;

  /// No description provided for @hadith15.
  ///
  /// In en, this message translates to:
  /// **'\"The one who looks after a widow or a poor person is like a warrior in the cause of Allah.\"\n— Bukhari & Muslim'**
  String get hadith15;

  /// No description provided for @hadith16.
  ///
  /// In en, this message translates to:
  /// **'\"Smiling at your brother is an act of charity.\"\n— Tirmidhi'**
  String get hadith16;

  /// No description provided for @hadith17.
  ///
  /// In en, this message translates to:
  /// **'\"The best among you are those who learn the Quran and teach it.\"\n— Bukhari'**
  String get hadith17;

  /// No description provided for @hadith18.
  ///
  /// In en, this message translates to:
  /// **'\"No one has eaten better food than what he earns from the work of his own hands.\"\n— Bukhari'**
  String get hadith18;

  /// No description provided for @hadith19.
  ///
  /// In en, this message translates to:
  /// **'\"Allah is gentle and loves gentleness in all things.\"\n— Bukhari & Muslim'**
  String get hadith19;

  /// No description provided for @historyDayCompleted.
  ///
  /// In en, this message translates to:
  /// **'{completed} of {total} completed'**
  String historyDayCompleted(String completed, String total);

  /// No description provided for @settingsSchedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get settingsSchedule;

  /// No description provided for @settingsAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearance;

  /// No description provided for @settingsAboutTagline.
  ///
  /// In en, this message translates to:
  /// **'Your daily deen companion'**
  String get settingsAboutTagline;

  /// No description provided for @settingsRolloverSub.
  ///
  /// In en, this message translates to:
  /// **'When the day resets'**
  String get settingsRolloverSub;

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAbout;

  /// No description provided for @settingsVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get settingsVersion;

  /// No description provided for @settingsDeveloper.
  ///
  /// In en, this message translates to:
  /// **'Developer'**
  String get settingsDeveloper;

  /// No description provided for @settingsSupport.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get settingsSupport;

  /// No description provided for @settingsRate.
  ///
  /// In en, this message translates to:
  /// **'Rate the app'**
  String get settingsRate;

  /// No description provided for @settingsContact.
  ///
  /// In en, this message translates to:
  /// **'Contact us'**
  String get settingsContact;

  /// No description provided for @settingsReportBug.
  ///
  /// In en, this message translates to:
  /// **'Report a bug'**
  String get settingsReportBug;

  /// No description provided for @settingsRequestFeature.
  ///
  /// In en, this message translates to:
  /// **'Request a feature'**
  String get settingsRequestFeature;

  /// No description provided for @settingsSupportFallback.
  ///
  /// In en, this message translates to:
  /// **'Could not open mail. Please email {email}.'**
  String settingsSupportFallback(String email);

  /// Dialog shown when no mail composer opens from Write to us, Contact us, Report a bug or Request a feature
  ///
  /// In en, this message translates to:
  /// **'You can email us at {email}.'**
  String mailFallbackBody(String email);

  /// Dialog button that copies the support email address
  ///
  /// In en, this message translates to:
  /// **'Copy address'**
  String get mailFallbackCopy;

  /// Replaces the Copy address label once the address is copied
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get mailFallbackCopied;

  /// Dialog button that opens the phone's default mail app with the email prefilled
  ///
  /// In en, this message translates to:
  /// **'Open mail app'**
  String get mailFallbackOpenApp;

  /// No description provided for @settingsPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get settingsPrivacyPolicy;

  /// No description provided for @settingsPrivacyOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the privacy policy.'**
  String get settingsPrivacyOpenFailed;

  /// No description provided for @hadith20.
  ///
  /// In en, this message translates to:
  /// **'\"Whoever fasts Ramadan out of faith and seeking reward, his past sins will be forgiven.\"\n— Bukhari & Muslim'**
  String get hadith20;

  /// No description provided for @hadith22.
  ///
  /// In en, this message translates to:
  /// **'\"The supplication between the adhan and iqamah is not rejected.\"\n— Abu Dawud'**
  String get hadith22;

  /// No description provided for @hadith23.
  ///
  /// In en, this message translates to:
  /// **'\"Whoever builds a mosque for Allah, Allah will build for him a house in Paradise.\"\n— Bukhari & Muslim'**
  String get hadith23;

  /// No description provided for @hadith24.
  ///
  /// In en, this message translates to:
  /// **'\"The best rows for men are the first rows, and the best rows for women are the last rows.\"\n— Muslim'**
  String get hadith24;

  /// No description provided for @hadith25.
  ///
  /// In en, this message translates to:
  /// **'\"Fasting is a shield from the Hellfire.\"\n— Nasa\'i'**
  String get hadith25;

  /// No description provided for @hadith26.
  ///
  /// In en, this message translates to:
  /// **'\"Whoever prays twelve rak\'ahs of Sunnah, a house will be built for him in Paradise.\"\n— Muslim'**
  String get hadith26;

  /// No description provided for @hadith27.
  ///
  /// In en, this message translates to:
  /// **'\"The one who is proficient in the Quran will be with the noble angels.\"\n— Bukhari & Muslim'**
  String get hadith27;

  /// No description provided for @hadith29.
  ///
  /// In en, this message translates to:
  /// **'\"The best of charity is giving water to drink.\"\n— Ahmad'**
  String get hadith29;

  /// No description provided for @hadith30.
  ///
  /// In en, this message translates to:
  /// **'\"Whoever removes a hardship from a believer, Allah will remove a hardship from him on the Day of Judgment.\"\n— Muslim'**
  String get hadith30;

  /// No description provided for @hadith32.
  ///
  /// In en, this message translates to:
  /// **'\"Modesty is part of faith.\"\n— Bukhari & Muslim'**
  String get hadith32;

  /// No description provided for @hadith34.
  ///
  /// In en, this message translates to:
  /// **'\"Whoever is patient, Allah will give him patience.\"\n— Bukhari & Muslim'**
  String get hadith34;

  /// No description provided for @hadith36.
  ///
  /// In en, this message translates to:
  /// **'\"None of you truly believes until he loves for his brother what he loves for himself.\"\n— Bukhari & Muslim'**
  String get hadith36;

  /// No description provided for @hadith37.
  ///
  /// In en, this message translates to:
  /// **'\"Feed the hungry, visit the sick, and free the captives.\"\n— Bukhari'**
  String get hadith37;

  /// No description provided for @hadith38.
  ///
  /// In en, this message translates to:
  /// **'\"The strong person is not the one who wrestles, but the one who controls himself in anger.\"\n— Bukhari & Muslim'**
  String get hadith38;

  /// No description provided for @hadith40.
  ///
  /// In en, this message translates to:
  /// **'\"Say \'SubhanAllah\', \'Alhamdulillah\', and \'Allahu Akbar\' thirty-three times each after every prayer.\"\n— Muslim'**
  String get hadith40;

  /// No description provided for @hadith41.
  ///
  /// In en, this message translates to:
  /// **'\"The best dhikr is La ilaha illallah.\"\n— Tirmidhi'**
  String get hadith41;

  /// No description provided for @hadith42.
  ///
  /// In en, this message translates to:
  /// **'\"There are two blessings which many people waste: health and free time.\"\n— Bukhari'**
  String get hadith42;

  /// No description provided for @hadith43.
  ///
  /// In en, this message translates to:
  /// **'\"Make use of five before five: youth before old age, health before sickness, wealth before poverty, free time before busyness, and life before death.\"\n— Hakim'**
  String get hadith43;

  /// No description provided for @hadith44.
  ///
  /// In en, this message translates to:
  /// **'\"Whoever recites Surah Al-Ikhlas ten times, Allah will build for him a house in Paradise.\"\n— Ahmad'**
  String get hadith44;

  /// No description provided for @hadith45.
  ///
  /// In en, this message translates to:
  /// **'\"The best prayer after the obligatory prayers is the night prayer.\"\n— Muslim'**
  String get hadith45;

  /// No description provided for @hadith46.
  ///
  /// In en, this message translates to:
  /// **'\"Charity extinguishes sins as water extinguishes fire.\"\n— Tirmidhi'**
  String get hadith46;

  /// No description provided for @hadith47.
  ///
  /// In en, this message translates to:
  /// **'\"The one who maintains family ties is not the one who reciprocates. It is the one who maintains them even when cut off.\"\n— Bukhari'**
  String get hadith47;

  /// No description provided for @hadith49.
  ///
  /// In en, this message translates to:
  /// **'\"Whoever eats food and says: \'Praise be to Allah who has fed me this and provided it without any power or strength on my part,\' his past sins will be forgiven.\"\n— Tirmidhi'**
  String get hadith49;

  /// No description provided for @hadith53.
  ///
  /// In en, this message translates to:
  /// **'\"Do not belittle any good deed, even meeting your brother with a cheerful face.\"\n— Muslim'**
  String get hadith53;

  /// No description provided for @hadith54.
  ///
  /// In en, this message translates to:
  /// **'\"The best of you are those who are best to their families.\"\n— Tirmidhi'**
  String get hadith54;

  /// No description provided for @hadith55.
  ///
  /// In en, this message translates to:
  /// **'\"Whoever recites the last two verses of Surah Al-Baqarah at night, they will suffice him.\"\n— Bukhari & Muslim'**
  String get hadith55;

  /// No description provided for @hadith56.
  ///
  /// In en, this message translates to:
  /// **'\"The world is a provision, and the best provision is a righteous wife.\"\n— Muslim'**
  String get hadith56;

  /// No description provided for @hadith57.
  ///
  /// In en, this message translates to:
  /// **'\"Three supplications are never rejected: the supplication of a fasting person, a just ruler, and the oppressed.\"\n— Tirmidhi'**
  String get hadith57;

  /// No description provided for @hadith58.
  ///
  /// In en, this message translates to:
  /// **'\"Whoever sends blessings upon me once, Allah will send blessings upon him tenfold.\"\n— Muslim'**
  String get hadith58;

  /// No description provided for @hadith65.
  ///
  /// In en, this message translates to:
  /// **'\"The believer is the mirror of the believer.\"\n— Abu Dawud'**
  String get hadith65;

  /// No description provided for @hadith66.
  ///
  /// In en, this message translates to:
  /// **'\"Truthfulness leads to righteousness, and righteousness leads to Paradise.\"\n— Bukhari & Muslim'**
  String get hadith66;

  /// No description provided for @hadith67.
  ///
  /// In en, this message translates to:
  /// **'\"Return the trust to the one who entrusted you, and do not betray the one who betrayed you.\"\n— Abu Dawud & Tirmidhi'**
  String get hadith67;

  /// No description provided for @hadith68.
  ///
  /// In en, this message translates to:
  /// **'\"No fatigue, disease, sorrow, sadness, hurt, or distress befalls a Muslim, even a prick of a thorn, except that Allah removes some of his sins thereby.\"\n— Bukhari & Muslim'**
  String get hadith68;

  /// No description provided for @hadith69.
  ///
  /// In en, this message translates to:
  /// **'\"The supplication of a Muslim for his brother in his absence is always answered.\"\n— Muslim'**
  String get hadith69;

  /// No description provided for @hadith70.
  ///
  /// In en, this message translates to:
  /// **'\"Whoever asks Allah for Paradise three times, Paradise says: O Allah, admit him to Paradise.\"\n— Tirmidhi'**
  String get hadith70;

  /// No description provided for @hadith71.
  ///
  /// In en, this message translates to:
  /// **'\"The most virtuous fast after Ramadan is fasting in the month of Allah, Muharram.\"\n— Muslim'**
  String get hadith71;

  /// No description provided for @hadith72.
  ///
  /// In en, this message translates to:
  /// **'\"Whoever performs Hajj and does not commit any obscenity or sin returns like the day his mother bore him.\"\n— Bukhari & Muslim'**
  String get hadith72;

  /// No description provided for @hadith73.
  ///
  /// In en, this message translates to:
  /// **'\"Umrah to Umrah is an expiation for what is between them.\"\n— Bukhari & Muslim'**
  String get hadith73;

  /// No description provided for @hadith74.
  ///
  /// In en, this message translates to:
  /// **'\"Hasten to do good deeds before trials come like portions of a dark night.\"\n— Muslim'**
  String get hadith74;

  /// No description provided for @hadith75.
  ///
  /// In en, this message translates to:
  /// **'\"The two rak\'ahs of Fajr are better than the world and everything in it.\"\n— Muslim'**
  String get hadith75;

  /// No description provided for @hadith77.
  ///
  /// In en, this message translates to:
  /// **'\"If you relied on Allah as He should be relied upon, He would provide for you as He provides for the birds.\"\n— Tirmidhi'**
  String get hadith77;

  /// No description provided for @hadith78.
  ///
  /// In en, this message translates to:
  /// **'\"Whoever visits a sick person is in the harvest of Paradise until he returns.\"\n— Muslim'**
  String get hadith78;

  /// No description provided for @hadith79.
  ///
  /// In en, this message translates to:
  /// **'\"Spread peace, feed the hungry, and pray at night when others sleep — you will enter Paradise in peace.\"\n— Tirmidhi'**
  String get hadith79;

  /// No description provided for @hadith80.
  ///
  /// In en, this message translates to:
  /// **'\"Whoever is not grateful to people is not grateful to Allah.\"\n— Tirmidhi'**
  String get hadith80;

  /// No description provided for @hadith81.
  ///
  /// In en, this message translates to:
  /// **'\"Envy is not permissible except in two cases: a man to whom Allah has given wealth and he spends it in the right way, and a man to whom Allah has given wisdom and he judges and teaches with it.\"\n— Bukhari & Muslim'**
  String get hadith81;

  /// No description provided for @hadith82.
  ///
  /// In en, this message translates to:
  /// **'\"A person is upon the religion of his close friend, so let each of you look at whom he befriends.\"\n— Abu Dawud & Tirmidhi'**
  String get hadith82;

  /// No description provided for @hadith85.
  ///
  /// In en, this message translates to:
  /// **'\"Whoever leaves something for the sake of Allah, Allah will replace it with something better.\"\n— Ahmad'**
  String get hadith85;

  /// No description provided for @hadith86.
  ///
  /// In en, this message translates to:
  /// **'\"Whoever conceals the faults of a Muslim, Allah will conceal his faults on the Day of Judgment.\"\n— Bukhari & Muslim'**
  String get hadith86;

  /// No description provided for @hadith87.
  ///
  /// In en, this message translates to:
  /// **'\"Be in this world as if you were a stranger or a traveler.\"\n— Bukhari'**
  String get hadith87;

  /// No description provided for @hadith88.
  ///
  /// In en, this message translates to:
  /// **'\"Whoever makes it easy for someone in difficulty, Allah will make it easy for him in this world and the hereafter.\"\n— Muslim'**
  String get hadith88;

  /// No description provided for @hadith89.
  ///
  /// In en, this message translates to:
  /// **'\"The reward of deeds depends upon the intentions.\"\n— Bukhari & Muslim'**
  String get hadith89;

  /// No description provided for @hadith90.
  ///
  /// In en, this message translates to:
  /// **'\"Avoid suspicion, for suspicion is the most false of speech.\"\n— Bukhari & Muslim'**
  String get hadith90;

  /// No description provided for @hadith93.
  ///
  /// In en, this message translates to:
  /// **'\"Eat together and mention the name of Allah, and it will be blessed for you.\"\n— Abu Dawud'**
  String get hadith93;

  /// No description provided for @hadith94.
  ///
  /// In en, this message translates to:
  /// **'\"No people sit remembering Allah except that the angels surround them, mercy covers them, and tranquility descends upon them.\"\n— Muslim'**
  String get hadith94;

  /// No description provided for @hadith95.
  ///
  /// In en, this message translates to:
  /// **'\"Allah does not increase a servant, through forgiving others, except in honor.\"\n— Muslim'**
  String get hadith95;

  /// No description provided for @hadith96.
  ///
  /// In en, this message translates to:
  /// **'\"Tie your camel and then put your trust in Allah.\"\n— Tirmidhi'**
  String get hadith96;

  /// No description provided for @hadith97.
  ///
  /// In en, this message translates to:
  /// **'\"Wondrous is the affair of the believer — everything is good for him.\"\n— Muslim'**
  String get hadith97;

  /// No description provided for @hadith98.
  ///
  /// In en, this message translates to:
  /// **'\"A Muslim is a brother to a Muslim: he does not wrong him, nor abandon him, nor despise him.\"\n— Muslim'**
  String get hadith98;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @deleteAmalConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove from tracking?'**
  String get deleteAmalConfirmTitle;

  /// No description provided for @deleteAmalConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" will be hidden from your list. Your history is kept.'**
  String deleteAmalConfirmBody(String title);

  /// No description provided for @genericError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get genericError;

  /// No description provided for @notificationChannelName.
  ///
  /// In en, this message translates to:
  /// **'Amal reminders'**
  String get notificationChannelName;

  /// No description provided for @notificationChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Daily reminders for your tracked amal.'**
  String get notificationChannelDescription;

  /// No description provided for @invalidAmalId.
  ///
  /// In en, this message translates to:
  /// **'Invalid amal id'**
  String get invalidAmalId;

  /// No description provided for @tutorialSettingsRow.
  ///
  /// In en, this message translates to:
  /// **'How to use Muhasaba'**
  String get tutorialSettingsRow;

  /// No description provided for @tutorialSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get tutorialSkip;

  /// No description provided for @tutorialNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get tutorialNext;

  /// No description provided for @tutorialDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get tutorialDone;

  /// No description provided for @tutorialTapTitle.
  ///
  /// In en, this message translates to:
  /// **'Tap to complete'**
  String get tutorialTapTitle;

  /// No description provided for @tutorialTapBody.
  ///
  /// In en, this message translates to:
  /// **'One tap marks an amal done for today. Tap again to undo.'**
  String get tutorialTapBody;

  /// No description provided for @tutorialEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Double-tap to edit'**
  String get tutorialEditTitle;

  /// No description provided for @tutorialEditBody.
  ///
  /// In en, this message translates to:
  /// **'Opens the edit form — rename it, or change how often it repeats.'**
  String get tutorialEditBody;

  /// No description provided for @tutorialReorderTitle.
  ///
  /// In en, this message translates to:
  /// **'Press and hold to reorder'**
  String get tutorialReorderTitle;

  /// No description provided for @tutorialReorderBody.
  ///
  /// In en, this message translates to:
  /// **'Hold a row, then drag it. Your order is saved.'**
  String get tutorialReorderBody;

  /// No description provided for @tutorialRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Swipe to remove'**
  String get tutorialRemoveTitle;

  /// No description provided for @tutorialRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'Swipe the row aside to hide it for today, or stop tracking it.'**
  String get tutorialRemoveBody;

  /// No description provided for @tutorialCountTitle.
  ///
  /// In en, this message translates to:
  /// **'Counting repetitions'**
  String get tutorialCountTitle;

  /// No description provided for @tutorialCountBody.
  ///
  /// In en, this message translates to:
  /// **'For amal with a target above one, use − and + for each repetition.'**
  String get tutorialCountBody;

  /// No description provided for @tutorialViewTitle.
  ///
  /// In en, this message translates to:
  /// **'Group or flatten'**
  String get tutorialViewTitle;

  /// No description provided for @tutorialViewBody.
  ///
  /// In en, this message translates to:
  /// **'Switch between grouping by category and one flat list.'**
  String get tutorialViewBody;

  /// Tutorial step title over the Today app-bar button that opens the Amal Library
  ///
  /// In en, this message translates to:
  /// **'Add ready-made amals'**
  String get tutorialLibraryTitle;

  /// Tutorial step body for that button; + is the add button on each row of the Amal Library
  ///
  /// In en, this message translates to:
  /// **'Browse the Amal Library by category, then tap + to add one to Today.'**
  String get tutorialLibraryBody;

  /// No description provided for @tutorialChallengeLogTitle.
  ///
  /// In en, this message translates to:
  /// **'Tap to log today'**
  String get tutorialChallengeLogTitle;

  /// No description provided for @tutorialChallengeLogBody.
  ///
  /// In en, this message translates to:
  /// **'One tap records today. For a counted challenge, each tap adds one step.'**
  String get tutorialChallengeLogBody;

  /// No description provided for @tutorialChallengeOpenTitle.
  ///
  /// In en, this message translates to:
  /// **'Double-tap to open'**
  String get tutorialChallengeOpenTitle;

  /// No description provided for @tutorialChallengeOpenBody.
  ///
  /// In en, this message translates to:
  /// **'Opens the challenge — see every day, fix one you missed, or delete it.'**
  String get tutorialChallengeOpenBody;

  /// No description provided for @tutorialChallengeDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Swipe the card aside to delete the challenge.'**
  String get tutorialChallengeDeleteBody;

  /// No description provided for @tutorialChallengeAmountTitle.
  ///
  /// In en, this message translates to:
  /// **'Logging an exact amount'**
  String get tutorialChallengeAmountTitle;

  /// No description provided for @tutorialChallengeAmountBody.
  ///
  /// In en, this message translates to:
  /// **'Use − and + to step, or tap the number to type an exact amount.'**
  String get tutorialChallengeAmountBody;

  /// No description provided for @challengeOpenDetailsAction.
  ///
  /// In en, this message translates to:
  /// **'Open challenge details'**
  String get challengeOpenDetailsAction;

  /// Section header above in-progress challenges
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get challengesActive;

  /// Section header above finished or expired challenges
  ///
  /// In en, this message translates to:
  /// **'Past'**
  String get challengesPast;

  /// Strip on the Active tab announcing challenges that just moved to Past. Tapping it opens the Past tab.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Finished {title}} other{Finished {count} challenges — {title} most recently}}'**
  String challengeJustFinished(int count, String title);

  /// Past tab section header above challenges whose deadline passed unmet. challengeEnded takes arguments so it cannot be reused here.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get challengeSectionEnded;

  /// Empty state on the Challenge screen's Past tab
  ///
  /// In en, this message translates to:
  /// **'Nothing finished yet.'**
  String get challengesPastEmpty;

  /// Empty-state heading on the Challenge tab
  ///
  /// In en, this message translates to:
  /// **'No challenges yet'**
  String get challengesEmptyTitle;

  /// Empty-state explanation of what a challenge is
  ///
  /// In en, this message translates to:
  /// **'Set yourself a goal — like 20 rakah in 7 days — and track it here.'**
  String get challengesEmptyBody;

  /// App bar title when editing an existing challenge
  ///
  /// In en, this message translates to:
  /// **'Edit challenge'**
  String get editChallenge;

  /// Destructive action in the challenge detail screen
  ///
  /// In en, this message translates to:
  /// **'Delete challenge'**
  String get deleteChallenge;

  /// Confirmation dialog body before deleting a challenge
  ///
  /// In en, this message translates to:
  /// **'Delete this challenge and all its logged progress?'**
  String get deleteChallengeConfirm;

  /// Form question above the two challenge-shape cards
  ///
  /// In en, this message translates to:
  /// **'What kind of challenge is this?'**
  String get challengeShapeQuestion;

  /// Challenge shape: a cumulative total, e.g. 1000 salawat
  ///
  /// In en, this message translates to:
  /// **'A total to reach'**
  String get challengeShapeTotal;

  /// Explanatory line under the 'a total to reach' shape card
  ///
  /// In en, this message translates to:
  /// **'1000 salawat, 30 juz. You log amounts and it counts up.'**
  String get challengeShapeTotalBody;

  /// Challenge shape: one check-in per day, amount irrelevant
  ///
  /// In en, this message translates to:
  /// **'A day-by-day streak'**
  String get challengeShapeStreak;

  /// Explanatory line under the 'day-by-day streak' shape card
  ///
  /// In en, this message translates to:
  /// **'Tahajjud, Fajr in jamaah. One tick a day, the amount doesn\'t matter.'**
  String get challengeShapeStreakBody;

  /// Form field label for the number to reach
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get challengeTargetLabel;

  /// Validation error for an empty or zero target
  ///
  /// In en, this message translates to:
  /// **'Enter a target above zero'**
  String get challengeTargetRequired;

  /// Form field label for a user-typed unit like rakah
  ///
  /// In en, this message translates to:
  /// **'Unit (optional)'**
  String get challengeUnitLabel;

  /// Placeholder examples for the unit field
  ///
  /// In en, this message translates to:
  /// **'rakah, pages, times'**
  String get challengeUnitHint;

  /// Form label above the chips choosing how much one tap of the stepper adds
  ///
  /// In en, this message translates to:
  /// **'One tap adds'**
  String get challengeOneTapAdds;

  /// Form question for a streak challenge's day target
  ///
  /// In en, this message translates to:
  /// **'How many days?'**
  String get challengeHowManyDays;

  /// Form question for a total challenge's amount and unit
  ///
  /// In en, this message translates to:
  /// **'Reach how much?'**
  String get challengeReachHowMuch;

  /// Form label above the streak window selector
  ///
  /// In en, this message translates to:
  /// **'Spread over'**
  String get challengeSpreadOver;

  /// Streak window option: the window equals the day target, so the streak must be kept every day
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get challengeSpreadEveryDay;

  /// Streak window option: allow more days than the target, so some can be missed
  ///
  /// In en, this message translates to:
  /// **'A longer window'**
  String get challengeSpreadLonger;

  /// Form label above the total challenge's deadline selector
  ///
  /// In en, this message translates to:
  /// **'By when?'**
  String get challengeByWhen;

  /// Window type: finish within a number of days from the start
  ///
  /// In en, this message translates to:
  /// **'Finish within'**
  String get challengeWindowDuration;

  /// Deadline option: finish by an explicitly picked last day
  ///
  /// In en, this message translates to:
  /// **'By a date'**
  String get challengeByDate;

  /// Resolved challenge window when there is no pace to report yet
  ///
  /// In en, this message translates to:
  /// **'{start} to {end}'**
  String challengePlanRange(String start, String end);

  /// Resolved plan for a streak whose window exactly matches its day target
  ///
  /// In en, this message translates to:
  /// **'{start} to {end} · one a day, every day'**
  String challengePlanExact(String start, String end);

  /// Resolved plan for a streak with a window longer than its day target. target, window and slack are already-localized numbers; targetCount and windowCount only select plural forms, so the noun can agree with whichever number it follows in your language.
  ///
  /// In en, this message translates to:
  /// **'{start} to {end} · {target} of {window} {windowCount, plural, =1{day} other{days}} — {slack} you can miss'**
  String challengePlanSlack(
    String start,
    String end,
    String target,
    String window,
    String slack,
    num targetCount,
    num windowCount,
  );

  /// Resolved plan for a total challenge with a deadline
  ///
  /// In en, this message translates to:
  /// **'{start} to {end} · about {rate} a day'**
  String challengePlanRate(String start, String end, String rate);

  /// Resolved plan for a challenge with no deadline
  ///
  /// In en, this message translates to:
  /// **'Starts {start} · no deadline'**
  String challengePlanOpen(String start);

  /// Warning when a streak's day target exceeds its window. target and window are already-localized numbers; targetCount and windowCount only select plural forms.
  ///
  /// In en, this message translates to:
  /// **'{target} {targetCount, plural, =1{day} other{days}} can\'t fit in {window} {windowCount, plural, =1{day} other{days}} — a streak counts one a day.'**
  String challengeTooTight(
    String target,
    String window,
    num targetCount,
    num windowCount,
  );

  /// Length of the challenge window
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{count} day} other{{count} days}}'**
  String challengeDurationLabel(int count);

  /// Form label for the challenge start date
  ///
  /// In en, this message translates to:
  /// **'Starts'**
  String get challengeStartDate;

  /// Form label for the challenge end date, inclusive
  ///
  /// In en, this message translates to:
  /// **'Ends'**
  String get challengeEndDate;

  /// Progress line for a count challenge, e.g. 8 of 20 rakah
  ///
  /// In en, this message translates to:
  /// **'{done} of {target} {unit}'**
  String challengeProgressCount(String done, String target, String unit);

  /// Progress line when the challenge has no unit
  ///
  /// In en, this message translates to:
  /// **'{done} of {target}'**
  String challengeProgressPlain(String done, String target);

  /// Progress line for a day-count challenge
  ///
  /// In en, this message translates to:
  /// **'{done} of {target} days'**
  String challengeProgressDays(String done, String target);

  /// Time remaining in the challenge window
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day left} other{{count} days left}}'**
  String challengeDaysLeft(int count);

  /// Pace chip for an open-ended challenge
  ///
  /// In en, this message translates to:
  /// **'No deadline'**
  String get challengeNoDeadline;

  /// Pace chip when the challenge is on schedule
  ///
  /// In en, this message translates to:
  /// **'On track · {rate}/day'**
  String challengeOnTrack(String rate);

  /// Pace chip when more than one day's share behind
  ///
  /// In en, this message translates to:
  /// **'Behind · {rate}/day to finish'**
  String challengeBehind(String rate);

  /// Pace chip on the final day of the window
  ///
  /// In en, this message translates to:
  /// **'Last day · {remaining} left'**
  String challengeLastDay(String remaining);

  /// Pace chip once the target is met
  ///
  /// In en, this message translates to:
  /// **'Target reached'**
  String get challengeReached;

  /// Status label on a finished challenge — used both as a chip and as the Past tab's section header
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get challengeCompleted;

  /// Chip on an expired challenge showing final progress
  ///
  /// In en, this message translates to:
  /// **'Ended · {done} of {target}'**
  String challengeEnded(String done, String target);

  /// Dialog title when a challenge window closes unmet
  ///
  /// In en, this message translates to:
  /// **'Challenge ended'**
  String get challengeExpiredTitle;

  /// Dialog body showing the final progress of an expired challenge
  ///
  /// In en, this message translates to:
  /// **'{title} ended at {done} of {target}.'**
  String challengeExpiredBody(String title, String done, String target);

  /// Expiry action: push the deadline out
  ///
  /// In en, this message translates to:
  /// **'Extend'**
  String get challengeExtend;

  /// Expiry action: begin a fresh challenge with the same settings
  ///
  /// In en, this message translates to:
  /// **'Start again'**
  String get challengeRestart;

  /// Expiry action: accept the result and file it away
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get challengeArchive;

  /// Detail-screen section header above per-day entries
  ///
  /// In en, this message translates to:
  /// **'Daily log'**
  String get challengeDailyBreakdown;

  /// Notification sent when a challenge falls behind pace
  ///
  /// In en, this message translates to:
  /// **'{title}: {rate} a day to finish on time.'**
  String challengeNudgeBody(String title, String rate);

  /// Notification sent on the final day of a challenge window
  ///
  /// In en, this message translates to:
  /// **'{title}: last day — {remaining} to go.'**
  String challengeLastDayBody(String title, String remaining);

  /// Form group header: name, icon and category of the challenge
  ///
  /// In en, this message translates to:
  /// **'The goal'**
  String get challengeGroupGoal;

  /// Form group header: which kind of challenge this is
  ///
  /// In en, this message translates to:
  /// **'Shape'**
  String get challengeGroupShape;

  /// Form group header: the target, the window and the per-tap step
  ///
  /// In en, this message translates to:
  /// **'The plan'**
  String get challengeGroupPlan;

  /// Form group header: the per-challenge daily reminder
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get challengeGroupReminders;

  /// Label above the live preview of the challenge being created
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get challengePreview;

  /// Challenge template: pray Tahajjud on 40 nights
  ///
  /// In en, this message translates to:
  /// **'40 nights Tahajjud'**
  String get challengeTmplTahajjud;

  /// Challenge template: send 1000 salawat, no time limit
  ///
  /// In en, this message translates to:
  /// **'1000 Salawat'**
  String get challengeTmplSalawat;

  /// Challenge template: complete a full reading of the Quran (30 juz) in 30 days
  ///
  /// In en, this message translates to:
  /// **'Khatm in 30 days'**
  String get challengeTmplKhatm;

  /// Challenge template: pray Fajr in congregation for 30 days
  ///
  /// In en, this message translates to:
  /// **'30 days Fajr in jamaah'**
  String get challengeTmplFajrJamaah;

  /// Challenge template: give charity on 30 days
  ///
  /// In en, this message translates to:
  /// **'Sadaqah 30 days'**
  String get challengeTmplSadaqah;

  /// Challenge Library: pray all five daily prayers in congregation for 40 days in a row
  ///
  /// In en, this message translates to:
  /// **'40 days, all prayers in jamaah'**
  String get challengeTmplJamaah40;

  /// Challenge Library: pray all five daily prayers on time for 30 days in a row
  ///
  /// In en, this message translates to:
  /// **'30 days, all five on time'**
  String get challengeTmplOnTime;

  /// Challenge Library: pray the twelve daily Sunnah (rawatib) rak'ahs for 30 days in a row
  ///
  /// In en, this message translates to:
  /// **'30 days of the 12 Sunnah rak\'ahs'**
  String get challengeTmplRawatib;

  /// Challenge Library: pray Taraweeh on every night of Ramadan
  ///
  /// In en, this message translates to:
  /// **'Taraweeh every night of Ramadan'**
  String get challengeTmplTaraweeh;

  /// Challenge Library: night prayer on each of the last ten nights of Ramadan
  ///
  /// In en, this message translates to:
  /// **'Qiyam in the last ten nights'**
  String get challengeTmplLastTenQiyam;

  /// Challenge Library: seek Allah's forgiveness (e.g. a hundred times) every day for 30 days
  ///
  /// In en, this message translates to:
  /// **'30 days of istighfar'**
  String get challengeTmplIstighfar;

  /// Challenge Library: say the morning and evening adhkar every day for 40 days
  ///
  /// In en, this message translates to:
  /// **'40 days of morning & evening adhkar'**
  String get challengeTmplAdhkar;

  /// Challenge Library: learn 30 everyday duas (e.g. from Hisn al-Muslim), about one a day
  ///
  /// In en, this message translates to:
  /// **'Learn 30 duas'**
  String get challengeTmplLearnDuas;

  /// Challenge Library: complete a full reading of the Quran (604 pages) within a year
  ///
  /// In en, this message translates to:
  /// **'Khatm in a year'**
  String get challengeTmplKhatmYear;

  /// Challenge Library: memorise Surah al-Mulk (30 ayat), about an ayah a day
  ///
  /// In en, this message translates to:
  /// **'Memorise Surah al-Mulk'**
  String get challengeTmplMulk;

  /// Challenge Library: memorise the 30th juz of the Quran (its 37 short surahs)
  ///
  /// In en, this message translates to:
  /// **'Memorise Juz \'Amma'**
  String get challengeTmplJuzAmma;

  /// Challenge Library: read some Quran every day for 40 days in a row
  ///
  /// In en, this message translates to:
  /// **'40 days with the Quran'**
  String get challengeTmplQuran40;

  /// Challenge Library: fast every day of Ramadan
  ///
  /// In en, this message translates to:
  /// **'Fast all of Ramadan'**
  String get challengeTmplRamadan;

  /// Challenge Library: fast six days in the month of Shawwal
  ///
  /// In en, this message translates to:
  /// **'Six days of Shawwal'**
  String get challengeTmplShawwal;

  /// Challenge Library: fast the first nine days of Dhul Hijjah
  ///
  /// In en, this message translates to:
  /// **'First nine days of Dhul Hijjah'**
  String get challengeTmplDhulHijjah;

  /// Challenge Library: make up (qada) the Ramadan fasts that were missed
  ///
  /// In en, this message translates to:
  /// **'Make up missed fasts'**
  String get challengeTmplMakeUpFasts;

  /// Challenge Library: give charity on each of the last ten nights of Ramadan
  ///
  /// In en, this message translates to:
  /// **'Sadaqah on the last ten nights'**
  String get challengeTmplLastTenSadaqah;

  /// Challenge Library: memorise Imam an-Nawawi's collection of forty hadith
  ///
  /// In en, this message translates to:
  /// **'Memorise an-Nawawi\'s 40 Hadith'**
  String get challengeTmplNawawi;

  /// Challenge Library: learn the 99 Names of Allah, about one a day
  ///
  /// In en, this message translates to:
  /// **'Learn the 99 Names of Allah'**
  String get challengeTmplNames99;

  /// Challenge Library: avoid backbiting (gheebah) for 30 days in a row
  ///
  /// In en, this message translates to:
  /// **'30 days without backbiting'**
  String get challengeTmplBackbiting;

  /// Challenge Library: take account of yourself (muhasaba) every night for 30 nights
  ///
  /// In en, this message translates to:
  /// **'30 nights of Muhasaba'**
  String get challengeTmplMuhasaba;

  /// Challenge Library: call or check on your parents every day for 30 days
  ///
  /// In en, this message translates to:
  /// **'Call your parents for 30 days'**
  String get challengeTmplCallParents;

  /// Unit after a number in challenge progress, as in '12 of 30 juz'. Use the form that reads naturally right after a number; capitalise only if your language capitalises nouns.
  ///
  /// In en, this message translates to:
  /// **'juz'**
  String get challengeUnitJuz;

  /// Unit after a number in challenge progress, as in '400 of 1,000 salawat' (blessings on the Prophet ﷺ)
  ///
  /// In en, this message translates to:
  /// **'salawat'**
  String get challengeUnitSalawat;

  /// Unit after a number in challenge progress: pages of the Quran, as in '120 of 604 pages'
  ///
  /// In en, this message translates to:
  /// **'pages'**
  String get challengeUnitPages;

  /// Unit after a number in challenge progress: verses of the Quran, as in '12 of 30 ayat'
  ///
  /// In en, this message translates to:
  /// **'ayat'**
  String get challengeUnitAyat;

  /// Unit after a number in challenge progress, as in '10 of 37 surahs'
  ///
  /// In en, this message translates to:
  /// **'surahs'**
  String get challengeUnitSurahs;

  /// Unit after a number in challenge progress, as in '5 of 30 duas'
  ///
  /// In en, this message translates to:
  /// **'duas'**
  String get challengeUnitDuas;

  /// Unit after a number in challenge progress, as in '8 of 42 hadith'
  ///
  /// In en, this message translates to:
  /// **'hadith'**
  String get challengeUnitHadith;

  /// Unit after a number in challenge progress: Names of Allah, as in '20 of 99 names'
  ///
  /// In en, this message translates to:
  /// **'names'**
  String get challengeUnitNames;

  /// Name of the screen listing ready-made challenges; also the tooltip of the Challenge tab's app-bar button that opens it
  ///
  /// In en, this message translates to:
  /// **'Challenge Library'**
  String get challengeLibraryTitle;

  /// Placeholder of the search field on the Challenge Library screen
  ///
  /// In en, this message translates to:
  /// **'Search challenges'**
  String get challengeLibrarySearchHint;

  /// Shown when a search in the Challenge Library finds nothing
  ///
  /// In en, this message translates to:
  /// **'No challenge matches “{query}”'**
  String challengeLibraryNoMatch(String query);

  /// Snackbar after a challenge is started from the library; date is its last day, e.g. 'Sun, Nov 8'
  ///
  /// In en, this message translates to:
  /// **'Started · ends {date}'**
  String challengeLibraryStarted(String date);

  /// Snackbar after a challenge with no time limit is started from the library
  ///
  /// In en, this message translates to:
  /// **'Started · no deadline'**
  String get challengeLibraryStartedNoDeadline;

  /// Tooltip of the check mark on a library challenge that is already running
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get challengeLibraryRunning;

  /// Accessibility label of the + button on a Challenge Library row
  ///
  /// In en, this message translates to:
  /// **'Start {title}'**
  String challengeLibraryStartTooltip(String title);

  /// Banner at the top of the New challenge form that opens the Challenge Library
  ///
  /// In en, this message translates to:
  /// **'Pick from the Challenge Library'**
  String get challengeLibraryPickBanner;

  /// Under the banner; countText is the already-localized number, count only selects the plural form
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{countText} ready-made challenge} other{{countText} ready-made challenges}}'**
  String challengeLibraryPickBannerSubtitle(num count, String countText);

  /// Shown at the top of the New challenge form after a challenge was picked from the library
  ///
  /// In en, this message translates to:
  /// **'Filled in from the Challenge Library'**
  String get challengeLibraryFilledIn;

  /// Button on the empty Challenge tab that opens the Challenge Library
  ///
  /// In en, this message translates to:
  /// **'Browse the Challenge Library'**
  String get challengesEmptyBrowse;

  /// A number of days on a Challenge Library row; countText is the already-localized number, count only selects the plural form
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{countText} day} other{{countText} days}}'**
  String challengeLibraryDays(num count, String countText);

  /// What a total challenge asks, e.g. '30 juz'; countText is the already-localized number, unit an already-translated unit
  ///
  /// In en, this message translates to:
  /// **'{countText} {unit}'**
  String challengeLibraryAmount(String countText, String unit);

  /// Challenge Library row: a challenge kept every day in a row; days is e.g. '40 days'
  ///
  /// In en, this message translates to:
  /// **'Every day for {days}'**
  String challengeLibraryEveryDay(String days);

  /// Challenge Library row: goal is what it asks, e.g. '6 days' or '30 juz'; days is the time limit, e.g. '29 days'
  ///
  /// In en, this message translates to:
  /// **'{goal} within {days}'**
  String challengeLibraryWithin(String goal, String days);

  /// Challenge Library row with no time limit; goal is e.g. '1,000 salawat'
  ///
  /// In en, this message translates to:
  /// **'{goal}, no deadline'**
  String challengeLibraryNoDeadlineGoal(String goal);

  /// Separator between clauses on a challenge card. Arabic-script locales use an en dash because the middot is indistinguishable from their digit zero.
  ///
  /// In en, this message translates to:
  /// **' · '**
  String get listSeparator;

  /// Badge title for the $0.99 tip. A transliterated Arabic given name — spell it the way this language writes the name, never translate it
  ///
  /// In en, this message translates to:
  /// **'Rafiq'**
  String get tierRafiq;

  /// Badge title for the $4.99 tip. Transliterate, never translate
  ///
  /// In en, this message translates to:
  /// **'Nasir'**
  String get tierNasir;

  /// Badge title for the $9.99 tip. Transliterate, never translate
  ///
  /// In en, this message translates to:
  /// **'Muhsin'**
  String get tierMuhsin;

  /// Badge title for the $19.99 tip — the Helpers of Madinah. Transliterate, never translate
  ///
  /// In en, this message translates to:
  /// **'Ansar'**
  String get tierAnsar;

  /// One-word meaning shown under the Rafiq title. Leave empty in languages where the title itself is this word (Arabic-script locales)
  ///
  /// In en, this message translates to:
  /// **'companion'**
  String get tierRafiqMeaning;

  /// One-word meaning shown under the Nasir title. Leave empty where the title itself is this word
  ///
  /// In en, this message translates to:
  /// **'supporter'**
  String get tierNasirMeaning;

  /// One-word meaning shown under the Muhsin title. Leave empty where the title itself is this word
  ///
  /// In en, this message translates to:
  /// **'benefactor'**
  String get tierMuhsinMeaning;

  /// One-word meaning shown under the Ansar title. Leave empty where the title itself is this word
  ///
  /// In en, this message translates to:
  /// **'helper'**
  String get tierAnsarMeaning;

  /// Settings top card, before the first tip. 'its' = the app's
  ///
  /// In en, this message translates to:
  /// **'Free, with no ads and no account. You can support its development with a tip — any amount, whenever you like.'**
  String get supportCardBody;

  /// Button on the Settings card before the first tip; opens the tip sheet
  ///
  /// In en, this message translates to:
  /// **'Support Muhasaba'**
  String get supportCta;

  /// Button on the Settings card once the user is a supporter
  ///
  /// In en, this message translates to:
  /// **'Support again'**
  String get supportAgain;

  /// One line under the badge on the Settings card. Render the du'a the way this language's own speakers say it, not as a transliteration of the English — and never credit the user with keeping the app running.
  ///
  /// In en, this message translates to:
  /// **'JazakumAllahu khayran — Muhasaba stays free and ad-free, inshaAllah.'**
  String get supporterThanks;

  /// Small line on the Settings card; tier is the badge title (Rafiq/Nasir/Muhsin/Ansar), month a localized 'September 2026'
  ///
  /// In en, this message translates to:
  /// **'{tier} since {month}'**
  String supporterSince(String tier, String month);

  /// Title of the one-time support prompt shown on the 30th active day
  ///
  /// In en, this message translates to:
  /// **'Support Muhasaba'**
  String get supportPromptTitle;

  /// Body of the support prompt. Three sentences, no guilt, no 'donate'
  ///
  /// In en, this message translates to:
  /// **'Muhasaba is free, with no ads and no account. You can support its development with a tip — any amount, whenever you like. Nothing is locked behind it.'**
  String get supportPromptBody;

  /// Primary button of the support prompt
  ///
  /// In en, this message translates to:
  /// **'Support now'**
  String get supportPromptNow;

  /// Secondary button of the support prompt
  ///
  /// In en, this message translates to:
  /// **'Remind me later'**
  String get supportPromptLater;

  /// Tertiary button of the support prompt
  ///
  /// In en, this message translates to:
  /// **'Don\'t ask again'**
  String get supportPromptNever;

  /// Title of the tip sheet
  ///
  /// In en, this message translates to:
  /// **'Support Muhasaba'**
  String get tipSheetTitle;

  /// Body of the tip sheet above the four amounts. Avoid "any amount": the line under it asks whether they want a different amount.
  ///
  /// In en, this message translates to:
  /// **'Choose an amount, as often as you like. Tips go toward the app\'s upkeep — it stays free and ad-free, inshaAllah. As a thank-you, you\'ll be marked as a supporter in Settings.'**
  String get tipSheetBody;

  /// First line of the strip shown at the top of the tip sheet to an existing supporter
  ///
  /// In en, this message translates to:
  /// **'{tier} — JazakumAllahu khayran.'**
  String tipSheetSupporterLine(String tier);

  /// Second line of the supporter strip on the tip sheet
  ///
  /// In en, this message translates to:
  /// **'Support again whenever you like.'**
  String get tipSheetSupporterAgain;

  /// Fine print under the amounts. store is 'App Store' or 'Google Play', keep those names in English
  ///
  /// In en, this message translates to:
  /// **'Handled by {store} — we never see your payment details.'**
  String tipSheetStoreNote(String store);

  /// Fine print line before the 'Write to us' link. Asks outright whether the user wants to give a sum the four amounts do not cover, or to pay the developer directly instead of through the store (bank transfer, mobile wallet and so on).
  ///
  /// In en, this message translates to:
  /// **'Want to give a different amount, or pay us directly?'**
  String get tipSheetOtherWays;

  /// Link that opens an email to the developer
  ///
  /// In en, this message translates to:
  /// **'Write to us'**
  String get tipSheetWriteToUs;

  /// Prefilled body of the 'Write to us' email, read by the user in their mail app before sending, so it is translated. The three labels are blanks they fill in. An untranslated version/locale footer is appended in Dart.
  ///
  /// In en, this message translates to:
  /// **'Assalamu alaikum,\n\nI\'d like to support Muhasaba\'s development directly.\n\nCountry:\nHow I\'d like to send it:\nAmount (optional):'**
  String get supportEmailBody;

  /// Shown with a spinner while the store's purchase UI is opening
  ///
  /// In en, this message translates to:
  /// **'Opening {store}…'**
  String tipBusy(String store);

  /// Headline of the thank-you stage after a successful tip. A du'a in this language's own idiom; thank the person, but attribute nothing to them.
  ///
  /// In en, this message translates to:
  /// **'JazakumAllahu khayran — may Allah accept it from you.'**
  String get tipThanks;

  /// Closes the thank-you stage
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get tipDone;

  /// Shown inside the tip sheet after a store error
  ///
  /// In en, this message translates to:
  /// **'The purchase didn\'t go through. Nothing was charged.'**
  String get tipFailed;

  /// Shown on the tip sheet when the store reports a purchase as pending, e.g. a deferred payment method
  ///
  /// In en, this message translates to:
  /// **'Your tip is pending with {store} — your badge will be added once it\'s confirmed.'**
  String tipPending(String store);

  /// Replaces the amounts when the store cannot be reached or products fail to load
  ///
  /// In en, this message translates to:
  /// **'Purchases aren\'t available on this device right now.'**
  String get tipUnavailable;

  /// Title of the support card on Today, shown once every amal for the day is done. Praise in this language's own idiom; it credits no one with the result.
  ///
  /// In en, this message translates to:
  /// **'All done for today, alhamdulillah'**
  String get todaySupportTitle;

  /// Body of the support card on Today. Same promise as the Settings card: no guilt, no 'donate', no mention of who builds the app or what tips pay for.
  ///
  /// In en, this message translates to:
  /// **'Muhasaba is free and ad-free. If you find it useful, you can support its development with a tip.'**
  String get todaySupportBody;

  /// Text button that puts the support card on Today away for the rest of the day
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get todaySupportNotNow;

  /// Store-wide total on the support asks. countText is a number rounded down, e.g. 250,000; '+' or 'more than' says it is at least that. count only picks the plural form.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{countText}+ amals logged with Muhasaba}}'**
  String supportTotalAmals(num count, String countText);

  /// Store-wide number of people using the app, shown on the support asks on alternate days with supportTotalAmals. Same number rules.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{Used by {countText}+ people}}'**
  String supportTotalPeople(num count, String countText);

  /// No description provided for @optionSetJamaa.
  ///
  /// In en, this message translates to:
  /// **'Jamaa'**
  String get optionSetJamaa;

  /// No description provided for @optionJamaaAlone.
  ///
  /// In en, this message translates to:
  /// **'Alone'**
  String get optionJamaaAlone;

  /// No description provided for @optionJamaaHome.
  ///
  /// In en, this message translates to:
  /// **'Jamaa at home'**
  String get optionJamaaHome;

  /// No description provided for @optionJamaaMasjid.
  ///
  /// In en, this message translates to:
  /// **'Jamaa at masjid'**
  String get optionJamaaMasjid;

  /// No description provided for @optionSetOnTime.
  ///
  /// In en, this message translates to:
  /// **'On time'**
  String get optionSetOnTime;

  /// No description provided for @optionOnTimeOnTime.
  ///
  /// In en, this message translates to:
  /// **'On time'**
  String get optionOnTimeOnTime;

  /// No description provided for @optionOnTimeLate.
  ///
  /// In en, this message translates to:
  /// **'Late'**
  String get optionOnTimeLate;

  /// No description provided for @optionOnTimeQada.
  ///
  /// In en, this message translates to:
  /// **'Qada'**
  String get optionOnTimeQada;

  /// No description provided for @optionSetQuranSession.
  ///
  /// In en, this message translates to:
  /// **'Quran session'**
  String get optionSetQuranSession;

  /// No description provided for @optionQuranRecited.
  ///
  /// In en, this message translates to:
  /// **'Recited'**
  String get optionQuranRecited;

  /// No description provided for @optionQuranMemorised.
  ///
  /// In en, this message translates to:
  /// **'Memorised'**
  String get optionQuranMemorised;

  /// No description provided for @optionQuranMeaning.
  ///
  /// In en, this message translates to:
  /// **'With meaning'**
  String get optionQuranMeaning;

  /// No description provided for @optionQuranListened.
  ///
  /// In en, this message translates to:
  /// **'Listened'**
  String get optionQuranListened;

  /// No description provided for @optionSetSadaqahType.
  ///
  /// In en, this message translates to:
  /// **'Sadaqah type'**
  String get optionSetSadaqahType;

  /// No description provided for @optionSadaqahMoney.
  ///
  /// In en, this message translates to:
  /// **'Money'**
  String get optionSadaqahMoney;

  /// No description provided for @optionSadaqahFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get optionSadaqahFood;

  /// No description provided for @optionSadaqahTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get optionSadaqahTime;

  /// No description provided for @optionSadaqahOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get optionSadaqahOther;

  /// No description provided for @optionSetIntensity.
  ///
  /// In en, this message translates to:
  /// **'Intensity'**
  String get optionSetIntensity;

  /// No description provided for @optionIntensityLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get optionIntensityLight;

  /// No description provided for @optionIntensityModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get optionIntensityModerate;

  /// No description provided for @optionIntensityIntense.
  ///
  /// In en, this message translates to:
  /// **'Intense'**
  String get optionIntensityIntense;

  /// No description provided for @optionSetNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New option set'**
  String get optionSetNewTitle;

  /// No description provided for @optionSetEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit option set'**
  String get optionSetEditTitle;

  /// No description provided for @optionSetNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Set name'**
  String get optionSetNameLabel;

  /// No description provided for @optionSetNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Jamaa'**
  String get optionSetNameHint;

  /// No description provided for @optionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get optionsLabel;

  /// No description provided for @optionAdd.
  ///
  /// In en, this message translates to:
  /// **'Add option'**
  String get optionAdd;

  /// No description provided for @optionHint.
  ///
  /// In en, this message translates to:
  /// **'Option {index}'**
  String optionHint(int index);

  /// No description provided for @optionsMaxReached.
  ///
  /// In en, this message translates to:
  /// **'Maximum of {max} options.'**
  String optionsMaxReached(int max);

  /// No description provided for @optionSetPreviewLabel.
  ///
  /// In en, this message translates to:
  /// **'Preview — the Today row'**
  String get optionSetPreviewLabel;

  /// No description provided for @optionSetKeptForHistory.
  ///
  /// In en, this message translates to:
  /// **'Kept for history: {labels}'**
  String optionSetKeptForHistory(String labels);

  /// No description provided for @optionSetDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete set'**
  String get optionSetDelete;

  /// No description provided for @optionSetDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Amals using this set stop showing options. Days you already recorded keep their choice.'**
  String get optionSetDeleteConfirm;

  /// No description provided for @optionSetNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Give the set a name'**
  String get optionSetNameRequired;

  /// No description provided for @optionsMinRequired.
  ///
  /// In en, this message translates to:
  /// **'Add at least two options'**
  String get optionsMinRequired;

  /// No description provided for @optionSetNameTooLong.
  ///
  /// In en, this message translates to:
  /// **'Set name is too long'**
  String get optionSetNameTooLong;

  /// No description provided for @optionTooLong.
  ///
  /// In en, this message translates to:
  /// **'Option {index} is too long'**
  String optionTooLong(int index);

  /// No description provided for @optionSetNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get optionSetNone;

  /// No description provided for @optionSetNew.
  ///
  /// In en, this message translates to:
  /// **'New set'**
  String get optionSetNew;

  /// No description provided for @requireChoiceLabel.
  ///
  /// In en, this message translates to:
  /// **'Require a choice'**
  String get requireChoiceLabel;

  /// No description provided for @requireChoiceHelp.
  ///
  /// In en, this message translates to:
  /// **'The row won\'t tick until an option is picked'**
  String get requireChoiceHelp;

  /// No description provided for @requireChoicePickSetFirst.
  ///
  /// In en, this message translates to:
  /// **'Pick a set first'**
  String get requireChoicePickSetFirst;

  /// No description provided for @requireChoiceCountHelp.
  ///
  /// In en, this message translates to:
  /// **'Counted amals are completed by the stepper'**
  String get requireChoiceCountHelp;

  /// Caption above the choices of the option set picked in the amal form. The choices there are only a preview; the user picks one on the Today screen each day.
  ///
  /// In en, this message translates to:
  /// **'You\'ll pick one of these on Today each day:'**
  String get optionPreviewCaption;

  /// No description provided for @optionsUsedOf.
  ///
  /// In en, this message translates to:
  /// **'{used} of {max} options used.'**
  String optionsUsedOf(int used, int max);

  /// No description provided for @choiceNeeded.
  ///
  /// In en, this message translates to:
  /// **'Choice needed'**
  String get choiceNeeded;

  /// No description provided for @optionSelected.
  ///
  /// In en, this message translates to:
  /// **'{label}, selected'**
  String optionSelected(String label);

  /// No description provided for @optionNotSelected.
  ///
  /// In en, this message translates to:
  /// **'{label}, not selected'**
  String optionNotSelected(String label);

  /// No description provided for @optionBreakdownTitle.
  ///
  /// In en, this message translates to:
  /// **'Option breakdown — {set}'**
  String optionBreakdownTitle(String set);

  /// No description provided for @optionBreakdownCaption.
  ///
  /// In en, this message translates to:
  /// **'Share of the {count, plural, =1{1 completion} other{{count} completions}} that recorded a choice'**
  String optionBreakdownCaption(int count);

  /// No description provided for @optionNoChoiceRecorded.
  ///
  /// In en, this message translates to:
  /// **'No choice recorded — {none} of {total, plural, =1{1 completed day} other{{total} completed days}}'**
  String optionNoChoiceRecorded(int none, int total);

  /// No description provided for @optionRemovedSuffix.
  ///
  /// In en, this message translates to:
  /// **'removed'**
  String get optionRemovedSuffix;

  /// No description provided for @optionAllAmals.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get optionAllAmals;

  /// No description provided for @optionScopedCaption.
  ///
  /// In en, this message translates to:
  /// **'{amal} · {count} recorded'**
  String optionScopedCaption(String amal, int count);

  /// No description provided for @optionBreakdownSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Option breakdown'**
  String get optionBreakdownSectionTitle;

  /// No description provided for @optionBreakdownSwipeHint.
  ///
  /// In en, this message translates to:
  /// **'{count} sets · swipe'**
  String optionBreakdownSwipeHint(int count);

  /// No description provided for @optionDetailEmpty.
  ///
  /// In en, this message translates to:
  /// **'No choices recorded for this set yet.'**
  String get optionDetailEmpty;

  /// No description provided for @optionDetailTrendHeading.
  ///
  /// In en, this message translates to:
  /// **'How it changed'**
  String get optionDetailTrendHeading;

  /// No description provided for @optionDetailTrendReadout.
  ///
  /// In en, this message translates to:
  /// **'{option} went from {from} to {to} between the first and last week.'**
  String optionDetailTrendReadout(String option, String from, String to);

  /// No description provided for @optionDetailByAmalHeading.
  ///
  /// In en, this message translates to:
  /// **'By amal'**
  String get optionDetailByAmalHeading;

  /// No description provided for @optionDetailByAmalReadout.
  ///
  /// In en, this message translates to:
  /// **'{best} leads at {bestShare}; {worst} trails at {worstShare}.'**
  String optionDetailByAmalReadout(
    String best,
    String bestShare,
    String worst,
    String worstShare,
  );

  /// No description provided for @optionDetailRecordsHeading.
  ///
  /// In en, this message translates to:
  /// **'Records'**
  String get optionDetailRecordsHeading;

  /// No description provided for @optionDetailLongestRun.
  ///
  /// In en, this message translates to:
  /// **'Longest Run'**
  String get optionDetailLongestRun;

  /// No description provided for @optionDetailBestWeek.
  ///
  /// In en, this message translates to:
  /// **'Best Week'**
  String get optionDetailBestWeek;

  /// No description provided for @optionDetailCurrentRun.
  ///
  /// In en, this message translates to:
  /// **'Current Run'**
  String get optionDetailCurrentRun;

  /// No description provided for @optionDetailRecordsCaption.
  ///
  /// In en, this message translates to:
  /// **'Based on the past year, independent of the period filter above.'**
  String get optionDetailRecordsCaption;

  /// No description provided for @optionDetailRecentDaysHeading.
  ///
  /// In en, this message translates to:
  /// **'Recent days'**
  String get optionDetailRecentDaysHeading;

  /// No description provided for @optionDetailRecentDaysCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Last 1 day} other{Last {count} days}}'**
  String optionDetailRecentDaysCount(int count);

  /// Library amal: one row that counts all five fard prayers (5 a day). Titles in this library are short labels on a list row; keep them short and use the name this language's Muslims actually use.
  ///
  /// In en, this message translates to:
  /// **'Five daily prayers'**
  String get amalFivePrayers;

  /// No description provided for @amalJumuah.
  ///
  /// In en, this message translates to:
  /// **'Jumu\'ah'**
  String get amalJumuah;

  /// No description provided for @amalWitr.
  ///
  /// In en, this message translates to:
  /// **'Witr'**
  String get amalWitr;

  /// Making up missed fard prayers
  ///
  /// In en, this message translates to:
  /// **'Qada prayers'**
  String get amalQada;

  /// No description provided for @amalFajrSunnah.
  ///
  /// In en, this message translates to:
  /// **'Fajr Sunnah'**
  String get amalFajrSunnah;

  /// No description provided for @amalDhuhrSunnah.
  ///
  /// In en, this message translates to:
  /// **'Dhuhr Sunnah'**
  String get amalDhuhrSunnah;

  /// No description provided for @amalAsrSunnah.
  ///
  /// In en, this message translates to:
  /// **'Asr Sunnah'**
  String get amalAsrSunnah;

  /// No description provided for @amalMaghribSunnah.
  ///
  /// In en, this message translates to:
  /// **'Maghrib Sunnah'**
  String get amalMaghribSunnah;

  /// No description provided for @amalIshaSunnah.
  ///
  /// In en, this message translates to:
  /// **'Isha Sunnah'**
  String get amalIshaSunnah;

  /// The emphasised sunnah prayers attached to the fard prayers, tracked as one row
  ///
  /// In en, this message translates to:
  /// **'Sunnah Rawatib'**
  String get amalRawatib;

  /// No description provided for @amalSiwak.
  ///
  /// In en, this message translates to:
  /// **'Siwak'**
  String get amalSiwak;

  /// No description provided for @amalWuduSleep.
  ///
  /// In en, this message translates to:
  /// **'Wudu before sleep'**
  String get amalWuduSleep;

  /// No description provided for @amalFridayGhusl.
  ///
  /// In en, this message translates to:
  /// **'Friday ghusl'**
  String get amalFridayGhusl;

  /// No description provided for @amalIshraq.
  ///
  /// In en, this message translates to:
  /// **'Ishraq'**
  String get amalIshraq;

  /// Two voluntary rak'ahs prayed after making wudu (sunnat al-wudu)
  ///
  /// In en, this message translates to:
  /// **'Two rak\'ahs after wudu'**
  String get amalWuduPrayer;

  /// Two rak'ahs on entering the masjid
  ///
  /// In en, this message translates to:
  /// **'Tahiyyat al-Masjid'**
  String get amalTahiyyah;

  /// Going early to the Friday prayer
  ///
  /// In en, this message translates to:
  /// **'Early to Jumu\'ah'**
  String get amalEarlyJumuah;

  /// The adhkar said after every fard prayer, tracked as one row (5 a day)
  ///
  /// In en, this message translates to:
  /// **'After-Salah Adhkar'**
  String get amalAfterSalah;

  /// The adhkar said after the Fajr prayer
  ///
  /// In en, this message translates to:
  /// **'After-Fajr Adhkar'**
  String get amalAfterFajr;

  /// No description provided for @amalAfterDhuhr.
  ///
  /// In en, this message translates to:
  /// **'After-Dhuhr Adhkar'**
  String get amalAfterDhuhr;

  /// No description provided for @amalAfterAsr.
  ///
  /// In en, this message translates to:
  /// **'After-Asr Adhkar'**
  String get amalAfterAsr;

  /// No description provided for @amalAfterMaghrib.
  ///
  /// In en, this message translates to:
  /// **'After-Maghrib Adhkar'**
  String get amalAfterMaghrib;

  /// No description provided for @amalAfterIsha.
  ///
  /// In en, this message translates to:
  /// **'After-Isha Adhkar'**
  String get amalAfterIsha;

  /// No description provided for @amalAyatKursi.
  ///
  /// In en, this message translates to:
  /// **'Ayat al-Kursi'**
  String get amalAyatKursi;

  /// Reciting Ayat al-Kursi after the Fajr prayer
  ///
  /// In en, this message translates to:
  /// **'Ayat al-Kursi after Fajr'**
  String get amalKursiFajr;

  /// No description provided for @amalKursiDhuhr.
  ///
  /// In en, this message translates to:
  /// **'Ayat al-Kursi after Dhuhr'**
  String get amalKursiDhuhr;

  /// No description provided for @amalKursiAsr.
  ///
  /// In en, this message translates to:
  /// **'Ayat al-Kursi after Asr'**
  String get amalKursiAsr;

  /// No description provided for @amalKursiMaghrib.
  ///
  /// In en, this message translates to:
  /// **'Ayat al-Kursi after Maghrib'**
  String get amalKursiMaghrib;

  /// No description provided for @amalKursiIsha.
  ///
  /// In en, this message translates to:
  /// **'Ayat al-Kursi after Isha'**
  String get amalKursiIsha;

  /// No description provided for @amalSayyidIstighfar.
  ///
  /// In en, this message translates to:
  /// **'Sayyid al-Istighfar'**
  String get amalSayyidIstighfar;

  /// No description provided for @amalSalawat.
  ///
  /// In en, this message translates to:
  /// **'Salawat'**
  String get amalSalawat;

  /// The dhikr 'SubhanAllahi wa bihamdihi'; keep it as the Arabic phrase in the script and spelling this language uses for it
  ///
  /// In en, this message translates to:
  /// **'SubhanAllahi wa bihamdihi'**
  String get amalSubhanallah;

  /// The dhikr 'La ilaha illallah'; keep it as the Arabic phrase in the script and spelling this language uses for it
  ///
  /// In en, this message translates to:
  /// **'La ilaha illallah'**
  String get amalTahlil;

  /// No description provided for @amalBedtimeAdhkar.
  ///
  /// In en, this message translates to:
  /// **'Bedtime Adhkar'**
  String get amalBedtimeAdhkar;

  /// No description provided for @amalFridaySalawat.
  ///
  /// In en, this message translates to:
  /// **'Friday Salawat'**
  String get amalFridaySalawat;

  /// The dhikr 'La hawla wa la quwwata illa billah'; keep it as the Arabic phrase in the script and spelling this language uses for it
  ///
  /// In en, this message translates to:
  /// **'La hawla wa la quwwata'**
  String get amalHawqala;

  /// No description provided for @amalTasbihFatimah.
  ///
  /// In en, this message translates to:
  /// **'Tasbih Fatimah'**
  String get amalTasbihFatimah;

  /// No description provided for @amalWakingAdhkar.
  ///
  /// In en, this message translates to:
  /// **'Waking Adhkar'**
  String get amalWakingAdhkar;

  /// No description provided for @amalDuaAdhan.
  ///
  /// In en, this message translates to:
  /// **'Dua after Adhan'**
  String get amalDuaAdhan;

  /// No description provided for @amalDuaIqamah.
  ///
  /// In en, this message translates to:
  /// **'Dua between Adhan & Iqamah'**
  String get amalDuaIqamah;

  /// No description provided for @amalDuaSujood.
  ///
  /// In en, this message translates to:
  /// **'Dua in Sujood'**
  String get amalDuaSujood;

  /// No description provided for @amalDuaParents.
  ///
  /// In en, this message translates to:
  /// **'Dua for parents'**
  String get amalDuaParents;

  /// No description provided for @amalDuaOthers.
  ///
  /// In en, this message translates to:
  /// **'Dua for others'**
  String get amalDuaOthers;

  /// Making dua in the last hour of Friday, after Asr
  ///
  /// In en, this message translates to:
  /// **'Dua in Friday\'s last hour'**
  String get amalFridayHour;

  /// Making dua in the last third of the night
  ///
  /// In en, this message translates to:
  /// **'Night dua (last third)'**
  String get amalLastThird;

  /// No description provided for @amalMulk.
  ///
  /// In en, this message translates to:
  /// **'Surah al-Mulk'**
  String get amalMulk;

  /// Reciting the last two verses of Surah al-Baqarah at night
  ///
  /// In en, this message translates to:
  /// **'Last 2 ayat of al-Baqarah'**
  String get amalBaqarahEnd;

  /// No description provided for @amalSajdah.
  ///
  /// In en, this message translates to:
  /// **'Surah as-Sajdah'**
  String get amalSajdah;

  /// Reciting al-Ikhlas, al-Falaq and an-Nas
  ///
  /// In en, this message translates to:
  /// **'Three Quls'**
  String get amalQuls;

  /// No description provided for @amalYasin.
  ///
  /// In en, this message translates to:
  /// **'Surah Yasin'**
  String get amalYasin;

  /// No description provided for @amalWaqiah.
  ///
  /// In en, this message translates to:
  /// **'Surah al-Waqi\'ah'**
  String get amalWaqiah;

  /// No description provided for @amalHifz.
  ///
  /// In en, this message translates to:
  /// **'Hifz'**
  String get amalHifz;

  /// Revising Quran already memorised
  ///
  /// In en, this message translates to:
  /// **'Hifz revision'**
  String get amalMurajaah;

  /// No description provided for @amalTafsir.
  ///
  /// In en, this message translates to:
  /// **'Tafsir'**
  String get amalTafsir;

  /// No description provided for @amalListenQuran.
  ///
  /// In en, this message translates to:
  /// **'Listen to Quran'**
  String get amalListenQuran;

  /// No description provided for @amalTeachQuran.
  ///
  /// In en, this message translates to:
  /// **'Teach Quran'**
  String get amalTeachQuran;

  /// No description provided for @amalMonThu.
  ///
  /// In en, this message translates to:
  /// **'Monday & Thursday fast'**
  String get amalMonThu;

  /// Fasting any three days each month
  ///
  /// In en, this message translates to:
  /// **'3 fasts a month'**
  String get amalThreeDays;

  /// No description provided for @amalDailySadaqah.
  ///
  /// In en, this message translates to:
  /// **'Daily Sadaqah'**
  String get amalDailySadaqah;

  /// No description provided for @amalFeed.
  ///
  /// In en, this message translates to:
  /// **'Feed someone'**
  String get amalFeed;

  /// No description provided for @amalHelpNeed.
  ///
  /// In en, this message translates to:
  /// **'Help someone in need'**
  String get amalHelpNeed;

  /// No description provided for @amalOrphan.
  ///
  /// In en, this message translates to:
  /// **'Support an orphan'**
  String get amalOrphan;

  /// No description provided for @amalGiveWater.
  ///
  /// In en, this message translates to:
  /// **'Give water'**
  String get amalGiveWater;

  /// No description provided for @amalLearnHadith.
  ///
  /// In en, this message translates to:
  /// **'Learn a hadith'**
  String get amalLearnHadith;

  /// No description provided for @amalReadBook.
  ///
  /// In en, this message translates to:
  /// **'Read an Islamic book'**
  String get amalReadBook;

  /// No description provided for @amalSeerah.
  ///
  /// In en, this message translates to:
  /// **'Study the Seerah'**
  String get amalSeerah;

  /// No description provided for @amalClass.
  ///
  /// In en, this message translates to:
  /// **'Attend a class'**
  String get amalClass;

  /// No description provided for @amalArabic.
  ///
  /// In en, this message translates to:
  /// **'Learn Arabic'**
  String get amalArabic;

  /// No description provided for @amalLearnDua.
  ///
  /// In en, this message translates to:
  /// **'Learn a new dua'**
  String get amalLearnDua;

  /// No description provided for @amalShare.
  ///
  /// In en, this message translates to:
  /// **'Share what you learn'**
  String get amalShare;

  /// No description provided for @amalFiqh.
  ///
  /// In en, this message translates to:
  /// **'Study fiqh'**
  String get amalFiqh;

  /// Reviewing one's own day before sleep (self-accountability); the app shares this word
  ///
  /// In en, this message translates to:
  /// **'Nightly Muhasaba'**
  String get amalMuhasaba;

  /// No description provided for @amalSpeakGood.
  ///
  /// In en, this message translates to:
  /// **'Speak good or stay silent'**
  String get amalSpeakGood;

  /// No description provided for @amalNoBackbiting.
  ///
  /// In en, this message translates to:
  /// **'No backbiting'**
  String get amalNoBackbiting;

  /// No description provided for @amalAnger.
  ///
  /// In en, this message translates to:
  /// **'Control anger'**
  String get amalAnger;

  /// No description provided for @amalGaze.
  ///
  /// In en, this message translates to:
  /// **'Lower the gaze'**
  String get amalGaze;

  /// No description provided for @amalTruthful.
  ///
  /// In en, this message translates to:
  /// **'Be truthful'**
  String get amalTruthful;

  /// No description provided for @amalSmile.
  ///
  /// In en, this message translates to:
  /// **'Smile'**
  String get amalSmile;

  /// No description provided for @amalSalam.
  ///
  /// In en, this message translates to:
  /// **'Spread salam'**
  String get amalSalam;

  /// No description provided for @amalForgive.
  ///
  /// In en, this message translates to:
  /// **'Forgive others'**
  String get amalForgive;

  /// No description provided for @amalGratitude.
  ///
  /// In en, this message translates to:
  /// **'Gratitude'**
  String get amalGratitude;

  /// No description provided for @amalVisitSick.
  ///
  /// In en, this message translates to:
  /// **'Visit the sick'**
  String get amalVisitSick;

  /// No description provided for @amalNeighbours.
  ///
  /// In en, this message translates to:
  /// **'Kindness to neighbours'**
  String get amalNeighbours;

  /// No description provided for @amalRemoveHarm.
  ///
  /// In en, this message translates to:
  /// **'Remove harm from the path'**
  String get amalRemoveHarm;

  /// No description provided for @amalParents.
  ///
  /// In en, this message translates to:
  /// **'Kindness to parents'**
  String get amalParents;

  /// Keeping ties with relatives (silat ar-rahim)
  ///
  /// In en, this message translates to:
  /// **'Keep family ties'**
  String get amalFamilyTies;

  /// No description provided for @amalHelpHome.
  ///
  /// In en, this message translates to:
  /// **'Help at home'**
  String get amalHelpHome;

  /// No description provided for @amalTeachChildren.
  ///
  /// In en, this message translates to:
  /// **'Teach your children'**
  String get amalTeachChildren;

  /// No description provided for @amalSpouse.
  ///
  /// In en, this message translates to:
  /// **'Kindness to spouse'**
  String get amalSpouse;

  /// Library category for supplications
  ///
  /// In en, this message translates to:
  /// **'Dua'**
  String get categoryDua;

  /// Library category for voluntary fasts
  ///
  /// In en, this message translates to:
  /// **'Fasting'**
  String get categoryFasting;

  /// Library category for learning the deen
  ///
  /// In en, this message translates to:
  /// **'Ilm'**
  String get categoryKnowledge;

  /// Library category for good character (akhlaq)
  ///
  /// In en, this message translates to:
  /// **'Character'**
  String get categoryCharacter;

  /// Library category for parents, relatives, spouse and children
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get categoryFamily;

  /// Name of the screen listing ready-made amals; also the tooltip of the Today app-bar button that opens it
  ///
  /// In en, this message translates to:
  /// **'Amal Library'**
  String get libraryTitle;

  /// Placeholder of the search field on the Amal Library screen
  ///
  /// In en, this message translates to:
  /// **'Search amals'**
  String get librarySearchHint;

  /// Filter chip that shows every category in the Amal Library
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get libraryAll;

  /// Snackbar after an amal is added from the Amal Library
  ///
  /// In en, this message translates to:
  /// **'Added to Today'**
  String get libraryAdded;

  /// Snackbar after adding an amal that isn't due today; days is a list of weekday names, e.g. 'Monday, Thursday'
  ///
  /// In en, this message translates to:
  /// **'Added · shows on {days}'**
  String libraryAddedShowsOn(String days);

  /// Shown when a search in the Amal Library finds nothing
  ///
  /// In en, this message translates to:
  /// **'No amal matches “{query}”'**
  String libraryNoMatch(String query);

  /// Row that creates a custom amal with the searched text as its title
  ///
  /// In en, this message translates to:
  /// **'Create “{query}”'**
  String libraryCreateNamed(String query);

  /// Banner at the top of the New amal form that opens the Amal Library to pick an amal
  ///
  /// In en, this message translates to:
  /// **'Pick from the Amal Library'**
  String get libraryPickBanner;

  /// Under the banner; countText is the already-localized number, count only selects the plural form
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{countText} ready-made amal} other{{countText} ready-made amals}}'**
  String libraryPickBannerSubtitle(num count, String countText);

  /// Shown at the top of the New amal form after an amal was picked from the library
  ///
  /// In en, this message translates to:
  /// **'Filled in from the Amal Library'**
  String get libraryFilledIn;

  /// Button next to libraryFilledIn that opens the library again
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get libraryChange;

  /// Snackbar action that opens the amal just added for editing
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get libraryEditAction;

  /// Schedule under a library amal done on any days of the week; countText is the localized number, count selects the plural form
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Once a week} other{{countText} days a week}}'**
  String libraryWeeklyAny(num count, String countText);

  /// Schedule under a library amal done on any days of the month; countText is the localized number, count selects the plural form
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Once a month} other{{countText} days a month}}'**
  String libraryMonthlyAny(num count, String countText);

  /// Count per day under a library amal, e.g. '100×'; countText is the localized number, count selects the plural form
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{countText}×}}'**
  String libraryTimes(num count, String countText);

  /// Under a library amal with no daily goal: any amount counts
  ///
  /// In en, this message translates to:
  /// **'Any amount'**
  String get libraryAnyAmount;

  /// Accessibility label of the add button on a library row
  ///
  /// In en, this message translates to:
  /// **'Add {title}'**
  String libraryAddTooltip(String title);

  /// Accessibility label of the check mark on a library amal that is already tracked
  ///
  /// In en, this message translates to:
  /// **'On your list'**
  String get libraryOnList;

  /// Button on the empty Today screen that opens the Amal Library
  ///
  /// In en, this message translates to:
  /// **'Browse the Amal Library'**
  String get todayEmptyBrowse;

  /// Settings section header for exporting and restoring backups (shown uppercased)
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get settingsBackup;

  /// Settings row that saves a backup file of all app data and opens the share sheet to keep it somewhere safe
  ///
  /// In en, this message translates to:
  /// **'Export backup'**
  String get backupExport;

  /// Subtitle under the backup row
  ///
  /// In en, this message translates to:
  /// **'Save a copy of all your data'**
  String get backupExportSubtitle;

  /// Settings row that picks a backup file and replaces all app data on this device with it
  ///
  /// In en, this message translates to:
  /// **'Restore from backup'**
  String get backupRestore;

  /// Subtitle under the restore row; warns that the current data gets replaced
  ///
  /// In en, this message translates to:
  /// **'Replace the data on this device with a backup'**
  String get backupRestoreSubtitle;

  /// Title of the dialog confirming a restore
  ///
  /// In en, this message translates to:
  /// **'Restore this backup?'**
  String get backupRestoreConfirmTitle;

  /// Body of the restore confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'All data in Muhasaba on this device will be replaced with the backup. This can\'t be undone.'**
  String get backupRestoreConfirmBody;

  /// Confirm button in the restore dialog
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get backupRestoreConfirmAction;

  /// Snackbar shown once the app has reloaded with the restored data
  ///
  /// In en, this message translates to:
  /// **'Backup restored'**
  String get backupRestored;

  /// Error when the picked file is not a Muhasaba backup
  ///
  /// In en, this message translates to:
  /// **'This file isn\'t a Muhasaba backup.'**
  String get backupNotABackup;

  /// Error when the backup was made by a newer app version than the installed one
  ///
  /// In en, this message translates to:
  /// **'This backup was made with a newer version of Muhasaba. Update the app, then try again.'**
  String get backupNewerVersion;

  /// Error when a restore fails part-way; the data on the device was not changed
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t restore the backup. Your data hasn\'t changed.'**
  String get backupRestoreFailed;

  /// Pace chip when a one-tick-a-day challenge has more ticks left than days in its window, so it can no longer finish in time. Neutral, not a defeat.
  ///
  /// In en, this message translates to:
  /// **'Not enough days left'**
  String get challengeOutOfDays;

  /// Name of the feature, used as a screen title and settings row. Excused days = the feature that lets amals pause while someone is excused from some worship (period, postpartum, illness, travel, pregnancy). Use the language's natural, neutral term for a religious excuse (Arabic: the عذر family; Indonesian: berhalangan; Malay: uzur; Bangla: ওজর — never অজুহাত). Never a word that means 'pretext'. Never call it a period tracker.
  ///
  /// In en, this message translates to:
  /// **'Excused days'**
  String get excusedDays;

  /// Built-in reason: menstruation. Use the term people actually say (e.g. 'Haid' in Indonesian and Malay if that is usual). Calm, not clinical.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get excusedReasonPeriod;

  /// Built-in reason: the bleeding after childbirth (nifas). Use the everyday term.
  ///
  /// In en, this message translates to:
  /// **'Postpartum'**
  String get excusedReasonPostpartum;

  /// Built-in reason: being ill
  ///
  /// In en, this message translates to:
  /// **'Illness'**
  String get excusedReasonIllness;

  /// Built-in reason: travelling (being a musafir)
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get excusedReasonTravel;

  /// Built-in reason: being pregnant or breastfeeding
  ///
  /// In en, this message translates to:
  /// **'Pregnancy & nursing'**
  String get excusedReasonPregnancy;

  /// Today screen overflow-menu item that starts excused days
  ///
  /// In en, this message translates to:
  /// **'Start excused days'**
  String get excusedMenuStart;

  /// Menu item / link / sheet action that ends the ongoing excused days
  ///
  /// In en, this message translates to:
  /// **'End excused days'**
  String get excusedMenuEnd;

  /// Today screen overflow-menu item that opens Settings › Excused days
  ///
  /// In en, this message translates to:
  /// **'Excused days settings'**
  String get excusedMenuSettings;

  /// Title of the banner on Today while excused. day is the localized day number of the stretch (first day = 1)
  ///
  /// In en, this message translates to:
  /// **'Excused days · day {day}'**
  String excusedBannerTitle(String day);

  /// Banner line start; date like 'Mon, Nov 23'
  ///
  /// In en, this message translates to:
  /// **'Since {date}'**
  String excusedBannerSince(String date);

  /// Banner line start on the first day
  ///
  /// In en, this message translates to:
  /// **'Since today'**
  String get excusedBannerSinceToday;

  /// Banner: how many amals are paused today. Joined to the line with ' · '
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{countText} paused today}}'**
  String excusedPausedToday(num count, String countText);

  /// Banner suffix for reasons that don't pause the five daily prayers. Joined with ' · '
  ///
  /// In en, this message translates to:
  /// **'prayers stay on'**
  String get excusedPrayersStayOn;

  /// Button that ends the excused days (banner, sheets, status card)
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get excusedEnd;

  /// Header of the group at the bottom of Today that holds paused amals; followed by a count
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get excusedPausedGroup;

  /// Header suffix: how many paused amals were done and counted anyway
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{countText} counted}}'**
  String excusedCounted(num count, String countText);

  /// Folds the Paused group
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get excusedShowLess;

  /// Snackbar when a paused row is tapped. "Did it" must match excusedDidIt
  ///
  /// In en, this message translates to:
  /// **'Paused while you\'re excused. Use \"Did it\" if you did it.'**
  String get excusedRowHint;

  /// Snackbar when a paused row that is partly done (its stepper shows e.g. 2/8) is tapped. "+" is the stepper's add button
  ///
  /// In en, this message translates to:
  /// **'Paused while you\'re excused. Use + if you did more.'**
  String get excusedRowHintPartial;

  /// Button on a paused amal row to record that the user did it anyway (short)
  ///
  /// In en, this message translates to:
  /// **'Did it'**
  String get excusedDidIt;

  /// Title of the panel under a paused row
  ///
  /// In en, this message translates to:
  /// **'Count it for today?'**
  String get excusedCountItToday;

  /// Same panel on a past date in Insights › Daily
  ///
  /// In en, this message translates to:
  /// **'Count it for this day?'**
  String get excusedCountItDay;

  /// Panel body
  ///
  /// In en, this message translates to:
  /// **'It adds to your streak, just like on a normal day.'**
  String get excusedCountItBody;

  /// Confirm button in the panel
  ///
  /// In en, this message translates to:
  /// **'Count it'**
  String get excusedCountIt;

  /// Panel footer; followed by the link excusedMenuEnd
  ///
  /// In en, this message translates to:
  /// **'No longer excused?'**
  String get excusedNoLongerExcused;

  /// Snackbar after counting a paused amal; amal is its title
  ///
  /// In en, this message translates to:
  /// **'{amal} counted for today.'**
  String excusedCountedSnack(String amal);

  /// Tag on a paused amal that was done anyway
  ///
  /// In en, this message translates to:
  /// **'Counted'**
  String get excusedCountedTag;

  /// Snackbar action
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get excusedUndo;

  /// Line in the Paused group after excused days ended partway through today
  ///
  /// In en, this message translates to:
  /// **'Excused today only. Back to normal tomorrow.'**
  String get excusedTodayOnly;

  /// Line at the top of a past date's list in Insights › Daily when that date was excused
  ///
  /// In en, this message translates to:
  /// **'Excused day'**
  String get excusedDayLine;

  /// Title of the Start sheet
  ///
  /// In en, this message translates to:
  /// **'Start excused days'**
  String get excusedStartTitle;

  /// Link that opens the information page
  ///
  /// In en, this message translates to:
  /// **'How it works'**
  String get excusedHowItWorks;

  /// Label of the reason dropdown
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get excusedReason;

  /// Last item in the reason dropdown; also the title of the sheet that creates one
  ///
  /// In en, this message translates to:
  /// **'New reason'**
  String get excusedNewReason;

  /// Label above the Today / Yesterday / Pick a date chips
  ///
  /// In en, this message translates to:
  /// **'First excused day'**
  String get excusedFirstDay;

  /// Date chip
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get excusedToday;

  /// Date chip
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get excusedYesterday;

  /// Date chip that opens a date picker
  ///
  /// In en, this message translates to:
  /// **'Pick a date'**
  String get excusedPickDate;

  /// Caption above the what-pauses box: our suggestion is in use
  ///
  /// In en, this message translates to:
  /// **'Suggested setup'**
  String get excusedSuggestedSetup;

  /// Caption: the user changed the list before
  ///
  /// In en, this message translates to:
  /// **'Your setup from last time'**
  String get excusedSetupLastTime;

  /// Caption for a reason the user created
  ///
  /// In en, this message translates to:
  /// **'Your setup'**
  String get excusedYourSetup;

  /// How many amals pause for a reason. 'amal' is the app's word for a tracked good deed; keep the app's usual term
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{countText} amal pauses} other{{countText} amals pause}}'**
  String excusedAmalsPause(num count, String countText);

  /// Link that opens the what-pauses editor
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get excusedChange;

  /// Link that opens the what-pauses editor when nothing pauses yet
  ///
  /// In en, this message translates to:
  /// **'Choose'**
  String get excusedChoose;

  /// Box title when a reason's list is empty
  ///
  /// In en, this message translates to:
  /// **'Nothing pauses yet'**
  String get excusedNothingPausesYet;

  /// Box line when a reason's list is empty
  ///
  /// In en, this message translates to:
  /// **'Choose what pauses for this reason first.'**
  String get excusedChooseFirst;

  /// Snackbar after closing the editor from the Start sheet
  ///
  /// In en, this message translates to:
  /// **'Saved for next time.'**
  String get excusedSavedForNextTime;

  /// Button that starts excused days
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get excusedStart;

  /// Error under the dates; range like 'Nov 20 – 26'
  ///
  /// In en, this message translates to:
  /// **'Overlaps excused days from {range}.'**
  String excusedOverlaps(String range);

  /// Snackbar after starting
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{countText} amal paused. Your streaks will wait.} other{{countText} amals paused. Your streaks will wait.}}'**
  String excusedStartedSnack(num count, String countText);

  /// Editor title / section header: the amals and challenges that pause for a reason
  ///
  /// In en, this message translates to:
  /// **'What pauses'**
  String get excusedWhatPauses;

  /// Closes the editor sheet
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get excusedDone;

  /// Column header in the editor
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get excusedCategoryHeader;

  /// Column header over the checkboxes
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get excusedPauseHeader;

  /// Category state: every amal in it pauses
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{All {countText} pause}}'**
  String excusedStateAll(num count, String countText);

  /// Category state: some pause
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{countText} of {totalText} pause}}'**
  String excusedStateSome(num count, String countText, String totalText);

  /// Category state: none pause
  ///
  /// In en, this message translates to:
  /// **'None pause'**
  String get excusedStateNone;

  /// Category state when the category holds a single amal and it pauses
  ///
  /// In en, this message translates to:
  /// **'{amal} pauses'**
  String excusedStateOne(String amal);

  /// Suffix for the five daily prayers that can't pause for this reason (locked)
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{countText} always on}}'**
  String excusedAlwaysOn(num count, String countText);

  /// Editor group holding challenges
  ///
  /// In en, this message translates to:
  /// **'Challenges'**
  String get excusedChallenges;

  /// Snackbar when tapping a locked prayer. Period/Postpartum as in excusedReasonPeriod/Postpartum
  ///
  /// In en, this message translates to:
  /// **'The five daily prayers only pause for Period and Postpartum.'**
  String get excusedLockedSnack;

  /// Note under Quran. No ruling, respectful
  ///
  /// In en, this message translates to:
  /// **'Scholars differ on reciting Quran during a period. Follow your school.'**
  String get excusedNoteQuranPeriod;

  /// Note under Quran
  ///
  /// In en, this message translates to:
  /// **'Scholars differ on reciting Quran after childbirth. Follow your school.'**
  String get excusedNoteQuranPostpartum;

  /// Note under Salah for Illness
  ///
  /// In en, this message translates to:
  /// **'The five daily prayers stay on. Prayed sitting or lying down, they count.'**
  String get excusedNoteSalahIllness;

  /// Note under Salah for Travel (qasr)
  ///
  /// In en, this message translates to:
  /// **'The five daily prayers stay on. Shortened, they count.'**
  String get excusedNoteSalahTravel;

  /// Note under Sunnah for Travel
  ///
  /// In en, this message translates to:
  /// **'Many leave voluntary prayers on a journey, except Fajr Sunnah and Witr.'**
  String get excusedNoteSunnahTravel;

  /// Note under Salah for Pregnancy & nursing
  ///
  /// In en, this message translates to:
  /// **'Pregnancy and nursing excuse fasting, not prayer.'**
  String get excusedNoteSalahPregnancy;

  /// Note under Salah for a reason the user created
  ///
  /// In en, this message translates to:
  /// **'Only Period and Postpartum pause the five daily prayers.'**
  String get excusedNoteSalahCustom;

  /// Badge on the new settings row, until first opened
  ///
  /// In en, this message translates to:
  /// **'NEW'**
  String get excusedNew;

  /// Status card title and settings subtitle while excused
  ///
  /// In en, this message translates to:
  /// **'Excused now · day {day}'**
  String excusedNowDay(String day);

  /// Status card title and settings subtitle when not excused
  ///
  /// In en, this message translates to:
  /// **'Not excused right now'**
  String get excusedNotNow;

  /// Status card body when not excused
  ///
  /// In en, this message translates to:
  /// **'When your excused days begin, start here or from the menu on Today. The amals below pause, and nothing counts as missed.'**
  String get excusedNotNowBody;

  /// Lower-case continuation after the reason name, e.g. 'Period · since Mon, Nov 23'
  ///
  /// In en, this message translates to:
  /// **'since {date}'**
  String excusedSince(String date);

  /// Excused days set to begin on a later day, on the Settings row, the status card and in Past excused days, e.g. 'Starts Wed, Dec 10'
  ///
  /// In en, this message translates to:
  /// **'Starts {date}'**
  String excusedStartsOn(String date);

  /// Snackbar after starting excused days with a first day in the future
  ///
  /// In en, this message translates to:
  /// **'Excused days start {date}.'**
  String excusedPlannedSnack(String date);

  /// Menu item / link
  ///
  /// In en, this message translates to:
  /// **'Reset to suggested'**
  String get excusedResetToSuggested;

  /// Menu item: hide this reason from the Start sheet
  ///
  /// In en, this message translates to:
  /// **'Hide when starting'**
  String get excusedHide;

  /// Menu item: show it again
  ///
  /// In en, this message translates to:
  /// **'Show when starting'**
  String get excusedShow;

  /// Menu item
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get excusedRename;

  /// Menu item
  ///
  /// In en, this message translates to:
  /// **'Delete reason'**
  String get excusedDeleteReason;

  /// Shown under the disabled Delete item for the reason in use
  ///
  /// In en, this message translates to:
  /// **'End excused days first.'**
  String get excusedEndFirst;

  /// Tag on a hidden reason in the dropdown
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get excusedHidden;

  /// Line under the dropdown for a hidden reason
  ///
  /// In en, this message translates to:
  /// **'Hidden from the Start sheet. Use the menu to show it again.'**
  String get excusedHiddenLine;

  /// Count line above the editor
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{countText} amal pauses for {reason}} other{{countText} amals pause for {reason}}}'**
  String excusedPauseForReason(num count, String countText, String reason);

  /// Count line when the list is empty
  ///
  /// In en, this message translates to:
  /// **'Nothing pauses for {reason} yet'**
  String excusedNothingForReason(String reason);

  /// Tag: the list matches our suggestion
  ///
  /// In en, this message translates to:
  /// **'Suggested'**
  String get excusedSuggested;

  /// Snackbar after Reset to suggested
  ///
  /// In en, this message translates to:
  /// **'Back to the suggested setup.'**
  String get excusedResetSnack;

  /// Line under the count
  ///
  /// In en, this message translates to:
  /// **'Saved as you go and used next time.'**
  String get excusedSavedAsYouGo;

  /// Second sentence of that line (built-in reasons only)
  ///
  /// In en, this message translates to:
  /// **'Your choices replace our suggestions.'**
  String get excusedChoicesReplace;

  /// Row and screen title
  ///
  /// In en, this message translates to:
  /// **'Past excused days'**
  String get excusedPast;

  /// Row subtitle; range like 'Oct 25 – 31'
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{countText} recorded · latest {range}}}'**
  String excusedPastSummary(num count, String countText, String range);

  /// Row subtitle with nothing recorded
  ///
  /// In en, this message translates to:
  /// **'None yet'**
  String get excusedNoneYet;

  /// Privacy footer
  ///
  /// In en, this message translates to:
  /// **'Notifications never mention excused days.'**
  String get excusedFooter;

  /// Snackbar after creating a reason
  ///
  /// In en, this message translates to:
  /// **'Added “{name}”. Choose what pauses for it.'**
  String excusedAddedSnack(String name);

  /// Snackbar after deleting a reason (with Undo)
  ///
  /// In en, this message translates to:
  /// **'Deleted “{name}”.'**
  String excusedDeletedReasonSnack(String name);

  /// Title of the sheet when renaming
  ///
  /// In en, this message translates to:
  /// **'Rename reason'**
  String get excusedRenameReason;

  /// Text field label
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get excusedName;

  /// Label above the icon choices
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get excusedIcon;

  /// Tile that opens all icons
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get excusedMore;

  /// Button that creates the reason
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get excusedCreate;

  /// Field error
  ///
  /// In en, this message translates to:
  /// **'You already have a reason with this name.'**
  String get excusedNameTaken;

  /// Icon sheet title
  ///
  /// In en, this message translates to:
  /// **'Choose an icon'**
  String get excusedChooseIcon;

  /// Icon group
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get excusedIconsHealth;

  /// Icon group
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get excusedIconsTravel;

  /// Icon group
  ///
  /// In en, this message translates to:
  /// **'Family & home'**
  String get excusedIconsFamily;

  /// Icon group
  ///
  /// In en, this message translates to:
  /// **'Study & work'**
  String get excusedIconsStudy;

  /// Icon group
  ///
  /// In en, this message translates to:
  /// **'Rest & mood'**
  String get excusedIconsRest;

  /// Icon group
  ///
  /// In en, this message translates to:
  /// **'Worship'**
  String get excusedIconsWorship;

  /// Icon group
  ///
  /// In en, this message translates to:
  /// **'Nature'**
  String get excusedIconsNature;

  /// End sheet title
  ///
  /// In en, this message translates to:
  /// **'End excused days'**
  String get excusedEndTitle;

  /// End sheet line
  ///
  /// In en, this message translates to:
  /// **'{reason} · day {day} · since {date}'**
  String excusedEndSubtitle(String reason, String day, String date);

  /// Label above the date chips
  ///
  /// In en, this message translates to:
  /// **'When did it end?'**
  String get excusedWhenEnded;

  /// Question above amal chips: which of today's paused amals the user was still excused from
  ///
  /// In en, this message translates to:
  /// **'Which of today\'s were excused?'**
  String get excusedWhichToday;

  /// Same for yesterday
  ///
  /// In en, this message translates to:
  /// **'Which of yesterday\'s were excused?'**
  String get excusedWhichYesterday;

  /// Same for an earlier date
  ///
  /// In en, this message translates to:
  /// **'Which were excused on {date}?'**
  String excusedWhichOn(String date);

  /// Note; no ruling
  ///
  /// In en, this message translates to:
  /// **'Schools differ on which prayers are due when it ends partway through a day. Follow yours.'**
  String get excusedEndNote;

  /// Outcome: nothing ticked
  ///
  /// In en, this message translates to:
  /// **'Everything counts as usual today.'**
  String get excusedAllCountToday;

  /// Outcome for yesterday
  ///
  /// In en, this message translates to:
  /// **'Everything counts as usual yesterday.'**
  String get excusedAllCountYesterday;

  /// Outcome for an earlier date
  ///
  /// In en, this message translates to:
  /// **'Everything counts as usual on {date}.'**
  String excusedAllCountOn(String date);

  /// Outcome label before the list of ticked amals
  ///
  /// In en, this message translates to:
  /// **'Won\'t count as missed:'**
  String get excusedWontCount;

  /// Outcome label before the list of the rest
  ///
  /// In en, this message translates to:
  /// **'Count as usual today:'**
  String get excusedCountToday;

  /// Same for yesterday
  ///
  /// In en, this message translates to:
  /// **'Count as usual yesterday:'**
  String get excusedCountYesterday;

  /// Same for an earlier date
  ///
  /// In en, this message translates to:
  /// **'Count as usual on {date}:'**
  String excusedCountOn(String date);

  /// Outcome: everything ticked
  ///
  /// In en, this message translates to:
  /// **'Nothing today counts as missed.'**
  String get excusedNothingMissedToday;

  /// Same for yesterday
  ///
  /// In en, this message translates to:
  /// **'Nothing yesterday counts as missed.'**
  String get excusedNothingMissedYesterday;

  /// Same for an earlier date
  ///
  /// In en, this message translates to:
  /// **'Nothing on {date} counts as missed.'**
  String excusedNothingMissedOn(String date);

  /// Closing outcome line when it ended yesterday
  ///
  /// In en, this message translates to:
  /// **'Today counts as a normal day.'**
  String get excusedTodayNormal;

  /// Closing outcome line when it ended on an earlier date
  ///
  /// In en, this message translates to:
  /// **'The days after it count as usual.'**
  String get excusedDaysAfterNormal;

  /// Separator between items of a list of amal names (keep the trailing space if the language uses one)
  ///
  /// In en, this message translates to:
  /// **', '**
  String get excusedListSeparator;

  /// Joins the last amal name onto the rest of the list
  ///
  /// In en, this message translates to:
  /// **'{items} and {last}'**
  String excusedListAnd(String items, String last);

  /// End sheet offer under the Ramadan challenge's name. Never says they are owed
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{countText} excused day came off its target. You can add it to your make-up fasts.} other{{countText} excused days came off its target. You can add them to your make-up fasts.}}'**
  String excusedRamadanOffer(num count, String countText);

  /// Button; title is the localized 'Make up missed fasts' challenge name
  ///
  /// In en, this message translates to:
  /// **'Add {countText} to “{title}”'**
  String excusedRamadanAdd(String countText, String title);

  /// Pill after the button was used
  ///
  /// In en, this message translates to:
  /// **'Added to “{title}”'**
  String excusedRamadanAdded(String title);

  /// Snackbar after ending
  ///
  /// In en, this message translates to:
  /// **'Excused days ended. Everything counts as usual today.'**
  String get excusedEndedSnack;

  /// Snackbar when one amal stays paused today
  ///
  /// In en, this message translates to:
  /// **'Excused days ended. {amal} stays paused for today.'**
  String excusedEndedOneSnack(String amal);

  /// Snackbar when several stay paused today
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{Excused days ended. {countText} amals stay paused for today.}}'**
  String excusedEndedManySnack(num count, String countText);

  /// Snackbar when the end was an earlier day
  ///
  /// In en, this message translates to:
  /// **'Excused days ended. Today counts as usual.'**
  String get excusedEndedEarlierSnack;

  /// Empty state
  ///
  /// In en, this message translates to:
  /// **'No excused days yet.'**
  String get excusedPastEmpty;

  /// Range of an ongoing stretch, e.g. 'Nov 20 – now'
  ///
  /// In en, this message translates to:
  /// **'{start} – now'**
  String excusedRangeNow(String start);

  /// Length of a stretch
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{countText} day} other{{countText} days}}'**
  String excusedDayCount(num count, String countText);

  /// Length of an ongoing stretch
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{countText} day so far} other{{countText} days so far}}'**
  String excusedDaysSoFar(num count, String countText);

  /// Button that records excused days afterwards
  ///
  /// In en, this message translates to:
  /// **'Add days'**
  String get excusedAddDays;

  /// Sheet title
  ///
  /// In en, this message translates to:
  /// **'Edit excused days'**
  String get excusedEditTitle;

  /// Sheet title
  ///
  /// In en, this message translates to:
  /// **'Add excused days'**
  String get excusedAddTitle;

  /// Row label
  ///
  /// In en, this message translates to:
  /// **'First day'**
  String get excusedFirstDayLabel;

  /// Row label
  ///
  /// In en, this message translates to:
  /// **'Last day'**
  String get excusedLastDayLabel;

  /// Last day of an ongoing stretch
  ///
  /// In en, this message translates to:
  /// **'Still going'**
  String get excusedStillGoing;

  /// Button that opens the End sheet
  ///
  /// In en, this message translates to:
  /// **'End now'**
  String get excusedEndNow;

  /// Button
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get excusedDelete;

  /// Snackbar (with Undo)
  ///
  /// In en, this message translates to:
  /// **'Deleted.'**
  String get excusedDeletedSnack;

  /// Snackbar
  ///
  /// In en, this message translates to:
  /// **'Saved.'**
  String get excusedSavedSnack;

  /// Tooltip of the arrow that moves a date back a day
  ///
  /// In en, this message translates to:
  /// **'Previous day'**
  String get excusedPreviousDay;

  /// Tooltip of the arrow that moves a date forward a day
  ///
  /// In en, this message translates to:
  /// **'Next day'**
  String get excusedNextDay;

  /// Information page title
  ///
  /// In en, this message translates to:
  /// **'How excused days work'**
  String get excusedInfoTitle;

  /// Information page intro
  ///
  /// In en, this message translates to:
  /// **'When you\'re excused from some worship, your amals can pause. Paused days count as neither done nor missed, so your streaks wait for you.'**
  String get excusedInfoIntro;

  /// Info section heading
  ///
  /// In en, this message translates to:
  /// **'When to use it'**
  String get excusedInfo1Title;

  /// Info section
  ///
  /// In en, this message translates to:
  /// **'When you\'re excused from some worship: during a period, after childbirth, while ill or travelling, or while pregnant or nursing.'**
  String get excusedInfo1Body;

  /// Info section heading
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get excusedInfo2Title;

  /// Info section. Use the same translated labels as the buttons and screens it names
  ///
  /// In en, this message translates to:
  /// **'On Today, tap ⋮ and then Start excused days, or start from Settings › Excused days. Choose the reason and the first day: today, yesterday or an earlier date. Only one reason runs at a time. If two apply, choose the one that pauses more.'**
  String get excusedInfo2Body;

  /// Info section heading
  ///
  /// In en, this message translates to:
  /// **'While you\'re excused'**
  String get excusedInfo3Title;

  /// Info section
  ///
  /// In en, this message translates to:
  /// **'Paused amals gather in one Paused group at the bottom of Today, and their reminders stop. Everything else works as usual.'**
  String get excusedInfo3Body;

  /// Info section heading
  ///
  /// In en, this message translates to:
  /// **'If you do a paused amal'**
  String get excusedInfo4Title;

  /// Info section; Did it / Count it must match the buttons
  ///
  /// In en, this message translates to:
  /// **'Tap Did it, then Count it. It counts like a normal day, and your streak grows.'**
  String get excusedInfo4Body;

  /// Info section heading
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get excusedInfo5Title;

  /// Info section
  ///
  /// In en, this message translates to:
  /// **'Tap End on the banner on Today and choose when it ended. If it ended partway through a day, tick the amals that were still excused that day. The rest count as usual.'**
  String get excusedInfo5Body;

  /// Info section heading
  ///
  /// In en, this message translates to:
  /// **'What pauses'**
  String get excusedInfo6Title;

  /// Info section
  ///
  /// In en, this message translates to:
  /// **'Each reason has its own list, kept for next time. We suggest prayers and fasts for Period and Postpartum, fasting and Jumu\'ah for Illness and Travel, and fasting for Pregnancy & nursing. Change any list in Settings › Excused days. The five daily prayers pause only for Period and Postpartum. A change also applies to your past excused days.'**
  String get excusedInfo6Body;

  /// Info section heading
  ///
  /// In en, this message translates to:
  /// **'Your own reasons'**
  String get excusedInfo7Title;

  /// Info section
  ///
  /// In en, this message translates to:
  /// **'Add one with your own name and icon from the bottom of the reason list. Nothing pauses for it until you choose. Hide reasons you don\'t need from ⋮ beside the reason.'**
  String get excusedInfo7Body;

  /// Info section heading
  ///
  /// In en, this message translates to:
  /// **'Challenges'**
  String get excusedInfo8Title;

  /// Info section; 'Make up missed fasts' is the library challenge's name
  ///
  /// In en, this message translates to:
  /// **'A paused challenge waits too: its deadline moves back a day for each excused day. Challenges tied to dates, like Ramadan, can\'t move, so their target gets smaller instead. You can add missed Ramadan fasts to Make up missed fasts.'**
  String get excusedInfo8Body;

  /// Info section heading
  ///
  /// In en, this message translates to:
  /// **'Past excused days'**
  String get excusedInfo9Title;

  /// Info section
  ///
  /// In en, this message translates to:
  /// **'See, fix or add them in Settings › Excused days › Past excused days.'**
  String get excusedInfo9Body;

  /// Info section heading
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get excusedInfo10Title;

  /// Info section; keep the meaning exact: the app never sends it anywhere, the phone's own backup still includes it
  ///
  /// In en, this message translates to:
  /// **'Muhasaba never sends your excused days anywhere. Notifications never mention them, and the banner on Today never says why. Like the rest of your Muhasaba data, they\'re part of the backups you export and of your phone\'s own backup.'**
  String get excusedInfo10Body;

  /// Info section heading
  ///
  /// In en, this message translates to:
  /// **'About rulings'**
  String get excusedInfo11Title;

  /// Info section
  ///
  /// In en, this message translates to:
  /// **'Muhasaba doesn\'t give rulings. Scholars differ on some questions, such as reading Quran during a period, or which prayers are due when it ends partway through a day. Follow your school, and ask a scholar you trust.'**
  String get excusedInfo11Body;

  /// Chip on the Insights score card
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{countText} excused day not counted} other{{countText} excused days not counted}}'**
  String excusedNotCounted(num count, String countText);

  /// Line under the current streak: the streak waited over excused days
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{waited {countText} day} other{waited {countText} days}}'**
  String excusedWaited(num count, String countText);

  /// Heatmap legend entry for excused days
  ///
  /// In en, this message translates to:
  /// **'Excused'**
  String get excusedLegend;

  /// Pill on a challenge card when today is excused for it
  ///
  /// In en, this message translates to:
  /// **'Paused · excused'**
  String get excusedChallengePill;

  /// Challenge card line: the deadline moved back
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{+{countText} day for excused days} other{+{countText} days for excused days}}'**
  String excusedDaysAdded(num count, String countText);

  /// Challenge card line for date-bound challenges
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{countText} excused day came off its target} other{{countText} excused days came off its target}}'**
  String excusedCameOff(num count, String countText);

  /// Suffix joined with ' · ': progress was logged on an excused day
  ///
  /// In en, this message translates to:
  /// **'today counted'**
  String get excusedTodayCounted;

  /// Row on the amal and challenge forms; its value lists the reasons
  ///
  /// In en, this message translates to:
  /// **'Pauses when excused'**
  String get excusedPausesWhen;

  /// Value of that row when no reason pauses it
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get excusedNever;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'az',
    'bn',
    'bs',
    'en',
    'fa',
    'fr',
    'ha',
    'hi',
    'id',
    'kk',
    'ku',
    'ky',
    'ms',
    'ps',
    'so',
    'sq',
    'sw',
    'tg',
    'tk',
    'tr',
    'ur',
    'uz',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'az':
      return AppLocalizationsAz();
    case 'bn':
      return AppLocalizationsBn();
    case 'bs':
      return AppLocalizationsBs();
    case 'en':
      return AppLocalizationsEn();
    case 'fa':
      return AppLocalizationsFa();
    case 'fr':
      return AppLocalizationsFr();
    case 'ha':
      return AppLocalizationsHa();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'kk':
      return AppLocalizationsKk();
    case 'ku':
      return AppLocalizationsKu();
    case 'ky':
      return AppLocalizationsKy();
    case 'ms':
      return AppLocalizationsMs();
    case 'ps':
      return AppLocalizationsPs();
    case 'so':
      return AppLocalizationsSo();
    case 'sq':
      return AppLocalizationsSq();
    case 'sw':
      return AppLocalizationsSw();
    case 'tg':
      return AppLocalizationsTg();
    case 'tk':
      return AppLocalizationsTk();
    case 'tr':
      return AppLocalizationsTr();
    case 'ur':
      return AppLocalizationsUr();
    case 'uz':
      return AppLocalizationsUz();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
