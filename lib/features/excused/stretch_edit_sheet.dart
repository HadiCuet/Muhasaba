import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../data/db/database.dart';
import '../../data/repositories/excuse_repository.dart';
import '../../domain/models/app_settings.dart';
import '../../domain/models/excuse.dart';
import '../../domain/services/excused_days.dart';
import '../../domain/utils/localized_number.dart';
import '../../l10n/app_localizations.dart';
import 'end_sheet.dart';
import 'excused_format.dart';
import 'excused_providers.dart';
import 'excused_sheet.dart';
import 'excused_sync.dart';
import 'last_day_choices.dart';
import 'reason_dropdown.dart';
import 'reason_sheet.dart';

enum _Outcome { saved, deleted, endNow }

/// Edits [span], or adds a stretch when it is null.
Future<void> showStretchEditSheet(
  BuildContext context, {
  ExcusedSpanRow? span,
}) async {
  final messenger = ScaffoldMessenger.of(context);
  final l = AppLocalizations.of(context);
  final container = ProviderScope.containerOf(context, listen: false);
  final repo = container.read(excuseRepositoryProvider);
  DeletedStretch? deleted;
  final outcome = await showExcusedSheet<_Outcome>(
    context,
    builder: (_) =>
        _StretchEditSheet(span: span, onDeleted: (d) => deleted = d),
  );
  switch (outcome) {
    case _Outcome.saved:
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l.excusedSavedSnack)));
    case _Outcome.deleted:
      final d = deleted;
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(l.excusedDeletedSnack),
            persist: false,
            action: d == null
                ? null
                : SnackBarAction(
                    label: l.excusedUndo,
                    onPressed: () async {
                      await repo.restoreStretch(d);
                      syncAfterExcuseChange(container);
                    },
                  ),
          ),
        );
    case _Outcome.endNow:
      if (context.mounted) await showEndSheet(context);
    case null:
      break;
  }
}

class _StretchEditSheet extends ConsumerStatefulWidget {
  const _StretchEditSheet({required this.span, required this.onDeleted});

  final ExcusedSpanRow? span;
  final ValueChanged<DeletedStretch?> onDeleted;

  @override
  ConsumerState<_StretchEditSheet> createState() => _StretchEditSheetState();
}

class _StretchEditSheetState extends ConsumerState<_StretchEditSheet> {
  int? _reasonId;
  DateTime? _first;
  DateTime? _last;
  Set<int>? _ticked;
  var _busy = false;

  bool get _adding => widget.span == null;
  bool get _ongoing => widget.span != null && widget.span!.lastDay == null;
  bool _started(DateTime today) =>
      widget.span != null && !widget.span!.firstDay.isAfter(today);

  @override
  void initState() {
    super.initState();
    final span = widget.span;
    if (span != null) {
      _reasonId = span.reasonId;
      _first = span.firstDay;
      _last = span.lastDay;
    }
  }

  Future<void> _pick(
    DateTime current,
    DateTime first,
    DateTime last,
    ValueChanged<DateTime> onPicked,
  ) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(current.year, current.month, current.day),
      firstDate: DateTime(first.year, first.month, first.day),
      lastDate: DateTime(last.year, last.month, last.day),
    );
    if (picked == null || !mounted) return;
    onPicked(DateTime.utc(picked.year, picked.month, picked.day));
  }

  Future<void> _newReason(ExcuseData data) async {
    final l = AppLocalizations.of(context);
    final created = await showReasonSheet(
      context,
      takenNames: {for (final r in liveReasons(data)) reasonName(r, l)},
    );
    if (created == null || !mounted) return;
    final id = await ref
        .read(excuseRepositoryProvider)
        .createReason(name: created.$1, icon: created.$2);
    if (mounted) setState(() => _reasonId = id);
  }

  Future<void> _save({
    required int reasonId,
    required DateTime first,
    required DateTime? last,
    required List<AmalRow> candidates,
    required Set<int> ticked,
  }) async {
    if (_busy) return;
    setState(() => _busy = true);
    final container = ProviderScope.containerOf(context, listen: false);
    await container
        .read(excuseRepositoryProvider)
        .save(
          id: widget.span?.id,
          reasonId: reasonId,
          firstDay: first,
          lastDay: last,
          excusedOnLastDay: {
            for (final a in candidates)
              if (ticked.contains(a.id)) a.id,
          },
        );
    syncAfterExcuseChange(container);
    if (mounted) Navigator.of(context).pop(_Outcome.saved);
  }

  Future<void> _delete() async {
    final span = widget.span;
    if (span == null || _busy) return;
    setState(() => _busy = true);
    final container = ProviderScope.containerOf(context, listen: false);
    widget.onDeleted(
      await container.read(excuseRepositoryProvider).deleteStretch(span.id),
    );
    syncAfterExcuseChange(container);
    if (mounted) Navigator.of(context).pop(_Outcome.deleted);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final today = ref.watch(currentMuhasabaDateProvider);
    final yesterday = today.subtract(const Duration(days: 1));
    final data = ref.watch(excuseDataProvider).value;
    final amals = ref.watch(excusedAmalsProvider).value;
    final lastId = ref.watch(lastExcuseReasonIdProvider).value;
    final settings = ref.watch(settingsProvider).value ?? AppSettings.defaults;
    final first = _first ?? yesterday;
    final last = _ongoing ? null : (_last ?? yesterday);
    final completions = last == null
        ? const <CompletionRow>[]
        : ref.watch(excusedDayCompletionsProvider(last)).value;
    if (data == null || amals == null || completions == null) {
      return const SizedBox(
        height: 240,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    final live = liveReasons(data);
    final reason = _reasonId != null
        ? data.reasons.where((r) => r.id == _reasonId).firstOrNull ??
              live.firstOrNull
        : live.where((r) => r.id == lastId).firstOrNull ?? live.firstOrNull;
    if (reason == null) return const SizedBox.shrink();
    final reasons = [...live, if (reason.isDeleted) reason];

    final candidates = last == null
        ? const <AmalRow>[]
        : lastDayCandidates(
            reason: reason,
            data: data,
            amals: amals,
            day: last,
            today: today,
            completions: completions,
            rolloverHour: settings.rolloverHour,
          );
    final ticked =
        _ticked ??
        (_adding
            ? {for (final a in candidates) a.id}
            : (data.lastDayAmals[widget.span!.id] ?? const <int>{}));

    final latestFirst =
        last ?? today.add(const Duration(days: kExcusedPlanAheadDays));
    final valid =
        !first.isAfter(latestFirst) && (last == null || !last.isAfter(today));
    final overlap = ExcuseRepository.overlapping(
      data.spans,
      first: first,
      last: last,
      excludeId: widget.span?.id,
    );
    final ahead = last == null && first.isAfter(today);
    final length = (last ?? today).difference(first).inDays + 1;

    return SingleChildScrollView(
      padding: const EdgeInsetsDirectional.fromSTEB(20, 4, 20, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _adding ? l.excusedAddTitle : l.excusedEditTitle,
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          ReasonDropdown(
            reasons: reasons,
            selected: reason,
            onSelected: (r) => setState(() => _reasonId = r.id),
            onNewReason: () => _newReason(data),
            subtitleOf: (r) =>
                amalsPauseText(context, pausedAmals(r, data, amals).length, l),
          ),
          const SizedBox(height: 8),
          _DateRow(
            label: l.excusedFirstDayLabel,
            day: first,
            canBack: true,
            canForward: first.isBefore(latestFirst),
            onStep: (d) => setState(() => _first = d),
            onTap: () => _pick(
              first,
              first.subtract(const Duration(days: 365)),
              first.isAfter(latestFirst) ? first : latestFirst,
              (d) => setState(() => _first = d),
            ),
          ),
          const Divider(height: 1),
          if (last != null)
            _DateRow(
              label: l.excusedLastDayLabel,
              day: last,
              canBack: last.isAfter(first),
              canForward: last.isBefore(today),
              onStep: (d) => setState(() => _last = d),
              onTap: () => _pick(last, first, today, (d) {
                setState(() => _last = d);
              }),
            )
          else if (!ahead)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  Expanded(child: Text(l.excusedLastDayLabel)),
                  Text(
                    l.excusedStillGoing,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (_started(today)) ...[
                    const SizedBox(width: 4),
                    TextButton(
                      onPressed: () =>
                          Navigator.of(context).pop(_Outcome.endNow),
                      child: Text(l.excusedEndNow),
                    ),
                  ],
                ],
              ),
            ),
          if (!ahead) ...[
            const Divider(height: 1),
            const SizedBox(height: 12),
            Text(
              l.excusedDayCount(length, lnum(context, length)),
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
          if (overlap != null) ...[
            const SizedBox(height: 6),
            Text(
              l.excusedOverlaps(spanRange(context, overlap, today, l)),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          ],
          if (last != null) ...[
            const SizedBox(height: 14),
            LastDayChoices(
              candidates: candidates,
              ticked: ticked,
              onChanged: (t) => setState(() => _ticked = t),
              day: last,
              today: today,
              showClosing: false,
            ),
          ],
          const SizedBox(height: 16),
          Row(
            children: [
              if (!_adding)
                TextButton(
                  style: TextButton.styleFrom(
                    foregroundColor: theme.colorScheme.error,
                  ),
                  onPressed: _busy ? null : _delete,
                  child: Text(l.excusedDelete),
                ),
              const Spacer(),
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(l.cancel),
              ),
              const SizedBox(width: 8),
              FilledButton(
                onPressed: !valid || overlap != null || _busy
                    ? null
                    : () => _save(
                        reasonId: reason.id,
                        first: first,
                        last: last,
                        candidates: candidates,
                        ticked: ticked,
                      ),
                child: Text(l.save),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DateRow extends StatelessWidget {
  const _DateRow({
    required this.label,
    required this.day,
    required this.canBack,
    required this.canForward,
    required this.onStep,
    required this.onTap,
  });

  final String label;
  final DateTime day;
  final bool canBack;
  final bool canForward;
  final ValueChanged<DateTime> onStep;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          IconButton(
            icon: const Icon(Icons.chevron_left_rounded),
            tooltip: l.excusedPreviousDay,
            onPressed: canBack
                ? () => onStep(day.subtract(const Duration(days: 1)))
                : null,
          ),
          InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(8),
            child: Container(
              constraints: const BoxConstraints(minWidth: 104),
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
              child: Text(
                weekdayDate(context, day),
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right_rounded),
            tooltip: l.excusedNextDay,
            onPressed: canForward
                ? () => onStep(day.add(const Duration(days: 1)))
                : null,
          ),
        ],
      ),
    );
  }
}
