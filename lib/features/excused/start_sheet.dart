import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/providers.dart';
import '../../data/db/database.dart';
import '../../data/repositories/excuse_repository.dart';
import '../../domain/models/excuse.dart';
import '../../domain/services/excused_days.dart';
import '../../domain/utils/localized_category.dart';
import '../../domain/utils/localized_number.dart';
import '../../l10n/app_localizations.dart';
import 'excused_format.dart';
import 'excused_providers.dart';
import 'excused_sheet.dart';
import 'excused_sync.dart';
import 'reason_dropdown.dart';
import 'reason_sheet.dart';
import 'what_pauses_editor.dart';

/// Starts excused days. The user stays where they started from, with a
/// snackbar there.
Future<void> showStartSheet(BuildContext context) async {
  final messenger = ScaffoldMessenger.of(context);
  final message = await showExcusedSheet<String>(
    context,
    builder: (_) => const _StartSheet(),
  );
  if (message == null) return;
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

enum _FirstDay { today, yesterday, picked }

class _StartSheet extends ConsumerStatefulWidget {
  const _StartSheet();

  @override
  ConsumerState<_StartSheet> createState() => _StartSheetState();
}

class _StartSheetState extends ConsumerState<_StartSheet> {
  int? _reasonId;
  var _firstDay = _FirstDay.today;
  DateTime? _picked;
  var _busy = false;

  DateTime _first(DateTime today) => switch (_firstDay) {
    _FirstDay.today => today,
    _FirstDay.yesterday => today.subtract(const Duration(days: 1)),
    _FirstDay.picked => _picked ?? today,
  };

  void _snack(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(text), behavior: SnackBarBehavior.floating),
      );
  }

  Future<void> _pickDate(DateTime today) async {
    final initial = _picked ?? today.subtract(const Duration(days: 2));
    final first = today.subtract(const Duration(days: 60));
    final last = today.add(const Duration(days: kExcusedPlanAheadDays));
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(initial.year, initial.month, initial.day),
      firstDate: DateTime(first.year, first.month, first.day),
      lastDate: DateTime(last.year, last.month, last.day),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _picked = DateTime.utc(picked.year, picked.month, picked.day);
      _firstDay = _FirstDay.picked;
    });
  }

  Future<void> _newReason(ExcuseData data) async {
    final l = AppLocalizations.of(context);
    final created = await showReasonSheet(
      context,
      takenNames: {for (final r in liveReasons(data)) reasonName(r, l)},
    );
    if (created == null || !mounted) return;
    final (name, icon) = created;
    final repo = ref.read(excuseRepositoryProvider);
    final id = await repo.createReason(name: name, icon: icon);
    final row = (await repo.loadData()).reasons
        .where((r) => r.id == id)
        .firstOrNull;
    if (!mounted || row == null) return;
    setState(() => _reasonId = id);
    await showWhatPausesSheet(context, row, message: l.excusedAddedSnack(name));
  }

  Future<void> _change(ExcuseReasonRow reason) async {
    final l = AppLocalizations.of(context);
    await showWhatPausesSheet(context, reason);
    if (mounted) _snack(l.excusedSavedForNextTime);
  }

  Future<void> _start({
    required ExcuseReasonRow reason,
    required DateTime firstDay,
    required DateTime today,
    required int pausedCount,
  }) async {
    if (_busy) return;
    setState(() => _busy = true);
    final l = AppLocalizations.of(context);
    final message = firstDay.isAfter(today)
        ? l.excusedPlannedSnack(weekdayDate(context, firstDay))
        : l.excusedStartedSnack(pausedCount, lnum(context, pausedCount));
    final container = ProviderScope.containerOf(context, listen: false);
    await ref
        .read(excuseRepositoryProvider)
        .start(reasonId: reason.id, firstDay: firstDay, today: today);
    syncAfterExcuseChange(container);
    if (mounted) Navigator.of(context).pop(message);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final data = ref.watch(excuseDataProvider).value;
    final amals = ref.watch(excusedAmalsProvider).value;
    final challenges = ref.watch(excusedChallengesProvider).value;
    final categories = ref.watch(categoriesProvider).value ?? const [];
    final lastId = ref.watch(lastExcuseReasonIdProvider).value;
    final today = ref.watch(currentMuhasabaDateProvider);
    if (data == null || amals == null || challenges == null) {
      return const SizedBox(
        height: 240,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    final reasons = visibleReasons(data);
    final reason =
        reasons.where((r) => r.id == _reasonId).firstOrNull ??
        reasons.where((r) => r.id == lastId).firstOrNull ??
        reasons.firstOrNull;
    final firstDay = _first(today);

    final paused = reason == null
        ? const <AmalRow>[]
        : pausedAmals(reason, data, amals);
    final pausedChallenges = reason == null
        ? 0
        : challenges
              .where(
                (c) => data.challengePauses[reason.id]?.contains(c.id) ?? false,
              )
              .length;
    final nothing = paused.isEmpty && pausedChallenges == 0;

    final overlap = reason == null
        ? null
        : ExcuseRepository.overlapping(data.spans, first: firstDay, last: null);
    final reopens =
        reason != null &&
        ExcuseRepository.reopenable(
              data.spans,
              reasonId: reason.id,
              first: firstDay,
              today: today,
            ) !=
            null;
    final blocked = overlap != null && !reopens;

    final caption = reason == null
        ? ''
        : !reason.isBuiltin
        ? l.excusedYourSetup
        : matchesSuggestion(reason, data, amals, challenges)
        ? l.excusedSuggestedSetup
        : l.excusedSetupLastTime;

    return SingleChildScrollView(
      padding: const EdgeInsetsDirectional.fromSTEB(20, 4, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l.excusedStartTitle,
                  style: theme.textTheme.titleLarge,
                ),
              ),
              TextButton(
                onPressed: () => context.pushNamed('excused-info'),
                child: Text(l.excusedHowItWorks),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ReasonDropdown(
            reasons: reasons,
            selected: reason,
            onSelected: (r) => setState(() => _reasonId = r.id),
            onNewReason: () => _newReason(data),
            subtitleOf: (r) =>
                amalsPauseText(context, pausedAmals(r, data, amals).length, l),
          ),
          const SizedBox(height: 16),
          Text(l.excusedFirstDay, style: theme.textTheme.labelLarge),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ChoiceChip(
                label: Text(l.excusedToday),
                selected: _firstDay == _FirstDay.today,
                onSelected: (_) => setState(() => _firstDay = _FirstDay.today),
              ),
              ChoiceChip(
                label: Text(l.excusedYesterday),
                selected: _firstDay == _FirstDay.yesterday,
                onSelected: (_) =>
                    setState(() => _firstDay = _FirstDay.yesterday),
              ),
              ChoiceChip(
                label: Text(
                  _firstDay == _FirstDay.picked && _picked != null
                      ? weekdayDate(context, _picked!)
                      : l.excusedPickDate,
                ),
                selected: _firstDay == _FirstDay.picked,
                onSelected: (_) => _pickDate(today),
              ),
            ],
          ),
          if (blocked) ...[
            const SizedBox(height: 8),
            Text(
              l.excusedOverlaps(spanRange(context, overlap, today, l)),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          ],
          const SizedBox(height: 16),
          if (reason != null) ...[
            Text(
              caption,
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 6),
            _PausesBox(
              nothing: nothing,
              paused: paused,
              pausedChallenges: pausedChallenges,
              categories: categories,
              onChange: () => _change(reason),
            ),
          ],
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
              ),
              onPressed: reason == null || nothing || blocked || _busy
                  ? null
                  : () => _start(
                      reason: reason,
                      firstDay: firstDay,
                      today: today,
                      pausedCount: paused.length,
                    ),
              child: Text(l.excusedStart),
            ),
          ),
        ],
      ),
    );
  }
}

class _PausesBox extends StatelessWidget {
  const _PausesBox({
    required this.nothing,
    required this.paused,
    required this.pausedChallenges,
    required this.categories,
    required this.onChange,
  });

  final bool nothing;
  final List<AmalRow> paused;
  final int pausedChallenges;
  final List<CategoryRow> categories;
  final VoidCallback onChange;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final counts = <String?, int>{};
    for (final a in paused) {
      counts[a.category] = (counts[a.category] ?? 0) + 1;
    }
    final order = {
      for (var i = 0; i < categories.length; i++) categories[i].name: i,
    };
    final icons = {for (final c in categories) c.name: c.icon};
    final keys = counts.keys.toList()
      ..sort((a, b) => (order[a] ?? 999).compareTo(order[b] ?? 999));

    return Container(
      width: double.infinity,
      padding: const EdgeInsetsDirectional.fromSTEB(14, 10, 6, 12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  nothing
                      ? l.excusedNothingPausesYet
                      : amalsPauseText(context, paused.length, l),
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              TextButton(
                onPressed: onChange,
                child: Text(nothing ? l.excusedChoose : l.excusedChange),
              ),
            ],
          ),
          if (nothing)
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 8),
              child: Text(
                l.excusedChooseFirst,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            )
          else
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final k in keys)
                  _CountChip(
                    icon: k == null ? '📁' : (icons[k] ?? '📁'),
                    name: k == null
                        ? l.categoryOther
                        : localizedCategoryName(k, l),
                    count: counts[k]!,
                  ),
                if (pausedChallenges > 0)
                  _CountChip(
                    icon: '🚩',
                    name: l.excusedChallenges,
                    count: pausedChallenges,
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

class _CountChip extends StatelessWidget {
  const _CountChip({
    required this.icon,
    required this.name,
    required this.count,
  });

  final String icon;
  final String name;
  final int count;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(text: '$icon $name '),
            TextSpan(
              text: lnum(context, count),
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: theme.colorScheme.primary,
              ),
            ),
          ],
        ),
        style: theme.textTheme.bodySmall,
      ),
    );
  }
}
