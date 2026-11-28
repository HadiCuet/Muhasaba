// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get repeatsOnDaysHint => 'Berulang pada hari yang dipilih';

  @override
  String get newDayStarted => 'Hari baru telah dimulai';

  @override
  String get appTitle => 'Muhasabah';

  @override
  String get tabToday => 'Hari Ini';

  @override
  String get tabStats => 'Statistik';

  @override
  String get tabHistory => 'Riwayat';

  @override
  String get tabSettings => 'Pengaturan';

  @override
  String get tabChallenge => 'Tantangan';

  @override
  String get tabInsights => 'Statistik';

  @override
  String get insightsTitle => 'Statistik';

  @override
  String get insightsOverview => 'Ringkasan';

  @override
  String get insightsDaily => 'Harian';

  @override
  String get insightsArchive => 'Arsip';

  @override
  String get archivedEmpty =>
      'Belum ada apa-apa di sini. Amal yang Anda hapus dari pelacakan akan muncul di sini agar bisa dipulihkan.';

  @override
  String archivedStoppedOn(String date) {
    return 'Dihentikan pada $date';
  }

  @override
  String get archivedRestore => 'Pulihkan';

  @override
  String archivedRestored(String title) {
    return '\"$title\" kembali ke daftar Anda.';
  }

  @override
  String get newChallenge => 'Tantangan baru';

  @override
  String get newAmal => 'Amal baru';

  @override
  String get editAmal => 'Ubah amal';

  @override
  String get newAmalTitle => 'Amal baru';

  @override
  String get save => 'Simpan';

  @override
  String get cancel => 'Batal';

  @override
  String get close => 'Tutup';

  @override
  String get ok => 'OK';

  @override
  String get clear => 'Hapus';

  @override
  String get titleLabel => 'Judul';

  @override
  String get titleRequired => 'Judul wajib diisi';

  @override
  String get titleTooLong => 'Judul terlalu panjang';

  @override
  String get frequencyLabel => 'Frekuensi';

  @override
  String get frequencyDaily => 'Harian';

  @override
  String get frequencyWeekly => 'Mingguan';

  @override
  String get frequencyMonthly => 'Bulanan';

  @override
  String get categoryLabel => 'Kategori';

  @override
  String get categoryOther => 'Lainnya';

  @override
  String get categorySalah => 'Shalat';

  @override
  String get categoryDhikr => 'Dzikir';

  @override
  String get categoryQuran => 'Al-Quran';

  @override
  String get categoryCharity => 'Sedekah';

  @override
  String get categorySunnah => 'Sunnah';

  @override
  String get timesPerPeriod => 'Kali per periode';

  @override
  String get custom => 'Kustom';

  @override
  String get customTargetHint => 'cth. 50';

  @override
  String get targetAny => 'Berapa pun';

  @override
  String get targetAnyHelp =>
      'Tanpa target — berapa pun jumlahnya dihitung selesai';

  @override
  String get dayOfWeek => 'Hari dalam seminggu';

  @override
  String get anyDay => 'Bebas';

  @override
  String get anyDayHint =>
      'Hari apa saja (tetap terlihat hari ini, tersembunyi besok)';

  @override
  String onlyDayHint(String day) {
    return 'Hanya hari $day';
  }

  @override
  String get dateOfMonth => 'Tanggal dalam sebulan';

  @override
  String get repeatMode => 'Pengulangan';

  @override
  String get onSetDays => 'Pada hari tertentu';

  @override
  String get onSetDates => 'Pada tanggal tertentu';

  @override
  String get anyDayMode => 'Hari apa saja';

  @override
  String get datesOfMonth => 'Tanggal';

  @override
  String get daysPerWeekQuestion => 'Berapa hari dalam seminggu?';

  @override
  String get daysPerMonthQuestion => 'Berapa hari dalam sebulan?';

  @override
  String get pickAtLeastOneDay => 'Pilih setidaknya satu hari';

  @override
  String get pickAtLeastOneDate => 'Pilih setidaknya satu tanggal';

  @override
  String get previewDaily => 'Berulang setiap hari';

  @override
  String previewWeeklyDays(String days) {
    return 'Berulang setiap $days';
  }

  @override
  String previewWeeklyAny(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari',
    );
    return 'Berulang $_temp0 mana saja dalam seminggu';
  }

  @override
  String previewMonthlyDates(int count, String dates) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Berulang pada tanggal $dates setiap bulan',
    );
    return '$_temp0';
  }

  @override
  String previewMonthlyAny(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari',
    );
    return 'Berulang $_temp0 mana saja dalam sebulan';
  }

  @override
  String get anyDate => 'Bebas';

  @override
  String get anyDateHint =>
      'Tanggal apa saja (tetap terlihat hari ini, tersembunyi besok)';

  @override
  String onlyDateHint(String date) {
    return 'Hanya tanggal $date';
  }

  @override
  String get startPreChecked => 'Otomatis tercentang';

  @override
  String get startPreCheckedSubtitle =>
      'Saat periode baru dimulai, amal ini otomatis ditandai selesai sampai Anda menghapus centangnya.';

  @override
  String get reminder => 'Pengingat';

  @override
  String get reminderNone => 'Tidak ada';

  @override
  String reminderTime(String time) {
    return 'Pengingat: $time';
  }

  @override
  String get reminderPermissionWarning =>
      'Pengingat disimpan, tetapi notifikasi tidak diizinkan. Aktifkan di pengaturan sistem untuk menerima notifikasi.';

  @override
  String get settingsReminders => 'Pengingat';

  @override
  String get dailyReminder => 'Pengingat harian';

  @override
  String get dailyReminderSubtitle =>
      'Pengingat ringan untuk mencatat amal Anda';

  @override
  String get dailyReminderTimeLabel => 'Waktu pengingat';

  @override
  String get dailyReminderBody =>
      'Luangkan waktu sejenak untuk mencatat amal hari ini.';

  @override
  String get groupByCategory => 'Kelompokkan berdasarkan kategori';

  @override
  String get flatList => 'Daftar biasa';

  @override
  String errorGeneric(String error) {
    return 'Kesalahan: $error';
  }

  @override
  String get todayEmptyHint => 'Ketuk + untuk menambahkan amal pertama Anda.';

  @override
  String get noteLabel => 'Catatan';

  @override
  String get noteHint => 'cth. Shalat di masjid';

  @override
  String get completed => 'selesai';

  @override
  String get notCompleted => 'belum selesai';

  @override
  String progressOf(String progress, String target) {
    return '$progress dari $target selesai';
  }

  @override
  String progressOpen(String count) {
    return '$count selesai';
  }

  @override
  String get removeFromToday => 'Hapus dari hari ini';

  @override
  String get removeFromTodaySubtitle =>
      'Sembunyikan untuk hari ini saja. Akan muncul lagi besok.';

  @override
  String get removeFromTracking => 'Hapus dari pelacakan';

  @override
  String get removeFromTrackingSubtitle =>
      'Hapus permanen dari daftar Anda. Riwayat tetap tersimpan.';

  @override
  String get chooseIcon => 'Pilih ikon';

  @override
  String get iconNone => 'Tidak ada';

  @override
  String get recentlyUsed => 'Terakhir Digunakan';

  @override
  String get emojiSectionGeneral => 'Umum';

  @override
  String get categoryNameHint => 'Nama';

  @override
  String get categoryNew => '+ Baru';

  @override
  String get categoryNewSheetTitle => 'Kategori baru';

  @override
  String get categoryEditSheetTitle => 'Ubah kategori';

  @override
  String get addAmal => 'Tambah Amal';

  @override
  String get customAmal => 'Amal Kustom';

  @override
  String get amalTasbih => 'Tasbih 33x';

  @override
  String get amalIstighfar => 'Istighfar';

  @override
  String get amalSurahKahf => 'Surah Al-Kahfi';

  @override
  String get amalSadaqah => 'Sedekah';

  @override
  String get amalTahajjud => 'Tahajud';

  @override
  String get amalDuha => 'Shalat Dhuha';

  @override
  String get amalFajr => 'Subuh';

  @override
  String get amalDhuhr => 'Zuhur';

  @override
  String get amalAsr => 'Ashar';

  @override
  String get amalMaghrib => 'Maghrib';

  @override
  String get amalIsha => 'Isya';

  @override
  String get amalMorningAdhkar => 'Dzikir Pagi';

  @override
  String get amalEveningAdhkar => 'Dzikir Petang';

  @override
  String get amalTilawah => 'Tilawah';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String settingsLoadError(String error) {
    return 'Gagal memuat pengaturan:\n$error';
  }

  @override
  String get sectionDayBoundary => 'Batas hari';

  @override
  String get rolloverHour => 'Jam pergantian hari';

  @override
  String get rolloverAtMidnight => 'Hari ini berakhir pada tengah malam.';

  @override
  String rolloverSubtitle(String time) {
    return 'Amal kemarin tetap bisa diubah hingga pukul $time.';
  }

  @override
  String get pickRolloverHour => 'Pilih jam pergantian hari';

  @override
  String get sectionWeekMonth => 'Minggu & bulan';

  @override
  String get startOfWeek => 'Awal minggu';

  @override
  String get startOfMonth => 'Awal bulan';

  @override
  String get startOfMonthClamped =>
      'Tanggal setelah 28 disesuaikan ke hari terakhir pada bulan yang lebih pendek.';

  @override
  String get sectionAppearance => 'Tampilan';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Terang';

  @override
  String get themeDark => 'Gelap';

  @override
  String get sectionLanguage => 'Bahasa';

  @override
  String get language => 'Bahasa';

  @override
  String get systemDefault => 'Bawaan sistem';

  @override
  String get aboutTitle => 'Muhasabah';

  @override
  String get aboutSubtitle =>
      'Jurnal pribadi untuk muhasabah amal ibadah. Semua data tersimpan di perangkat ini.';

  @override
  String get statsTitle => 'Statistik';

  @override
  String statsLoadError(String error) {
    return 'Gagal memuat statistik:\n$error';
  }

  @override
  String get perAmal => 'Per amal';

  @override
  String get thisWeek => 'Minggu ini';

  @override
  String get thisMonth => 'Bulan ini';

  @override
  String get totalCompletions => 'total selesai';

  @override
  String get streakCurrent => 'Saat ini';

  @override
  String get streakLongest => 'Terpanjang';

  @override
  String get ratioWeek => 'Minggu';

  @override
  String get ratioMonth => 'Bulan';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hari',
      one: 'hari',
    );
    return '$_temp0';
  }

  @override
  String streakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'minggu',
      one: 'minggu',
    );
    return '$_temp0';
  }

  @override
  String streakMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'bulan',
      one: 'bulan',
    );
    return '$_temp0';
  }

  @override
  String get frequencyBadgeDaily => 'harian';

  @override
  String get frequencyBadgeWeekly => 'mingguan';

  @override
  String get frequencyBadgeMonthly => 'bulanan';

  @override
  String get statsEmpty =>
      'Belum ada amal. Tambahkan di Hari Ini untuk mulai melacak.';

  @override
  String get statsToday => 'Hari Ini';

  @override
  String get statsThisWeek => 'Minggu Ini';

  @override
  String get statsThisMonth => 'Bulan Ini';

  @override
  String get statsAllTime => 'Sepanjang Waktu';

  @override
  String get statsCustomRange => 'Rentang Kustom';

  @override
  String get statsAllCategories => 'Semua';

  @override
  String get statsAllAmals => 'Semua';

  @override
  String get statsCompleted => 'Selesai';

  @override
  String get statsExpected => 'Target';

  @override
  String get statsVsPrevious => 'vs Sebelumnya';

  @override
  String get statsByCategory => 'Per Kategori';

  @override
  String get statsPerAmal => 'Per Amal';

  @override
  String get statsTotalCaption => 'total';

  @override
  String statsDaysFraction(String done, String expectedText, num expected) {
    String _temp0 = intl.Intl.pluralLogic(
      expected,
      locale: localeName,
      other: 'hari',
      one: 'hari',
    );
    return '$done/$expectedText $_temp0';
  }

  @override
  String get statsCurrentStreak => 'Runtunan Saat Ini';

  @override
  String get statsBestStreak => 'Runtunan Terbaik';

  @override
  String get statsTotalDays => 'Total Hari';

  @override
  String get statsConsistency => 'Konsistensi';

  @override
  String get statsLast5Weeks => '5 minggu terakhir';

  @override
  String get statsDailyBreakdown => 'Rincian Harian';

  @override
  String get statsCompletionRate => 'Tingkat penyelesaian';

  @override
  String get statsAmountPerDay => 'Jumlah per hari';

  @override
  String statsCountTotal(String count) {
    return 'Total $count';
  }

  @override
  String statsCountAvg(String amount) {
    return 'Rata-rata $amount/hari';
  }

  @override
  String statsCountBest(String count, String day) {
    return 'Tertinggi $count · $day';
  }

  @override
  String get statsFilterTime => 'Waktu';

  @override
  String get statsFilterCategory => 'Kategori';

  @override
  String get statsFilterAmal => 'Amal';

  @override
  String get statsStreaks => 'Runtunan';

  @override
  String get statsSelectDateRange => 'Pilih rentang tanggal';

  @override
  String get historyTitle => 'Riwayat';

  @override
  String get jumpToDate => 'Lompat ke tanggal';

  @override
  String historyEmptyDay(String date) {
    return 'Tidak ada amal yang tercatat pada $date';
  }

  @override
  String get streakUnitD => 'h';

  @override
  String get streakUnitW => 'm';

  @override
  String get streakUnitM => 'b';

  @override
  String get mondayShort => 'Sen';

  @override
  String get tuesdayShort => 'Sel';

  @override
  String get wednesdayShort => 'Rab';

  @override
  String get thursdayShort => 'Kam';

  @override
  String get fridayShort => 'Jum';

  @override
  String get saturdayShort => 'Sab';

  @override
  String get sundayShort => 'Min';

  @override
  String get mondayFull => 'Senin';

  @override
  String get tuesdayFull => 'Selasa';

  @override
  String get wednesdayFull => 'Rabu';

  @override
  String get thursdayFull => 'Kamis';

  @override
  String get fridayFull => 'Jumat';

  @override
  String get saturdayFull => 'Sabtu';

  @override
  String get sundayFull => 'Minggu';

  @override
  String get hadith0 =>
      '\"Amalan yang paling dicintai Allah adalah yang dilakukan secara konsisten, meskipun sedikit.\"\n— Bukhari & Muslim';

  @override
  String get hadith2 =>
      '\"Apabila anak Adam meninggal dunia, terputuslah amalnya kecuali tiga perkara: sedekah jariyah, ilmu yang bermanfaat, atau anak saleh yang mendoakannya.\"\n— Muslim';

  @override
  String get hadith3 =>
      '\"Barangsiapa mengerjakan dua shalat di waktu dingin (Subuh dan Ashar), ia akan masuk surga.\"\n— Bukhari';

  @override
  String get hadith4 =>
      '\"Sesungguhnya Allah tidak melihat rupa dan hartamu, tetapi Dia melihat hati dan amalmu.\"\n— Muslim';

  @override
  String get hadith6 =>
      '\"Mudahkanlah dan jangan mempersulit; berilah kabar gembira dan jangan membuat orang lari.\"\n— Bukhari';

  @override
  String get hadith7 =>
      '\"Barangsiapa menempuh jalan untuk menuntut ilmu, Allah akan memudahkan baginya jalan menuju surga.\"\n— Muslim';

  @override
  String get hadith8 => '\"Sedekah tidak mengurangi harta.\"\n— Muslim';

  @override
  String get hadith9 =>
      '\"Mukmin yang kuat lebih baik dan lebih dicintai Allah daripada mukmin yang lemah, dan pada keduanya ada kebaikan.\"\n— Muslim';

  @override
  String get hadith10 =>
      '\"Barangsiapa membaca \'SubhanAllah wa bihamdihi\' seratus kali dalam sehari, dosanya akan diampuni walaupun sebanyak buih di lautan.\"\n— Bukhari & Muslim';

  @override
  String get hadith12 =>
      '\"Barangsiapa membaca Ayat Kursi setelah setiap shalat wajib, tidak ada yang menghalanginya masuk surga kecuali kematian.\"\n— Nasa\'i';

  @override
  String get hadith13 =>
      '\"Perkataan yang baik adalah sedekah.\"\n— Bukhari & Muslim';

  @override
  String get hadith14 =>
      '\"Barangsiapa beriman kepada Allah dan hari akhir, hendaklah berkata baik atau diam.\"\n— Bukhari & Muslim';

  @override
  String get hadith15 =>
      '\"Orang yang mengurus janda atau orang miskin seperti pejuang di jalan Allah.\"\n— Bukhari & Muslim';

  @override
  String get hadith16 =>
      '\"Tersenyum kepada saudaramu adalah sedekah.\"\n— Tirmidzi';

  @override
  String get hadith17 =>
      '\"Sebaik-baik kalian adalah yang mempelajari Al-Quran dan mengajarkannya.\"\n— Bukhari';

  @override
  String get hadith18 =>
      '\"Tidaklah seseorang memakan makanan yang lebih baik daripada hasil kerja tangannya sendiri.\"\n— Bukhari';

  @override
  String get hadith19 =>
      '\"Sesungguhnya Allah Maha Lembut dan mencintai kelembutan dalam segala hal.\"\n— Bukhari & Muslim';

  @override
  String historyDayCompleted(String completed, String total) {
    return '$completed dari $total selesai';
  }

  @override
  String get settingsSchedule => 'Jadwal';

  @override
  String get settingsAppearance => 'Tampilan';

  @override
  String get settingsAboutTagline => 'Teman ibadah harian Anda';

  @override
  String get settingsRolloverSub => 'Saat hari berganti';

  @override
  String get settingsAbout => 'Tentang';

  @override
  String get settingsVersion => 'Versi';

  @override
  String get settingsDeveloper => 'Pengembang';

  @override
  String get settingsSupport => 'Dukungan';

  @override
  String get settingsRate => 'Beri nilai aplikasi';

  @override
  String get settingsContact => 'Hubungi kami';

  @override
  String get settingsReportBug => 'Laporkan bug';

  @override
  String get settingsRequestFeature => 'Usulkan fitur';

  @override
  String settingsSupportFallback(String email) {
    return 'Tidak dapat membuka aplikasi email. Silakan kirim email ke $email.';
  }

  @override
  String mailFallbackBody(String email) {
    return 'Anda dapat mengirim email kepada kami di $email.';
  }

  @override
  String get mailFallbackCopy => 'Salin alamat';

  @override
  String get mailFallbackCopied => 'Disalin';

  @override
  String get mailFallbackOpenApp => 'Buka aplikasi email';

  @override
  String get settingsPrivacyPolicy => 'Kebijakan Privasi';

  @override
  String get settingsPrivacyOpenFailed =>
      'Tidak dapat membuka kebijakan privasi.';

  @override
  String get hadith20 =>
      '\"Barangsiapa berpuasa Ramadan karena iman dan mengharap pahala, diampunilah dosa-dosanya yang telah lalu.\"\n— Bukhari & Muslim';

  @override
  String get hadith22 =>
      '\"Doa antara azan dan iqamah tidak ditolak.\"\n— Abu Dawud';

  @override
  String get hadith23 =>
      '\"Barangsiapa membangun masjid karena Allah, Allah akan membangunkan untuknya rumah di surga.\"\n— Bukhari & Muslim';

  @override
  String get hadith24 =>
      '\"Sebaik-baik shaf laki-laki adalah yang pertama, dan sebaik-baik shaf perempuan adalah yang terakhir.\"\n— Muslim';

  @override
  String get hadith25 => '\"Puasa adalah perisai dari api neraka.\"\n— Nasa\'i';

  @override
  String get hadith26 =>
      '\"Barangsiapa shalat dua belas rakaat sunnah, dibangunkan untuknya rumah di surga.\"\n— Muslim';

  @override
  String get hadith27 =>
      '\"Orang yang mahir membaca Al-Quran akan bersama para malaikat yang mulia.\"\n— Bukhari & Muslim';

  @override
  String get hadith29 =>
      '\"Sebaik-baik sedekah adalah memberi air minum.\"\n— Ahmad';

  @override
  String get hadith30 =>
      '\"Barangsiapa menghilangkan satu kesusahan dari seorang mukmin, Allah akan menghilangkan satu kesusahan darinya pada Hari Kiamat.\"\n— Muslim';

  @override
  String get hadith32 =>
      '\"Malu adalah bagian dari iman.\"\n— Bukhari & Muslim';

  @override
  String get hadith34 =>
      '\"Barangsiapa bersabar, Allah akan memberinya kesabaran.\"\n— Bukhari & Muslim';

  @override
  String get hadith36 =>
      '\"Tidaklah sempurna iman salah seorang di antara kalian hingga ia mencintai untuk saudaranya apa yang ia cintai untuk dirinya sendiri.\"\n— Bukhari & Muslim';

  @override
  String get hadith37 =>
      '\"Berilah makan orang yang lapar, jenguklah orang yang sakit, dan bebaskanlah tawanan.\"\n— Bukhari';

  @override
  String get hadith38 =>
      '\"Orang yang kuat bukanlah yang pandai bergulat, melainkan yang mampu mengendalikan dirinya saat marah.\"\n— Bukhari & Muslim';

  @override
  String get hadith40 =>
      '\"Ucapkanlah \'SubhanAllah\', \'Alhamdulillah\', dan \'Allahu Akbar\' masing-masing tiga puluh tiga kali setelah setiap shalat.\"\n— Muslim';

  @override
  String get hadith41 =>
      '\"Sebaik-baik dzikir adalah La ilaha illallah.\"\n— Tirmidzi';

  @override
  String get hadith42 =>
      '\"Ada dua nikmat yang sering disia-siakan banyak orang: kesehatan dan waktu luang.\"\n— Bukhari';

  @override
  String get hadith43 =>
      '\"Manfaatkanlah lima sebelum lima: masa muda sebelum tua, sehat sebelum sakit, kaya sebelum miskin, waktu luang sebelum sibuk, dan hidup sebelum mati.\"\n— Hakim';

  @override
  String get hadith44 =>
      '\"Barangsiapa membaca Surah Al-Ikhlas sepuluh kali, Allah akan membangunkan untuknya sebuah rumah di surga.\"\n— Ahmad';

  @override
  String get hadith45 =>
      '\"Shalat terbaik setelah shalat wajib adalah shalat malam.\"\n— Muslim';

  @override
  String get hadith46 =>
      '\"Sedekah memadamkan dosa sebagaimana air memadamkan api.\"\n— Tirmidzi';

  @override
  String get hadith47 =>
      '\"Orang yang menyambung tali silaturahmi bukanlah yang membalas kebaikan, melainkan yang tetap menyambungnya meskipun diputuskan.\"\n— Bukhari';

  @override
  String get hadith49 =>
      '\"Barangsiapa makan lalu berkata: \'Segala puji bagi Allah yang telah memberiku makan ini dan menganugerahkannya tanpa daya dan kekuatan dariku,\' maka dosa-dosanya yang lalu akan diampuni.\"\n— Tirmidzi';

  @override
  String get hadith53 =>
      '\"Janganlah meremehkan kebaikan sekecil apa pun, meskipun hanya bertemu saudaramu dengan wajah berseri.\"\n— Muslim';

  @override
  String get hadith54 =>
      '\"Sebaik-baik kalian adalah yang terbaik terhadap keluarganya.\"\n— Tirmidzi';

  @override
  String get hadith55 =>
      '\"Barangsiapa membaca dua ayat terakhir Surah Al-Baqarah pada malam hari, maka itu cukup baginya.\"\n— Bukhari & Muslim';

  @override
  String get hadith56 =>
      '\"Dunia adalah perhiasan, dan sebaik-baik perhiasan adalah istri yang salehah.\"\n— Muslim';

  @override
  String get hadith57 =>
      '\"Tiga doa yang tidak ditolak: doa orang yang berpuasa, pemimpin yang adil, dan orang yang teraniaya.\"\n— Tirmidzi';

  @override
  String get hadith58 =>
      '\"Barangsiapa bershalawat kepadaku sekali, Allah akan bershalawat kepadanya sepuluh kali.\"\n— Muslim';

  @override
  String get hadith65 =>
      '\"Mukmin adalah cermin bagi mukmin lainnya.\"\n— Abu Dawud';

  @override
  String get hadith66 =>
      '\"Kejujuran membawa kepada kebaikan, dan kebaikan membawa kepada surga.\"\n— Bukhari & Muslim';

  @override
  String get hadith67 =>
      '\"Kembalikanlah amanah kepada yang mempercayaimu, dan jangan berkhianat kepada yang mengkhianatimu.\"\n— Abu Dawud & Tirmidzi';

  @override
  String get hadith68 =>
      '\"Tidaklah seorang muslim tertimpa kelelahan, penyakit, kesedihan, kesusahan, gangguan, atau kegelisahan, bahkan tertusuk duri sekalipun, melainkan Allah menghapus sebagian dosanya karenanya.\"\n— Bukhari & Muslim';

  @override
  String get hadith69 =>
      '\"Doa seorang muslim untuk saudaranya tanpa sepengetahuannya selalu dikabulkan.\"\n— Muslim';

  @override
  String get hadith70 =>
      '\"Barangsiapa meminta surga kepada Allah tiga kali, surga berkata: Ya Allah, masukkanlah ia ke surga.\"\n— Tirmidzi';

  @override
  String get hadith71 =>
      '\"Puasa yang paling utama setelah Ramadan adalah puasa di bulan Allah, Muharram.\"\n— Muslim';

  @override
  String get hadith72 =>
      '\"Barangsiapa menunaikan haji dan tidak berkata-kata kotor serta tidak berbuat fasik, maka ia kembali seperti hari ia dilahirkan ibunya.\"\n— Bukhari & Muslim';

  @override
  String get hadith73 =>
      '\"Umrah ke umrah adalah penghapus dosa di antara keduanya.\"\n— Bukhari & Muslim';

  @override
  String get hadith74 =>
      '\"Bersegeralah melakukan amal kebaikan sebelum datang fitnah bagaikan potongan malam yang gelap.\"\n— Muslim';

  @override
  String get hadith75 =>
      '\"Dua rakaat fajar lebih baik daripada dunia dan seisinya.\"\n— Muslim';

  @override
  String get hadith77 =>
      '\"Seandainya kalian bertawakal kepada Allah dengan sebenar-benarnya, niscaya Dia akan memberi kalian rezeki sebagaimana Dia memberi rezeki kepada burung.\"\n— Tirmidzi';

  @override
  String get hadith78 =>
      '\"Barangsiapa menjenguk orang sakit, ia berada di taman surga hingga ia kembali.\"\n— Muslim';

  @override
  String get hadith79 =>
      '\"Sebarkanlah salam, berilah makan, dan shalatlah di malam hari saat orang-orang tidur — kalian akan masuk surga dengan selamat.\"\n— Tirmidzi';

  @override
  String get hadith80 =>
      '\"Barangsiapa tidak berterima kasih kepada manusia, maka ia tidak bersyukur kepada Allah.\"\n— Tirmidzi';

  @override
  String get hadith81 =>
      '\"Tidak boleh iri kecuali dalam dua hal: seseorang yang diberi harta oleh Allah lalu ia membelanjakannya di jalan yang benar, dan seseorang yang diberi hikmah oleh Allah lalu ia memutuskan perkara dengannya dan mengajarkannya.\"\n— Bukhari & Muslim';

  @override
  String get hadith82 =>
      '\"Seseorang itu mengikuti agama temannya, maka hendaklah salah seorang dari kalian melihat siapa yang ia jadikan teman.\"\n— Abu Dawud & Tirmidzi';

  @override
  String get hadith85 =>
      '\"Barangsiapa meninggalkan sesuatu karena Allah, Allah akan menggantinya dengan yang lebih baik.\"\n— Ahmad';

  @override
  String get hadith86 =>
      '\"Barangsiapa menutupi aib seorang muslim, Allah akan menutupi aibnya pada Hari Kiamat.\"\n— Bukhari & Muslim';

  @override
  String get hadith87 =>
      '\"Jadilah di dunia ini seakan-akan engkau orang asing atau musafir.\"\n— Bukhari';

  @override
  String get hadith88 =>
      '\"Barangsiapa memudahkan orang yang dalam kesulitan, Allah akan memudahkannya di dunia dan akhirat.\"\n— Muslim';

  @override
  String get hadith89 =>
      '\"Sesungguhnya setiap amal tergantung pada niatnya.\"\n— Bukhari & Muslim';

  @override
  String get hadith90 =>
      '\"Jauhilah prasangka, karena prasangka adalah ucapan yang paling dusta.\"\n— Bukhari & Muslim';

  @override
  String get hadith93 =>
      '\"Makanlah bersama-sama dan sebutlah nama Allah, niscaya akan diberkahi untuk kalian.\"\n— Abu Dawud';

  @override
  String get hadith94 =>
      '\"Tidak ada kaum yang duduk berdzikir kepada Allah kecuali para malaikat mengelilingi mereka, rahmat meliputi mereka, dan ketenangan turun kepada mereka.\"\n— Muslim';

  @override
  String get hadith95 =>
      '\"Allah tidak menambahkan kepada seorang hamba yang memaafkan kecuali kemuliaan.\"\n— Muslim';

  @override
  String get hadith96 =>
      '\"Ikatlah untamu, kemudian bertawakallah kepada Allah.\"\n— Tirmidzi';

  @override
  String get hadith97 =>
      '\"Sungguh menakjubkan urusan orang beriman — segala sesuatunya baik baginya.\"\n— Muslim';

  @override
  String get hadith98 =>
      '\"Seorang muslim adalah saudara bagi muslim lainnya: ia tidak menzaliminya, tidak meninggalkannya, dan tidak menghinakannya.\"\n— Muslim';

  @override
  String get delete => 'Hapus';

  @override
  String get remove => 'Hapus';

  @override
  String get deleteAmalConfirmTitle => 'Hapus dari pelacakan?';

  @override
  String deleteAmalConfirmBody(String title) {
    return '\"$title\" akan disembunyikan dari daftar Anda. Riwayat Anda tetap tersimpan.';
  }

  @override
  String get genericError => 'Terjadi kesalahan. Silakan coba lagi.';

  @override
  String get notificationChannelName => 'Pengingat amal';

  @override
  String get notificationChannelDescription =>
      'Pengingat harian untuk amal yang Anda lacak.';

  @override
  String get invalidAmalId => 'ID amal tidak valid';

  @override
  String get tutorialSettingsRow => 'Cara menggunakan Muhasabah';

  @override
  String get tutorialSkip => 'Lewati';

  @override
  String get tutorialNext => 'Lanjut';

  @override
  String get tutorialDone => 'Selesai';

  @override
  String get tutorialTapTitle => 'Ketuk untuk menyelesaikan';

  @override
  String get tutorialTapBody =>
      'Satu ketukan menandai amal selesai untuk hari ini. Ketuk lagi untuk membatalkan.';

  @override
  String get tutorialEditTitle => 'Ketuk dua kali untuk mengubah';

  @override
  String get tutorialEditBody =>
      'Membuka formulir untuk mengubahnya — ganti namanya, atau atur seberapa sering diulang.';

  @override
  String get tutorialReorderTitle => 'Tekan dan tahan untuk menyusun ulang';

  @override
  String get tutorialReorderBody =>
      'Tahan baris, lalu seret. Urutannya akan tersimpan.';

  @override
  String get tutorialRemoveTitle => 'Geser untuk menghapus';

  @override
  String get tutorialRemoveBody =>
      'Geser baris ke samping untuk menyembunyikannya hari ini, atau berhenti melacaknya.';

  @override
  String get tutorialCountTitle => 'Menghitung pengulangan';

  @override
  String get tutorialCountBody =>
      'Untuk amal dengan target lebih dari satu, gunakan − dan + untuk setiap pengulangan.';

  @override
  String get tutorialViewTitle => 'Per kategori atau satu daftar';

  @override
  String get tutorialViewBody =>
      'Beralih antara pengelompokan berdasarkan kategori dan satu daftar biasa.';

  @override
  String get tutorialLibraryTitle => 'Tambahkan amal siap pakai';

  @override
  String get tutorialLibraryBody =>
      'Jelajahi Pustaka Amal per kategori, lalu ketuk + untuk menambahkan amal ke Hari Ini.';

  @override
  String get tutorialChallengeLogTitle => 'Ketuk untuk mencatat hari ini';

  @override
  String get tutorialChallengeLogBody =>
      'Satu ketukan mencatat hari ini. Pada tantangan dengan hitungan, tiap ketukan menambah satu langkah.';

  @override
  String get tutorialChallengeOpenTitle => 'Ketuk dua kali untuk membuka';

  @override
  String get tutorialChallengeOpenBody =>
      'Membuka tantangan — lihat setiap hari, lengkapi hari yang terlewat, atau hapus tantangan.';

  @override
  String get tutorialChallengeDeleteBody =>
      'Geser kartu ke samping untuk menghapus tantangan.';

  @override
  String get tutorialChallengeAmountTitle => 'Mencatat jumlah tepat';

  @override
  String get tutorialChallengeAmountBody =>
      'Gunakan − dan + untuk mengubah, atau ketuk angkanya untuk mengetik jumlah tepat.';

  @override
  String get challengeOpenDetailsAction => 'Buka detail tantangan';

  @override
  String get challengesActive => 'Aktif';

  @override
  String get challengesPast => 'Sebelumnya';

  @override
  String challengeJustFinished(int count, String title) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tantangan telah berakhir — terbaru $title',
      one: '$title telah berakhir',
    );
    return '$_temp0';
  }

  @override
  String get challengeSectionEnded => 'Berakhir';

  @override
  String get challengesPastEmpty => 'Belum ada yang selesai.';

  @override
  String get challengesEmptyTitle => 'Belum ada tantangan';

  @override
  String get challengesEmptyBody =>
      'Tetapkan target untuk diri Anda — misalnya 20 rakaat dalam 7 hari — dan lacak di sini.';

  @override
  String get editChallenge => 'Ubah tantangan';

  @override
  String get deleteChallenge => 'Hapus tantangan';

  @override
  String get deleteChallengeConfirm =>
      'Hapus tantangan ini beserta seluruh catatan kemajuannya?';

  @override
  String get challengeShapeQuestion => 'Jenis tantangan apa ini?';

  @override
  String get challengeShapeTotal => 'Total yang ingin dicapai';

  @override
  String get challengeShapeTotalBody =>
      '1000 shalawat, 30 juz. Anda mencatat jumlah dan totalnya bertambah.';

  @override
  String get challengeShapeStreak => 'Runtunan harian';

  @override
  String get challengeShapeStreakBody =>
      'Tahajud, Subuh berjamaah. Satu centang sehari, jumlahnya tidak penting.';

  @override
  String get challengeTargetLabel => 'Target';

  @override
  String get challengeTargetRequired => 'Masukkan target lebih dari nol';

  @override
  String get challengeUnitLabel => 'Satuan (opsional)';

  @override
  String get challengeUnitHint => 'rakaat, halaman, kali';

  @override
  String get challengeOneTapAdds => 'Sekali ketuk menambah';

  @override
  String get challengeHowManyDays => 'Berapa hari?';

  @override
  String get challengeReachHowMuch => 'Targetnya berapa?';

  @override
  String get challengeSpreadOver => 'Rentang waktu';

  @override
  String get challengeSpreadEveryDay => 'Setiap hari';

  @override
  String get challengeSpreadLonger => 'Rentang lebih panjang';

  @override
  String get challengeByWhen => 'Sampai kapan?';

  @override
  String get challengeWindowDuration => 'Selesai dalam';

  @override
  String get challengeByDate => 'Sampai tanggal';

  @override
  String challengePlanRange(String start, String end) {
    return '$start sampai $end';
  }

  @override
  String challengePlanExact(String start, String end) {
    return '$start sampai $end · satu sehari, setiap hari';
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
    return '$start sampai $end · $target dari $window hari — $slack boleh terlewat';
  }

  @override
  String challengePlanRate(String start, String end, String rate) {
    return '$start sampai $end · sekitar $rate sehari';
  }

  @override
  String challengePlanOpen(String start) {
    return 'Mulai $start · tanpa batas waktu';
  }

  @override
  String challengeTooTight(
    String target,
    String window,
    num targetCount,
    num windowCount,
  ) {
    return '$target hari tidak muat dalam $window hari — runtunan dihitung satu per hari.';
  }

  @override
  String challengeDurationLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari',
    );
    return '$_temp0';
  }

  @override
  String get challengeStartDate => 'Mulai';

  @override
  String get challengeEndDate => 'Berakhir';

  @override
  String challengeProgressCount(String done, String target, String unit) {
    return '$done dari $target $unit';
  }

  @override
  String challengeProgressPlain(String done, String target) {
    return '$done dari $target';
  }

  @override
  String challengeProgressDays(String done, String target) {
    return '$done dari $target hari';
  }

  @override
  String challengeDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari lagi',
    );
    return '$_temp0';
  }

  @override
  String get challengeNoDeadline => 'Tanpa batas waktu';

  @override
  String challengeOnTrack(String rate) {
    return 'Sesuai target · $rate/hari';
  }

  @override
  String challengeBehind(String rate) {
    return 'Tertinggal · butuh $rate/hari';
  }

  @override
  String challengeLastDay(String remaining) {
    return 'Hari terakhir · sisa $remaining';
  }

  @override
  String get challengeReached => 'Target tercapai';

  @override
  String get challengeCompleted => 'Selesai';

  @override
  String challengeEnded(String done, String target) {
    return 'Berakhir · $done dari $target';
  }

  @override
  String get challengeExpiredTitle => 'Tantangan berakhir';

  @override
  String challengeExpiredBody(String title, String done, String target) {
    return '$title berakhir di angka $done dari $target.';
  }

  @override
  String get challengeExtend => 'Perpanjang';

  @override
  String get challengeRestart => 'Mulai lagi';

  @override
  String get challengeArchive => 'Arsipkan';

  @override
  String get challengeDailyBreakdown => 'Catatan harian';

  @override
  String challengeNudgeBody(String title, String rate) {
    return '$title: $rate per hari agar selesai tepat waktu.';
  }

  @override
  String challengeLastDayBody(String title, String remaining) {
    return '$title: hari terakhir — sisa $remaining.';
  }

  @override
  String get challengeGroupGoal => 'Tujuan';

  @override
  String get challengeGroupShape => 'Jenis';

  @override
  String get challengeGroupPlan => 'Rencana';

  @override
  String get challengeGroupReminders => 'Pengingat';

  @override
  String get challengePreview => 'Pratinjau';

  @override
  String get challengeTmplTahajjud => '40 malam Tahajud';

  @override
  String get challengeTmplSalawat => '1000 Shalawat';

  @override
  String get challengeTmplKhatm => 'Khatam Al-Quran 30 hari';

  @override
  String get challengeTmplFajrJamaah => '30 hari Subuh berjamaah';

  @override
  String get challengeTmplSadaqah => 'Sedekah 30 hari';

  @override
  String get challengeTmplJamaah40 => '40 hari shalat lima waktu berjamaah';

  @override
  String get challengeTmplOnTime => '30 hari, kelima shalat tepat waktu';

  @override
  String get challengeTmplRawatib => '30 hari, 12 rakaat sunnah rawatib';

  @override
  String get challengeTmplTaraweeh => 'Tarawih setiap malam Ramadan';

  @override
  String get challengeTmplLastTenQiyam => 'Qiyamul lail 10 malam terakhir';

  @override
  String get challengeTmplIstighfar => '30 hari istighfar';

  @override
  String get challengeTmplAdhkar => '40 hari dzikir pagi dan petang';

  @override
  String get challengeTmplLearnDuas => 'Belajar 30 doa';

  @override
  String get challengeTmplKhatmYear => 'Khatam Al-Quran dalam setahun';

  @override
  String get challengeTmplMulk => 'Menghafal Surah Al-Mulk';

  @override
  String get challengeTmplJuzAmma => 'Menghafal Juz Amma';

  @override
  String get challengeTmplQuran40 => '40 hari bersama Al-Quran';

  @override
  String get challengeTmplRamadan => 'Puasa Ramadan sebulan penuh';

  @override
  String get challengeTmplShawwal => 'Puasa 6 hari Syawal';

  @override
  String get challengeTmplDhulHijjah => 'Puasa 9 hari awal Dzulhijjah';

  @override
  String get challengeTmplMakeUpFasts => 'Puasa qadha Ramadan';

  @override
  String get challengeTmplLastTenSadaqah => 'Sedekah 10 malam terakhir';

  @override
  String get challengeTmplNawawi => 'Menghafal Hadits Arbain Nawawi';

  @override
  String get challengeTmplNames99 => 'Belajar 99 Asmaul Husna';

  @override
  String get challengeTmplBackbiting => '30 hari tanpa ghibah';

  @override
  String get challengeTmplMuhasaba => '30 malam muhasabah';

  @override
  String get challengeTmplCallParents => 'Menelepon orang tua 30 hari';

  @override
  String get challengeUnitJuz => 'juz';

  @override
  String get challengeUnitSalawat => 'shalawat';

  @override
  String get challengeUnitPages => 'halaman';

  @override
  String get challengeUnitAyat => 'ayat';

  @override
  String get challengeUnitSurahs => 'surah';

  @override
  String get challengeUnitDuas => 'doa';

  @override
  String get challengeUnitHadith => 'hadits';

  @override
  String get challengeUnitNames => 'nama';

  @override
  String get challengeLibraryTitle => 'Pustaka Tantangan';

  @override
  String get challengeLibrarySearchHint => 'Cari tantangan';

  @override
  String challengeLibraryNoMatch(String query) {
    return 'Tidak ada tantangan yang cocok dengan “$query”';
  }

  @override
  String challengeLibraryStarted(String date) {
    return 'Dimulai · berakhir $date';
  }

  @override
  String get challengeLibraryStartedNoDeadline => 'Dimulai · tanpa batas waktu';

  @override
  String get challengeLibraryRunning => 'Sedang berjalan';

  @override
  String challengeLibraryStartTooltip(String title) {
    return 'Mulai $title';
  }

  @override
  String get challengeLibraryPickBanner => 'Pilih dari Pustaka Tantangan';

  @override
  String challengeLibraryPickBannerSubtitle(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText tantangan siap pakai',
    );
    return '$_temp0';
  }

  @override
  String get challengeLibraryFilledIn => 'Diisi dari Pustaka Tantangan';

  @override
  String get challengesEmptyBrowse => 'Jelajahi Pustaka Tantangan';

  @override
  String challengeLibraryDays(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText hari',
    );
    return '$_temp0';
  }

  @override
  String challengeLibraryAmount(String countText, String unit) {
    return '$countText $unit';
  }

  @override
  String challengeLibraryEveryDay(String days) {
    return 'Setiap hari selama $days';
  }

  @override
  String challengeLibraryWithin(String goal, String days) {
    return '$goal dalam $days';
  }

  @override
  String challengeLibraryNoDeadlineGoal(String goal) {
    return '$goal, tanpa batas waktu';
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
  String get tierRafiqMeaning => 'sahabat';

  @override
  String get tierNasirMeaning => 'pendukung';

  @override
  String get tierMuhsinMeaning => 'dermawan';

  @override
  String get tierAnsarMeaning => 'penolong';

  @override
  String get supportCardBody =>
      'Gratis, tanpa iklan dan tanpa akun. Anda bisa mendukung pengembangannya dengan memberi tip — berapa pun, kapan pun Anda mau.';

  @override
  String get supportCta => 'Dukung Muhasabah';

  @override
  String get supportAgain => 'Dukung lagi';

  @override
  String get supporterThanks =>
      'JazakumAllahu khairan — insyaAllah Muhasabah tetap gratis dan bebas iklan.';

  @override
  String supporterSince(String tier, String month) {
    return '$tier sejak $month';
  }

  @override
  String get supportPromptTitle => 'Dukung Muhasabah';

  @override
  String get supportPromptBody =>
      'Muhasabah gratis, tanpa iklan dan tanpa akun. Anda bisa mendukung pengembangannya dengan memberi tip — berapa pun, kapan pun Anda mau. Tidak ada fitur yang dikunci.';

  @override
  String get supportPromptNow => 'Dukung sekarang';

  @override
  String get supportPromptLater => 'Ingatkan nanti';

  @override
  String get supportPromptNever => 'Jangan tanya lagi';

  @override
  String get tipSheetTitle => 'Dukung Muhasabah';

  @override
  String get tipSheetBody =>
      'Pilih salah satu jumlah, sesering yang Anda mau. Tip digunakan untuk pemeliharaan aplikasi — insyaAllah tetap gratis dan bebas iklan. Sebagai ucapan terima kasih, Anda akan ditandai sebagai pendukung di Pengaturan.';

  @override
  String tipSheetSupporterLine(String tier) {
    return '$tier — JazakumAllahu khairan.';
  }

  @override
  String get tipSheetSupporterAgain => 'Dukung lagi kapan pun Anda mau.';

  @override
  String tipSheetStoreNote(String store) {
    return 'Diproses oleh $store — kami tidak pernah melihat detail pembayaran Anda.';
  }

  @override
  String get tipSheetOtherWays =>
      'Ingin memberi tip dengan jumlah lain atau membayar langsung ke kami?';

  @override
  String get tipSheetWriteToUs => 'Kirim email ke kami';

  @override
  String get supportEmailBody =>
      'Assalamu\'alaikum,\n\nSaya ingin mendukung pengembangan Muhasabah secara langsung.\n\nNegara:\nCara pengiriman yang saya inginkan:\nJumlah (opsional):';

  @override
  String tipBusy(String store) {
    return 'Membuka $store…';
  }

  @override
  String get tipThanks =>
      'JazakumAllahu khairan — semoga Allah menerimanya dari Anda.';

  @override
  String get tipDone => 'Selesai';

  @override
  String get tipFailed =>
      'Pembelian tidak berhasil. Tidak ada biaya yang ditagihkan.';

  @override
  String tipPending(String store) {
    return 'Tip Anda masih tertunda di $store — lencana Anda akan ditambahkan begitu dikonfirmasi.';
  }

  @override
  String get tipUnavailable =>
      'Pembelian sedang tidak tersedia di perangkat ini.';

  @override
  String get todaySupportTitle => 'Semua amal hari ini selesai, alhamdulillah';

  @override
  String get todaySupportBody =>
      'Muhasabah gratis dan bebas iklan. Jika bermanfaat bagi Anda, Anda bisa mendukung pengembangannya dengan memberi tip.';

  @override
  String get todaySupportNotNow => 'Nanti saja';

  @override
  String supportTotalAmals(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lebih dari $countText amal tercatat di Muhasabah',
    );
    return '$_temp0';
  }

  @override
  String supportTotalPeople(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Digunakan oleh lebih dari $countText orang',
    );
    return '$_temp0';
  }

  @override
  String get optionSetJamaa => 'Jamaah';

  @override
  String get optionJamaaAlone => 'Sendiri';

  @override
  String get optionJamaaHome => 'Berjamaah di rumah';

  @override
  String get optionJamaaMasjid => 'Berjamaah di masjid';

  @override
  String get optionSetOnTime => 'Ketepatan waktu';

  @override
  String get optionOnTimeOnTime => 'Tepat waktu';

  @override
  String get optionOnTimeLate => 'Terlambat';

  @override
  String get optionOnTimeQada => 'Qadha';

  @override
  String get optionSetQuranSession => 'Sesi Al-Quran';

  @override
  String get optionQuranRecited => 'Dibaca';

  @override
  String get optionQuranMemorised => 'Dihafal';

  @override
  String get optionQuranMeaning => 'Dengan arti';

  @override
  String get optionQuranListened => 'Didengar';

  @override
  String get optionSetSadaqahType => 'Jenis sedekah';

  @override
  String get optionSadaqahMoney => 'Uang';

  @override
  String get optionSadaqahFood => 'Makanan';

  @override
  String get optionSadaqahTime => 'Waktu';

  @override
  String get optionSadaqahOther => 'Lainnya';

  @override
  String get optionSetIntensity => 'Intensitas';

  @override
  String get optionIntensityLight => 'Ringan';

  @override
  String get optionIntensityModerate => 'Sedang';

  @override
  String get optionIntensityIntense => 'Berat';

  @override
  String get optionSetNewTitle => 'Set opsi baru';

  @override
  String get optionSetEditTitle => 'Ubah set opsi';

  @override
  String get optionSetNameLabel => 'Nama set';

  @override
  String get optionSetNameHint => 'cth. Jamaah';

  @override
  String get optionsLabel => 'Opsi';

  @override
  String get optionAdd => 'Tambah opsi';

  @override
  String optionHint(int index) {
    return 'Opsi $index';
  }

  @override
  String optionsMaxReached(int max) {
    return 'Maksimal $max opsi.';
  }

  @override
  String get optionSetPreviewLabel => 'Pratinjau — baris Hari Ini';

  @override
  String optionSetKeptForHistory(String labels) {
    return 'Disimpan untuk riwayat: $labels';
  }

  @override
  String get optionSetDelete => 'Hapus set';

  @override
  String get optionSetDeleteConfirm =>
      'Amal yang menggunakan set ini tidak akan lagi menampilkan opsi. Hari yang sudah Anda catat tetap menyimpan pilihannya.';

  @override
  String get optionSetNameRequired => 'Beri nama set ini';

  @override
  String get optionsMinRequired => 'Tambahkan minimal dua opsi';

  @override
  String get optionSetNameTooLong => 'Nama set terlalu panjang';

  @override
  String optionTooLong(int index) {
    return 'Opsi $index terlalu panjang';
  }

  @override
  String get optionSetNone => 'Tidak ada';

  @override
  String get optionSetNew => 'Set baru';

  @override
  String get requireChoiceLabel => 'Wajib memilih';

  @override
  String get requireChoiceHelp =>
      'Baris tidak akan tercentang sebelum opsi dipilih';

  @override
  String get requireChoicePickSetFirst => 'Pilih set terlebih dahulu';

  @override
  String get requireChoiceCountHelp =>
      'Amal dengan hitungan diselesaikan lewat penghitung';

  @override
  String get optionPreviewCaption =>
      'Setiap hari Anda akan memilih salah satunya di Hari Ini:';

  @override
  String optionsUsedOf(int used, int max) {
    return '$used dari $max opsi digunakan.';
  }

  @override
  String get choiceNeeded => 'Perlu dipilih';

  @override
  String optionSelected(String label) {
    return '$label, dipilih';
  }

  @override
  String optionNotSelected(String label) {
    return '$label, tidak dipilih';
  }

  @override
  String optionBreakdownTitle(String set) {
    return 'Rincian opsi — $set';
  }

  @override
  String optionBreakdownCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kali selesai',
    );
    return 'Persentase dari $_temp0 yang disertai pilihan';
  }

  @override
  String optionNoChoiceRecorded(int none, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total hari selesai',
    );
    return 'Tidak ada pilihan tercatat — $none dari $_temp0';
  }

  @override
  String get optionRemovedSuffix => 'dihapus';

  @override
  String get optionAllAmals => 'Semua';

  @override
  String optionScopedCaption(String amal, int count) {
    return '$amal · $count tercatat';
  }

  @override
  String get optionBreakdownSectionTitle => 'Rincian opsi';

  @override
  String optionBreakdownSwipeHint(int count) {
    return '$count set · geser';
  }

  @override
  String get optionDetailEmpty =>
      'Belum ada pilihan yang tercatat untuk set ini.';

  @override
  String get optionDetailTrendHeading => 'Perkembangan';

  @override
  String optionDetailTrendReadout(String option, String from, String to) {
    return '$option berubah dari $from menjadi $to antara minggu pertama dan minggu terakhir.';
  }

  @override
  String get optionDetailByAmalHeading => 'Per amal';

  @override
  String optionDetailByAmalReadout(
    String best,
    String bestShare,
    String worst,
    String worstShare,
  ) {
    return 'Tertinggi: $best ($bestShare); terendah: $worst ($worstShare).';
  }

  @override
  String get optionDetailRecordsHeading => 'Rekor';

  @override
  String get optionDetailLongestRun => 'Runtunan Terpanjang';

  @override
  String get optionDetailBestWeek => 'Minggu Terbaik';

  @override
  String get optionDetailCurrentRun => 'Runtunan Saat Ini';

  @override
  String get optionDetailRecordsCaption =>
      'Berdasarkan satu tahun terakhir, terlepas dari filter periode di atas.';

  @override
  String get optionDetailRecentDaysHeading => 'Hari-hari terakhir';

  @override
  String optionDetailRecentDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari terakhir',
      one: '1 hari terakhir',
    );
    return '$_temp0';
  }

  @override
  String get amalFivePrayers => 'Shalat Lima Waktu';

  @override
  String get amalJumuah => 'Shalat Jumat';

  @override
  String get amalWitr => 'Shalat Witir';

  @override
  String get amalQada => 'Shalat Qadha';

  @override
  String get amalFajrSunnah => 'Qabliyah Subuh';

  @override
  String get amalDhuhrSunnah => 'Rawatib Zuhur';

  @override
  String get amalAsrSunnah => 'Qabliyah Ashar';

  @override
  String get amalMaghribSunnah => 'Ba\'diyah Maghrib';

  @override
  String get amalIshaSunnah => 'Ba\'diyah Isya';

  @override
  String get amalRawatib => 'Shalat Rawatib';

  @override
  String get amalSiwak => 'Siwak';

  @override
  String get amalWuduSleep => 'Wudhu Sebelum Tidur';

  @override
  String get amalFridayGhusl => 'Mandi Jumat';

  @override
  String get amalIshraq => 'Shalat Isyraq';

  @override
  String get amalWuduPrayer => 'Shalat Sunnah Wudhu';

  @override
  String get amalTahiyyah => 'Tahiyatul Masjid';

  @override
  String get amalEarlyJumuah => 'Bersegera ke Shalat Jumat';

  @override
  String get amalAfterSalah => 'Dzikir Setelah Shalat';

  @override
  String get amalAfterFajr => 'Dzikir Setelah Subuh';

  @override
  String get amalAfterDhuhr => 'Dzikir Setelah Zuhur';

  @override
  String get amalAfterAsr => 'Dzikir Setelah Ashar';

  @override
  String get amalAfterMaghrib => 'Dzikir Setelah Maghrib';

  @override
  String get amalAfterIsha => 'Dzikir Setelah Isya';

  @override
  String get amalAyatKursi => 'Ayat Kursi';

  @override
  String get amalKursiFajr => 'Ayat Kursi Setelah Subuh';

  @override
  String get amalKursiDhuhr => 'Ayat Kursi Setelah Zuhur';

  @override
  String get amalKursiAsr => 'Ayat Kursi Setelah Ashar';

  @override
  String get amalKursiMaghrib => 'Ayat Kursi Setelah Maghrib';

  @override
  String get amalKursiIsha => 'Ayat Kursi Setelah Isya';

  @override
  String get amalSayyidIstighfar => 'Sayyidul Istighfar';

  @override
  String get amalSalawat => 'Shalawat';

  @override
  String get amalSubhanallah => 'Subhanallahi wa Bihamdihi';

  @override
  String get amalTahlil => 'La Ilaha Illallah';

  @override
  String get amalBedtimeAdhkar => 'Dzikir Sebelum Tidur';

  @override
  String get amalFridaySalawat => 'Shalawat Hari Jumat';

  @override
  String get amalHawqala => 'La Haula wa La Quwwata';

  @override
  String get amalTasbihFatimah => 'Tasbih Fatimah';

  @override
  String get amalWakingAdhkar => 'Dzikir Bangun Tidur';

  @override
  String get amalDuaAdhan => 'Doa Setelah Azan';

  @override
  String get amalDuaIqamah => 'Doa antara Azan dan Iqamah';

  @override
  String get amalDuaSujood => 'Doa dalam Sujud';

  @override
  String get amalDuaParents => 'Doa untuk Orang Tua';

  @override
  String get amalDuaOthers => 'Doa untuk Sesama';

  @override
  String get amalFridayHour => 'Doa di Akhir Waktu Jumat';

  @override
  String get amalLastThird => 'Doa di Sepertiga Malam Terakhir';

  @override
  String get amalMulk => 'Surah Al-Mulk';

  @override
  String get amalBaqarahEnd => 'Dua Ayat Terakhir Al-Baqarah';

  @override
  String get amalSajdah => 'Surah As-Sajdah';

  @override
  String get amalQuls => 'Al-Ikhlas, Al-Falaq, An-Nas';

  @override
  String get amalYasin => 'Surah Yasin';

  @override
  String get amalWaqiah => 'Surah Al-Waqi\'ah';

  @override
  String get amalHifz => 'Hafalan Al-Quran';

  @override
  String get amalMurajaah => 'Murajaah Hafalan';

  @override
  String get amalTafsir => 'Tafsir';

  @override
  String get amalListenQuran => 'Mendengarkan Al-Quran';

  @override
  String get amalTeachQuran => 'Mengajarkan Al-Quran';

  @override
  String get amalMonThu => 'Puasa Senin Kamis';

  @override
  String get amalThreeDays => 'Puasa Tiga Hari Setiap Bulan';

  @override
  String get amalDailySadaqah => 'Sedekah Harian';

  @override
  String get amalFeed => 'Memberi Makan Orang';

  @override
  String get amalHelpNeed => 'Membantu yang Membutuhkan';

  @override
  String get amalOrphan => 'Menyantuni Anak Yatim';

  @override
  String get amalGiveWater => 'Memberi Minum';

  @override
  String get amalLearnHadith => 'Belajar Satu Hadits';

  @override
  String get amalReadBook => 'Membaca Buku Islami';

  @override
  String get amalSeerah => 'Mempelajari Sirah';

  @override
  String get amalClass => 'Menghadiri Kajian';

  @override
  String get amalArabic => 'Belajar Bahasa Arab';

  @override
  String get amalLearnDua => 'Belajar Doa Baru';

  @override
  String get amalShare => 'Membagikan Ilmu';

  @override
  String get amalFiqh => 'Belajar Fikih';

  @override
  String get amalMuhasaba => 'Muhasabah Malam';

  @override
  String get amalSpeakGood => 'Berkata Baik atau Diam';

  @override
  String get amalNoBackbiting => 'Menjauhi Ghibah';

  @override
  String get amalAnger => 'Menahan Amarah';

  @override
  String get amalGaze => 'Menundukkan Pandangan';

  @override
  String get amalTruthful => 'Berkata Jujur';

  @override
  String get amalSmile => 'Tersenyum';

  @override
  String get amalSalam => 'Menebar Salam';

  @override
  String get amalForgive => 'Memaafkan Orang Lain';

  @override
  String get amalGratitude => 'Bersyukur';

  @override
  String get amalVisitSick => 'Menjenguk Orang Sakit';

  @override
  String get amalNeighbours => 'Berbuat Baik kepada Tetangga';

  @override
  String get amalRemoveHarm => 'Menyingkirkan Gangguan dari Jalan';

  @override
  String get amalParents => 'Berbakti kepada Orang Tua';

  @override
  String get amalFamilyTies => 'Silaturahmi';

  @override
  String get amalHelpHome => 'Membantu Pekerjaan Rumah';

  @override
  String get amalTeachChildren => 'Mengajarkan Agama kepada Anak';

  @override
  String get amalSpouse => 'Berbuat Baik kepada Pasangan';

  @override
  String get categoryDua => 'Doa';

  @override
  String get categoryFasting => 'Puasa';

  @override
  String get categoryKnowledge => 'Ilmu';

  @override
  String get categoryCharacter => 'Akhlak';

  @override
  String get categoryFamily => 'Keluarga';

  @override
  String get libraryTitle => 'Pustaka Amal';

  @override
  String get librarySearchHint => 'Cari amal';

  @override
  String get libraryAll => 'Semua';

  @override
  String get libraryAdded => 'Ditambahkan ke Hari Ini';

  @override
  String libraryAddedShowsOn(String days) {
    return 'Ditambahkan · tampil pada hari $days';
  }

  @override
  String libraryNoMatch(String query) {
    return 'Tidak ada amal yang cocok dengan “$query”';
  }

  @override
  String libraryCreateNamed(String query) {
    return 'Buat “$query”';
  }

  @override
  String get libraryPickBanner => 'Pilih dari Pustaka Amal';

  @override
  String libraryPickBannerSubtitle(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText amal siap pakai',
    );
    return '$_temp0';
  }

  @override
  String get libraryFilledIn => 'Diisi dari Pustaka Amal';

  @override
  String get libraryChange => 'Ganti';

  @override
  String get libraryEditAction => 'Ubah';

  @override
  String libraryWeeklyAny(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText hari seminggu',
      one: 'Sekali seminggu',
    );
    return '$_temp0';
  }

  @override
  String libraryMonthlyAny(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText hari sebulan',
      one: 'Sekali sebulan',
    );
    return '$_temp0';
  }

  @override
  String libraryTimes(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${countText}x',
    );
    return '$_temp0';
  }

  @override
  String get libraryAnyAmount => 'Berapa pun';

  @override
  String libraryAddTooltip(String title) {
    return 'Tambah $title';
  }

  @override
  String get libraryOnList => 'Sudah ada di daftar Anda';

  @override
  String get todayEmptyBrowse => 'Jelajahi Pustaka Amal';

  @override
  String get settingsBackup => 'Cadangan';

  @override
  String get backupExport => 'Buat cadangan';

  @override
  String get backupExportSubtitle => 'Simpan salinan semua data Anda';

  @override
  String get backupRestore => 'Pulihkan dari cadangan';

  @override
  String get backupRestoreSubtitle =>
      'Ganti data di perangkat ini dengan cadangan';

  @override
  String get backupRestoreConfirmTitle => 'Pulihkan cadangan ini?';

  @override
  String get backupRestoreConfirmBody =>
      'Semua data Muhasabah di perangkat ini akan diganti dengan isi cadangan. Tindakan ini tidak dapat dibatalkan.';

  @override
  String get backupRestoreConfirmAction => 'Pulihkan';

  @override
  String get backupRestored => 'Cadangan berhasil dipulihkan';

  @override
  String get backupNotABackup => 'File ini bukan cadangan Muhasabah.';

  @override
  String get backupNewerVersion =>
      'Cadangan ini dibuat dengan versi Muhasabah yang lebih baru. Perbarui aplikasi, lalu coba lagi.';

  @override
  String get backupRestoreFailed =>
      'Cadangan tidak dapat dipulihkan. Data Anda tidak berubah.';

  @override
  String get challengeOutOfDays => 'Sisa hari tidak cukup';

  @override
  String get excusedDays => 'Hari berhalangan';

  @override
  String get excusedReasonPeriod => 'Haid';

  @override
  String get excusedReasonPostpartum => 'Nifas';

  @override
  String get excusedReasonIllness => 'Sakit';

  @override
  String get excusedReasonTravel => 'Perjalanan';

  @override
  String get excusedReasonPregnancy => 'Hamil & menyusui';

  @override
  String get excusedMenuStart => 'Mulai hari berhalangan';

  @override
  String get excusedMenuEnd => 'Akhiri hari berhalangan';

  @override
  String get excusedMenuSettings => 'Pengaturan hari berhalangan';

  @override
  String excusedBannerTitle(String day) {
    return 'Berhalangan · hari ke-$day';
  }

  @override
  String excusedBannerSince(String date) {
    return 'Sejak $date';
  }

  @override
  String get excusedBannerSinceToday => 'Sejak hari ini';

  @override
  String excusedPausedToday(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText dijeda hari ini',
    );
    return '$_temp0';
  }

  @override
  String get excusedPrayersStayOn => 'shalat tetap aktif';

  @override
  String get excusedEnd => 'Akhiri';

  @override
  String get excusedPausedGroup => 'Dijeda';

  @override
  String excusedCounted(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText dihitung',
    );
    return '$_temp0';
  }

  @override
  String get excusedShowLess => 'Ciutkan';

  @override
  String get excusedRowHint =>
      'Dijeda selama Anda berhalangan. Ketuk “Sudah” jika Anda mengerjakannya.';

  @override
  String get excusedRowHintPartial =>
      'Dijeda selama Anda berhalangan. Ketuk “+” jika Anda mengerjakan lebih banyak.';

  @override
  String get excusedDidIt => 'Sudah';

  @override
  String get excusedCountItToday => 'Hitung untuk hari ini?';

  @override
  String get excusedCountItDay => 'Hitung untuk hari itu?';

  @override
  String get excusedCountItBody =>
      'Ini menambah runtunan Anda, sama seperti hari biasa.';

  @override
  String get excusedCountIt => 'Hitung';

  @override
  String get excusedNoLongerExcused => 'Sudah tidak berhalangan?';

  @override
  String excusedCountedSnack(String amal) {
    return '$amal dihitung untuk hari ini.';
  }

  @override
  String get excusedCountedTag => 'Dihitung';

  @override
  String get excusedUndo => 'Urungkan';

  @override
  String get excusedTodayOnly =>
      'Berhalangan hari ini saja. Besok kembali seperti biasa.';

  @override
  String get excusedDayLine => 'Hari berhalangan';

  @override
  String get excusedStartTitle => 'Mulai hari berhalangan';

  @override
  String get excusedHowItWorks => 'Cara kerjanya';

  @override
  String get excusedReason => 'Alasan';

  @override
  String get excusedNewReason => 'Alasan baru';

  @override
  String get excusedFirstDay => 'Hari pertama berhalangan';

  @override
  String get excusedToday => 'Hari ini';

  @override
  String get excusedYesterday => 'Kemarin';

  @override
  String get excusedPickDate => 'Pilih tanggal';

  @override
  String get excusedSuggestedSetup => 'Setelan yang disarankan';

  @override
  String get excusedSetupLastTime => 'Setelan Anda sebelumnya';

  @override
  String get excusedYourSetup => 'Setelan Anda';

  @override
  String excusedAmalsPause(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText amal dijeda',
    );
    return '$_temp0';
  }

  @override
  String get excusedChange => 'Ubah';

  @override
  String get excusedChoose => 'Pilih';

  @override
  String get excusedNothingPausesYet => 'Belum ada yang dijeda';

  @override
  String get excusedChooseFirst =>
      'Pilih dulu apa yang dijeda untuk alasan ini.';

  @override
  String get excusedSavedForNextTime => 'Disimpan untuk lain kali.';

  @override
  String get excusedStart => 'Mulai';

  @override
  String excusedOverlaps(String range) {
    return 'Bertumpang tindih dengan hari berhalangan $range.';
  }

  @override
  String excusedStartedSnack(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText amal dijeda. Runtunan Anda akan menunggu.',
    );
    return '$_temp0';
  }

  @override
  String get excusedWhatPauses => 'Yang dijeda';

  @override
  String get excusedDone => 'Selesai';

  @override
  String get excusedCategoryHeader => 'Kategori';

  @override
  String get excusedPauseHeader => 'Jeda';

  @override
  String excusedStateAll(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText dijeda',
    );
    return 'Semua $_temp0';
  }

  @override
  String excusedStateSome(num count, String countText, String totalText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText dari $totalText dijeda',
    );
    return '$_temp0';
  }

  @override
  String get excusedStateNone => 'Tidak ada yang dijeda';

  @override
  String excusedStateOne(String amal) {
    return '$amal dijeda';
  }

  @override
  String excusedAlwaysOn(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText selalu aktif',
    );
    return '$_temp0';
  }

  @override
  String get excusedChallenges => 'Tantangan';

  @override
  String get excusedLockedSnack =>
      'Shalat lima waktu hanya dijeda saat Haid dan Nifas.';

  @override
  String get excusedNoteQuranPeriod =>
      'Ulama berbeda pendapat tentang membaca Al-Quran saat haid. Ikuti mazhab Anda.';

  @override
  String get excusedNoteQuranPostpartum =>
      'Ulama berbeda pendapat tentang membaca Al-Quran saat nifas. Ikuti mazhab Anda.';

  @override
  String get excusedNoteSalahIllness =>
      'Shalat lima waktu tetap aktif. Shalat sambil duduk atau berbaring juga dihitung.';

  @override
  String get excusedNoteSalahTravel =>
      'Shalat lima waktu tetap aktif. Shalat yang diqashar juga dihitung.';

  @override
  String get excusedNoteSunnahTravel =>
      'Banyak orang meninggalkan shalat sunnah dalam perjalanan, kecuali Qabliyah Subuh dan Witir.';

  @override
  String get excusedNoteSalahPregnancy =>
      'Hamil dan menyusui menjadi halangan untuk berpuasa, bukan untuk shalat.';

  @override
  String get excusedNoteSalahCustom =>
      'Hanya Haid dan Nifas yang menjeda shalat lima waktu.';

  @override
  String get excusedNew => 'BARU';

  @override
  String excusedNowDay(String day) {
    return 'Sedang berhalangan · hari ke-$day';
  }

  @override
  String get excusedNotNow => 'Sedang tidak berhalangan';

  @override
  String get excusedNotNowBody =>
      'Saat Anda mulai berhalangan, mulai dari sini atau dari menu di Hari Ini. Amal di bawah akan dijeda, dan tidak ada yang dihitung terlewat.';

  @override
  String excusedSince(String date) {
    return 'sejak $date';
  }

  @override
  String excusedStartsOn(String date) {
    return 'Mulai $date';
  }

  @override
  String excusedPlannedSnack(String date) {
    return 'Hari berhalangan mulai $date.';
  }

  @override
  String get excusedResetToSuggested => 'Kembalikan ke saran';

  @override
  String get excusedHide => 'Sembunyikan saat memulai';

  @override
  String get excusedShow => 'Tampilkan saat memulai';

  @override
  String get excusedRename => 'Ganti nama';

  @override
  String get excusedDeleteReason => 'Hapus alasan';

  @override
  String get excusedEndFirst => 'Akhiri hari berhalangan dulu.';

  @override
  String get excusedHidden => 'Tersembunyi';

  @override
  String get excusedHiddenLine =>
      'Disembunyikan saat memulai. Gunakan menu untuk menampilkannya lagi.';

  @override
  String excusedPauseForReason(num count, String countText, String reason) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText amal dijeda untuk $reason',
    );
    return '$_temp0';
  }

  @override
  String excusedNothingForReason(String reason) {
    return 'Belum ada yang dijeda untuk $reason';
  }

  @override
  String get excusedSuggested => 'Disarankan';

  @override
  String get excusedResetSnack => 'Kembali ke setelan yang disarankan.';

  @override
  String get excusedSavedAsYouGo =>
      'Tersimpan otomatis dan dipakai lagi lain kali.';

  @override
  String get excusedChoicesReplace => 'Pilihan Anda menggantikan saran kami.';

  @override
  String get excusedPast => 'Hari berhalangan sebelumnya';

  @override
  String excusedPastSummary(num count, String countText, String range) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText tercatat · terakhir $range',
    );
    return '$_temp0';
  }

  @override
  String get excusedNoneYet => 'Belum ada';

  @override
  String get excusedFooter =>
      'Notifikasi tidak pernah menyebut hari berhalangan.';

  @override
  String excusedAddedSnack(String name) {
    return '“$name” ditambahkan. Pilih apa yang dijeda untuknya.';
  }

  @override
  String excusedDeletedReasonSnack(String name) {
    return '“$name” dihapus.';
  }

  @override
  String get excusedRenameReason => 'Ganti nama alasan';

  @override
  String get excusedName => 'Nama';

  @override
  String get excusedIcon => 'Ikon';

  @override
  String get excusedMore => 'Lainnya';

  @override
  String get excusedCreate => 'Buat';

  @override
  String get excusedNameTaken => 'Anda sudah punya alasan dengan nama ini.';

  @override
  String get excusedChooseIcon => 'Pilih ikon';

  @override
  String get excusedIconsHealth => 'Kesehatan';

  @override
  String get excusedIconsTravel => 'Perjalanan';

  @override
  String get excusedIconsFamily => 'Keluarga & rumah';

  @override
  String get excusedIconsStudy => 'Belajar & kerja';

  @override
  String get excusedIconsRest => 'Istirahat & perasaan';

  @override
  String get excusedIconsWorship => 'Ibadah';

  @override
  String get excusedIconsNature => 'Alam';

  @override
  String get excusedEndTitle => 'Akhiri hari berhalangan';

  @override
  String excusedEndSubtitle(String reason, String day, String date) {
    return '$reason · hari ke-$day · sejak $date';
  }

  @override
  String get excusedWhenEnded => 'Kapan berakhirnya?';

  @override
  String get excusedWhichToday =>
      'Hari ini, amal mana saja yang masih terhalang?';

  @override
  String get excusedWhichYesterday =>
      'Kemarin, amal mana saja yang masih terhalang?';

  @override
  String excusedWhichOn(String date) {
    return 'Pada $date, amal mana saja yang masih terhalang?';
  }

  @override
  String get excusedEndNote =>
      'Mazhab berbeda pendapat tentang shalat mana yang wajib dikerjakan jika berakhir sebelum hari usai. Ikuti mazhab Anda.';

  @override
  String get excusedAllCountToday =>
      'Semua amal hari ini dihitung seperti biasa.';

  @override
  String get excusedAllCountYesterday =>
      'Semua amal kemarin dihitung seperti biasa.';

  @override
  String excusedAllCountOn(String date) {
    return 'Semua amal pada $date dihitung seperti biasa.';
  }

  @override
  String get excusedWontCount => 'Tidak dihitung terlewat:';

  @override
  String get excusedCountToday => 'Dihitung seperti biasa hari ini:';

  @override
  String get excusedCountYesterday => 'Dihitung seperti biasa kemarin:';

  @override
  String excusedCountOn(String date) {
    return 'Dihitung seperti biasa pada $date:';
  }

  @override
  String get excusedNothingMissedToday =>
      'Tidak ada amal hari ini yang dihitung terlewat.';

  @override
  String get excusedNothingMissedYesterday =>
      'Tidak ada amal kemarin yang dihitung terlewat.';

  @override
  String excusedNothingMissedOn(String date) {
    return 'Tidak ada amal pada $date yang dihitung terlewat.';
  }

  @override
  String get excusedTodayNormal => 'Hari ini dihitung sebagai hari biasa.';

  @override
  String get excusedDaysAfterNormal =>
      'Hari-hari setelahnya dihitung seperti biasa.';

  @override
  String get excusedListSeparator => ', ';

  @override
  String excusedListAnd(String items, String last) {
    return '$items dan $last';
  }

  @override
  String excusedRamadanOffer(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countText hari berhalangan dikurangkan dari targetnya. Anda bisa menambahkannya ke puasa qadha Anda.',
    );
    return '$_temp0';
  }

  @override
  String excusedRamadanAdd(String countText, String title) {
    return 'Tambahkan $countText ke “$title”';
  }

  @override
  String excusedRamadanAdded(String title) {
    return 'Ditambahkan ke “$title”';
  }

  @override
  String get excusedEndedSnack =>
      'Hari berhalangan berakhir. Semua amal hari ini dihitung seperti biasa.';

  @override
  String excusedEndedOneSnack(String amal) {
    return 'Hari berhalangan berakhir. $amal tetap dijeda untuk hari ini.';
  }

  @override
  String excusedEndedManySnack(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText amal tetap dijeda untuk hari ini.',
    );
    return 'Hari berhalangan berakhir. $_temp0';
  }

  @override
  String get excusedEndedEarlierSnack =>
      'Hari berhalangan berakhir. Hari ini dihitung seperti biasa.';

  @override
  String get excusedPastEmpty => 'Belum ada hari berhalangan.';

  @override
  String excusedRangeNow(String start) {
    return '$start – sekarang';
  }

  @override
  String excusedDayCount(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText hari',
    );
    return '$_temp0';
  }

  @override
  String excusedDaysSoFar(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText hari sejauh ini',
    );
    return '$_temp0';
  }

  @override
  String get excusedAddDays => 'Tambah hari';

  @override
  String get excusedEditTitle => 'Ubah hari berhalangan';

  @override
  String get excusedAddTitle => 'Tambah hari berhalangan';

  @override
  String get excusedFirstDayLabel => 'Hari pertama';

  @override
  String get excusedLastDayLabel => 'Hari terakhir';

  @override
  String get excusedStillGoing => 'Masih berlangsung';

  @override
  String get excusedEndNow => 'Akhiri sekarang';

  @override
  String get excusedDelete => 'Hapus';

  @override
  String get excusedDeletedSnack => 'Dihapus.';

  @override
  String get excusedSavedSnack => 'Disimpan.';

  @override
  String get excusedPreviousDay => 'Hari sebelumnya';

  @override
  String get excusedNextDay => 'Hari berikutnya';

  @override
  String get excusedInfoTitle => 'Cara kerja hari berhalangan';

  @override
  String get excusedInfoIntro =>
      'Saat Anda berhalangan untuk sebagian ibadah, amal Anda bisa dijeda. Hari yang dijeda tidak dihitung selesai maupun terlewat, jadi runtunan Anda menunggu Anda.';

  @override
  String get excusedInfo1Title => 'Kapan menggunakannya';

  @override
  String get excusedInfo1Body =>
      'Saat Anda berhalangan untuk sebagian ibadah: ketika haid, setelah melahirkan, saat sakit atau dalam perjalanan, atau saat hamil atau menyusui.';

  @override
  String get excusedInfo2Title => 'Memulai';

  @override
  String get excusedInfo2Body =>
      'Di Hari Ini, ketuk ⋮ lalu “Mulai hari berhalangan”, atau mulai dari Pengaturan › Hari berhalangan. Pilih alasan dan hari pertama: hari ini, kemarin, atau tanggal sebelumnya. Hanya satu alasan yang berjalan dalam satu waktu. Jika ada dua, pilih yang menjeda lebih banyak.';

  @override
  String get excusedInfo3Title => 'Selama berhalangan';

  @override
  String get excusedInfo3Body =>
      'Amal yang dijeda berkumpul dalam satu kelompok “Dijeda” di bagian bawah Hari Ini, dan pengingatnya berhenti. Selebihnya berjalan seperti biasa.';

  @override
  String get excusedInfo4Title => 'Jika Anda mengerjakan amal yang dijeda';

  @override
  String get excusedInfo4Body =>
      'Ketuk “Sudah”, lalu “Hitung”. Amal itu dihitung seperti hari biasa, dan runtunan Anda bertambah.';

  @override
  String get excusedInfo5Title => 'Mengakhiri';

  @override
  String get excusedInfo5Body =>
      'Ketuk “Akhiri” pada banner di Hari Ini dan pilih kapan berakhirnya. Jika berakhir sebelum hari usai, centang amal yang masih terhalang pada hari itu. Sisanya dihitung seperti biasa.';

  @override
  String get excusedInfo6Title => 'Yang dijeda';

  @override
  String get excusedInfo6Body =>
      'Setiap alasan punya daftarnya sendiri, yang disimpan untuk lain kali. Kami menyarankan shalat dan puasa untuk Haid dan Nifas, puasa dan shalat Jumat untuk Sakit dan Perjalanan, serta puasa untuk Hamil & menyusui. Ubah daftar mana pun di Pengaturan › Hari berhalangan. Shalat lima waktu hanya dijeda untuk Haid dan Nifas. Perubahan juga berlaku untuk hari berhalangan Anda sebelumnya.';

  @override
  String get excusedInfo7Title => 'Alasan Anda sendiri';

  @override
  String get excusedInfo7Body =>
      'Tambahkan alasan dengan nama dan ikon Anda sendiri dari bagian bawah daftar alasan. Tidak ada yang dijeda untuknya sampai Anda memilih. Sembunyikan alasan yang tidak Anda perlukan lewat ⋮ di samping alasan tersebut.';

  @override
  String get excusedInfo8Title => 'Tantangan';

  @override
  String get excusedInfo8Body =>
      'Tantangan yang dijeda juga menunggu: batas waktunya diundur satu hari untuk setiap hari berhalangan. Tantangan yang terikat tanggal, seperti Ramadan, tidak bisa diundur, jadi targetnya yang dikurangi. Anda bisa menambahkan puasa Ramadan yang terlewat ke “Puasa qadha Ramadan”.';

  @override
  String get excusedInfo9Title => 'Hari berhalangan sebelumnya';

  @override
  String get excusedInfo9Body =>
      'Lihat, perbaiki, atau tambahkan di Pengaturan › Hari berhalangan › Hari berhalangan sebelumnya.';

  @override
  String get excusedInfo10Title => 'Privasi';

  @override
  String get excusedInfo10Body =>
      'Muhasabah tidak pernah mengirim data hari berhalangan Anda ke mana pun. Notifikasi tidak pernah menyebutnya, dan banner di Hari Ini tidak pernah menyebut alasannya. Seperti data Muhasabah lainnya, data ini ikut tersimpan dalam cadangan yang Anda buat dan dalam cadangan ponsel Anda sendiri.';

  @override
  String get excusedInfo11Title => 'Tentang hukum fikih';

  @override
  String get excusedInfo11Body =>
      'Muhasabah tidak menetapkan hukum. Ulama berbeda pendapat dalam beberapa masalah, seperti membaca Al-Quran saat haid, atau shalat mana yang wajib jika berakhir sebelum hari usai. Ikuti mazhab Anda, dan tanyakan kepada ulama yang Anda percayai.';

  @override
  String excusedNotCounted(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText hari berhalangan tidak dihitung',
    );
    return '$_temp0';
  }

  @override
  String excusedWaited(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText hari',
    );
    return 'menunggu $_temp0';
  }

  @override
  String get excusedLegend => 'Berhalangan';

  @override
  String get excusedChallengePill => 'Dijeda · berhalangan';

  @override
  String excusedDaysAdded(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$countText hari karena berhalangan',
    );
    return '$_temp0';
  }

  @override
  String excusedCameOff(num count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText hari berhalangan dikurangkan dari target',
    );
    return '$_temp0';
  }

  @override
  String get excusedTodayCounted => 'hari ini dihitung';

  @override
  String get excusedPausesWhen => 'Dijeda saat berhalangan';

  @override
  String get excusedNever => 'Tidak pernah';
}
