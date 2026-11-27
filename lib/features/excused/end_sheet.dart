import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../data/db/database.dart';
import '../../domain/models/app_settings.dart';
import '../../domain/models/challenge.dart';
import '../../domain/models/excuse.dart';
import '../../domain/services/excuse_rules.dart';
import '../../domain/services/excused_days.dart';
import '../../domain/services/today_builder.dart';
import '../../domain/utils/localized_amal_title.dart';
import '../../domain/utils/localized_challenge_title.dart';
import '../../domain/utils/localized_number.dart';
import '../../l10n/app_localizations.dart';
import '../challenge/challenge_library.dart';
import '../challenge/challenge_providers.dart';
import '../today/completion_actions.dart';
import 'excused_format.dart';
import 'excused_providers.dart';
import 'excused_sheet.dart';
import 'excused_sync.dart';
import 'last_day_choices.dart';

/// Ends the ongoing stretch. With [countingAmal] (opened from a row's "Count
/// it" panel), that amal is left out of the question and counted when the
/// stretch ends.
Future<void> showEndSheet(BuildContext context, {AmalRow? countingAmal}) async {
  final messenger = ScaffoldMessenger.of(context);
  final message = await showExcusedSheet<String>(
    context,
    builder: (_) => _EndSheet(countingAmal: countingAmal),
  );
  if (message == null) return;
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

enum _EndDay { today, yesterday, picked }

class _EndSheet extends ConsumerStatefulWidget {
  const _EndSheet({this.countingAmal});

  final AmalRow? countingAmal;

  @override
  ConsumerState<_EndSheet> createState() => _EndSheetState();
}

class _EndSheetState extends ConsumerState<_EndSheet> {
  var _endDay = _EndDay.today;
  DateTime? _picked;
  var _ticked = <int>{};
  var _busy = false;

  /// Add the Ramadan offer's days to "Make up missed fasts" when the stretch
  /// ends, counted for the end day chosen by then.
  var _addMakeUp = false;

  DateTime _day(DateTime today) => switch (_endDay) {
    _EndDay.today => today,
    _EndDay.yesterday => today.subtract(const Duration(days: 1)),
    _EndDay.picked => _picked ?? today,
  };

  void _setEndDay(_EndDay day, {DateTime? picked}) {
    setState(() {
      _endDay = day;
      _picked = picked ?? _picked;
      _ticked = {};
    });
  }

  Future<void> _pickDate(ExcusedSpanRow span, DateTime today) async {
    final initial = _picked ?? today.subtract(const Duration(days: 2));
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(initial.year, initial.month, initial.day),
      firstDate: DateTime(
        span.firstDay.year,
        span.firstDay.month,
        span.firstDay.day,
      ),
      lastDate: DateTime(today.year, today.month, today.day),
    );
    if (picked == null || !mounted) return;
    _setEndDay(
      _EndDay.picked,
      picked: DateTime.utc(picked.year, picked.month, picked.day),
    );
  }

  static Future<void> _addToMakeUp(
    ProviderContainer container,
    int n,
    AppLocalizations l,
    DateTime today,
  ) async {
    final repo = container.read(challengeRepositoryProvider);
    final rows = await container
        .read(appDatabaseProvider)
        .challengeDao
        .getAll();
    final existing = rows
        .where(
          (c) =>
              c.title == kMakeUpFastsTitle &&
              c.status == ChallengeStatus.active,
        )
        .firstOrNull;
    final title = localizedChallengeTitle(kMakeUpFastsTitle, l);
    if (existing != null) {
      await repo.update(
        existing.copyWith(target: existing.target + n),
        notificationTitle: title,
      );
      return;
    }
    final template = kChallengeLibrary.firstWhere(
      (c) => c.title == kMakeUpFastsTitle,
    );
    await repo.create(
      title: kMakeUpFastsTitle,
      notificationTitle: title,
      icon: template.icon,
      mode: template.mode,
      target: n,
      stepSize: template.stepSize,
      category: template.category,
      startDate: today,
    );
  }

  Future<void> _end({
    required ExcusedSpanRow span,
    required DateTime day,
    required DateTime today,
    required List<AmalRow> candidates,
    required int? makeUp,
  }) async {
    if (_busy) return;
    setState(() => _busy = true);
    final l = AppLocalizations.of(context);
    final container = ProviderScope.containerOf(context, listen: false);
    final ticked = [
      for (final a in candidates)
        if (_ticked.contains(a.id)) a,
    ];
    final String message;
    if (day != today) {
      message = l.excusedEndedEarlierSnack;
    } else if (ticked.isEmpty) {
      message = l.excusedEndedSnack;
    } else if (ticked.length == 1) {
      message = l.excusedEndedOneSnack(
        localizedAmalTitle(ticked.single.title, l),
      );
    } else {
      message = l.excusedEndedManySnack(
        ticked.length,
        lnum(context, ticked.length),
      );
    }

    await container
        .read(excuseRepositoryProvider)
        .end(
          spanId: span.id,
          lastDay: day,
          excusedOnLastDay: {for (final a in ticked) a.id},
        );
    if (_addMakeUp && makeUp != null) {
      await _addToMakeUp(container, makeUp, l, today);
    }
    final counting = widget.countingAmal;
    // One that needs an option picked is left for its row, where the options
    // show again once the stretch has ended.
    if (counting != null &&
        !(counting.optionSetId != null && counting.requireChoice)) {
      await countPausedAmal(
        container,
        TodayRow(amal: counting, progress: 0, note: null, paused: true),
        today,
      );
    }
    syncAfterExcuseChange(container);
    if (mounted) Navigator.of(context).pop(message);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final today = ref.watch(currentMuhasabaDateProvider);
    final data = ref.watch(excuseDataProvider).value;
    final amals = ref.watch(excusedAmalsProvider).value;
    final settings = ref.watch(settingsProvider).value ?? AppSettings.defaults;
    final day = _day(today);
    final completions = ref.watch(excusedDayCompletionsProvider(day)).value;
    final excused = data == null ? null : ExcusedDays(data, today: today);
    final span = excused?.ongoing;
    final reason = span == null ? null : excused!.reason(span.reasonId);
    if (data == null ||
        amals == null ||
        completions == null ||
        span == null ||
        reason == null) {
      return const SizedBox(
        height: 240,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    final length = span.lengthAsOf(today);
    final candidates = lastDayCandidates(
      reason: reason,
      data: data,
      amals: amals,
      day: day,
      today: today,
      completions: completions,
      rolloverHour: settings.rolloverHour,
      leaveOut: widget.countingAmal?.id,
    );

    final offer = _ramadanOffer(data, span, day, today);

    return SingleChildScrollView(
      padding: const EdgeInsetsDirectional.fromSTEB(20, 4, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l.excusedEndTitle, style: theme.textTheme.titleLarge),
          const SizedBox(height: 2),
          Text(
            '${reason.icon} ${l.excusedEndSubtitle(reasonName(reason, l), lnum(context, length), weekdayDate(context, span.firstDay))}',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          Text(l.excusedWhenEnded, style: theme.textTheme.labelLarge),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ChoiceChip(
                label: Text(l.excusedToday),
                selected: _endDay == _EndDay.today,
                onSelected: (_) => _setEndDay(_EndDay.today),
              ),
              if (length >= 2)
                ChoiceChip(
                  label: Text(l.excusedYesterday),
                  selected: _endDay == _EndDay.yesterday,
                  onSelected: (_) => _setEndDay(_EndDay.yesterday),
                ),
              if (length >= 3)
                ChoiceChip(
                  label: Text(
                    _endDay == _EndDay.picked && _picked != null
                        ? weekdayDate(context, _picked!)
                        : l.excusedPickDate,
                  ),
                  selected: _endDay == _EndDay.picked,
                  onSelected: (_) => _pickDate(span, today),
                ),
            ],
          ),
          const SizedBox(height: 16),
          LastDayChoices(
            candidates: candidates,
            ticked: _ticked,
            onChanged: (t) => setState(() => _ticked = t),
            day: day,
            today: today,
          ),
          if (reason.canPausePrayers) ...[
            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.only(top: 2),
                  child: Icon(
                    Icons.info_rounded,
                    size: 14,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    l.excusedEndNote,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ],
          if (offer != null) ...[
            const SizedBox(height: 14),
            _RamadanOffer(
              title: offer.$1,
              count: offer.$2,
              added: _addMakeUp,
              onAdd: () => setState(() => _addMakeUp = true),
            ),
          ],
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
              ),
              onPressed: _busy
                  ? null
                  : () => _end(
                      span: span,
                      day: day,
                      today: today,
                      candidates: candidates,
                      makeUp: offer?.$2,
                    ),
              child: Text(l.excusedEnd),
            ),
          ),
        ],
      ),
    );
  }

  /// "Fast all of Ramadan" and how many more excused days come off its target
  /// because of this stretch, once it ends on [day]. Days other stretches
  /// already took off were offered when those ended.
  (String, int)? _ramadanOffer(
    ExcuseData data,
    ExcusedSpanRow span,
    DateTime day,
    DateTime today,
  ) {
    final views = ref.watch(challengeViewsProvider).value;
    final logged = ref.watch(challengeLoggedDaysProvider).value;
    if (views == null || logged == null) return null;
    final ramadan = views
        .where(
          (v) =>
              v.row.title == kRamadanFastsTitle &&
              v.row.status != ChallengeStatus.ended &&
              (data.challengePauses[span.reasonId]?.contains(v.row.id) ??
                  false),
        )
        .firstOrNull;
    if (ramadan == null) return null;
    final added = targetCutBy(
      data,
      span,
      day,
      ramadan.row,
      logged[ramadan.row.id] ?? const {},
      today,
    );
    if (added <= 0) return null;
    return (
      localizedChallengeTitle(ramadan.row.title, AppLocalizations.of(context)),
      added,
    );
  }
}

class _RamadanOffer extends StatelessWidget {
  const _RamadanOffer({
    required this.title,
    required this.count,
    required this.added,
    required this.onAdd,
  });

  final String title;
  final int count;
  final bool added;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final makeUp = localizedChallengeTitle(kMakeUpFastsTitle, l);
    return Container(
      width: double.infinity,
      padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 14, 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: '🌙 $title${l.listSeparator}',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                TextSpan(
                  text: l.excusedRamadanOffer(count, lnum(context, count)),
                ),
              ],
            ),
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 10),
          if (added)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: theme.colorScheme.secondaryContainer,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.check_rounded,
                    size: 16,
                    color: theme.colorScheme.onSecondaryContainer,
                  ),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      l.excusedRamadanAdded(makeUp),
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.onSecondaryContainer,
                      ),
                    ),
                  ),
                ],
              ),
            )
          else
            FilledButton.tonal(
              onPressed: onAdd,
              child: Text(l.excusedRamadanAdd(lnum(context, count), makeUp)),
            ),
        ],
      ),
    );
  }
}
