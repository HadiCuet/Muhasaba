import 'dart:math' as math;

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../domain/models/challenge.dart';
import '../../../domain/utils/localized_challenge_title.dart';
import '../../../domain/utils/localized_number.dart';
import '../../../l10n/app_localizations.dart';
import '../challenge_providers.dart';

/// Asks what to do about a challenge whose window closed unmet. Neutral
/// wording by design — a missed goal is not a defeat.
Future<void> showExpiryPrompt(
  BuildContext context,
  WidgetRef ref,
  ChallengeView view,
) async {
  final row = view.row;
  final progress = view.progress;
  final target = view.target;
  final pauseReasonIds = {
    for (final e
        in (ref.read(excuseDataProvider).value?.challengePauses ??
                const <int, Set<int>>{})
            .entries)
      if (e.value.contains(row.id)) e.key,
  };
  final l = AppLocalizations.of(context);
  final repo = ref.read(challengeRepositoryProvider);
  final today = ref.read(currentMuhasabaDateProvider);

  final action = await showDialog<String>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(l.challengeExpiredTitle),
      content: Text(
        l.challengeExpiredBody(
          localizedChallengeTitle(row.title, l),
          lnum(ctx, progress),
          lnum(ctx, target),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, 'archive'),
          child: Text(l.challengeArchive),
        ),
        TextButton(
          onPressed: () => Navigator.pop(ctx, 'restart'),
          child: Text(l.challengeRestart),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(ctx, 'extend'),
          child: Text(l.challengeExtend),
        ),
      ],
    ),
  );
  if (action == null) return;

  switch (action) {
    case 'extend':
      // A days challenge takes one tick a day, so it needs a day per tick left.
      final days = row.mode == ChallengeMode.days
          ? math.max(7, target - progress)
          : 7;
      // The stored deadline is moved back again by the excused days already
      // in the window, so leave them out here.
      await repo.extend(
        row,
        today.add(Duration(days: days - (view.excuse?.addedDays ?? 0))),
      );
    case 'restart':
      await repo.markEnded(row.id);
      await repo.create(
        title: row.title,
        notificationTitle: localizedChallengeTitle(row.title, l),
        icon: row.icon,
        mode: row.mode,
        target: row.target,
        stepSize: row.stepSize,
        unit: row.unit,
        category: row.category,
        reminderTime: row.reminderTime,
        startDate: today,
        pauseReasonIds: pauseReasonIds,
        endExclusive: row.endExclusive == null
            ? null
            : today.add(
                Duration(
                  days: row.endExclusive!.difference(row.startDate).inDays,
                ),
              ),
      );
    case 'archive':
      await repo.markEnded(row.id);
  }

  await refreshChallengeNudges(ref);

  FirebaseAnalytics.instance.logEvent(
    name: 'challenge_expiry_action',
    parameters: {'action': action},
  );
}
