import 'dart:async';
import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../domain/models/app_settings.dart';
import '../../domain/services/challenge_nudge.dart';
import '../../domain/services/reminder_sync.dart';
import '../../domain/utils/app_locale.dart';
import '../../domain/utils/localized_challenge_title.dart';
import '../../l10n/app_localizations.dart';

Future<void>? _running;
var _again = false;

/// Brings reminders, nudges and challenge statuses in line with excused days
/// after any change to them. Runs one at a time; a burst of changes (ticking
/// down a list) coalesces into one more run.
void syncAfterExcuseChange(ProviderContainer container) {
  if (_running != null) {
    _again = true;
    return;
  }
  _running = () async {
    try {
      do {
        _again = false;
        await _sync(container);
      } while (_again);
    } finally {
      _running = null;
    }
  }();
}

Future<void> _sync(ProviderContainer container) async {
  final db = container.read(appDatabaseProvider);
  final scheduler = container.read(reminderSchedulerProvider);
  final settings =
      container.read(settingsProvider).value ?? AppSettings.defaults;
  final l = await AppLocalizations.delegate.load(
    resolveAppLocale(settings.locale, PlatformDispatcher.instance.locales),
  );
  await syncReminders(db, scheduler, l);
  await container
      .read(challengeRepositoryProvider)
      .reconcileAll((c) => localizedChallengeTitle(c.title, l));
  await syncChallengeNudgesFor(
    db: db,
    scheduler: scheduler,
    settings: settings,
    today: container.read(currentMuhasabaDateProvider),
  );
}
