import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/providers.dart';
import '../../app/widgets/max_width_body.dart';
import '../../data/db/database.dart';
import '../../domain/models/excuse.dart';
import '../../domain/services/excused_days.dart';
import '../../domain/utils/localized_number.dart';
import '../../l10n/app_localizations.dart';
import 'end_sheet.dart';
import 'excused_format.dart';
import 'excused_providers.dart';
import 'excused_sync.dart';
import 'reason_dropdown.dart';
import 'reason_sheet.dart';
import 'start_sheet.dart';
import 'stretch_edit_sheet.dart';
import 'what_pauses_editor.dart';

class ExcusedSettingsScreen extends ConsumerStatefulWidget {
  const ExcusedSettingsScreen({super.key});

  @override
  ConsumerState<ExcusedSettingsScreen> createState() =>
      _ExcusedSettingsScreenState();
}

class _ExcusedSettingsScreenState extends ConsumerState<ExcusedSettingsScreen> {
  int? _reasonId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(excuseRepositoryProvider).markScreenSeen();
    });
  }

  void _snack(String text, {VoidCallback? undo}) {
    final l = AppLocalizations.of(context);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(text),
          persist: false,
          action: undo == null
              ? null
              : SnackBarAction(label: l.excusedUndo, onPressed: undo),
        ),
      );
  }

  Future<void> _newReason(ExcuseData data) async {
    final l = AppLocalizations.of(context);
    final created = await showReasonSheet(
      context,
      takenNames: {for (final r in liveReasons(data)) reasonName(r, l)},
    );
    if (created == null || !mounted) return;
    final (name, icon) = created;
    final id = await ref
        .read(excuseRepositoryProvider)
        .createReason(name: name, icon: icon);
    if (!mounted) return;
    setState(() => _reasonId = id);
    _snack(l.excusedAddedSnack(name));
  }

  Future<void> _rename(ExcuseReasonRow reason, ExcuseData data) async {
    final l = AppLocalizations.of(context);
    final renamed = await showReasonSheet(
      context,
      takenNames: {
        for (final r in liveReasons(data))
          if (r.id != reason.id) reasonName(r, l),
      },
      name: reason.name ?? '',
      icon: reason.icon,
    );
    if (renamed == null) return;
    await ref
        .read(excuseRepositoryProvider)
        .renameReason(reason.id, name: renamed.$1, icon: renamed.$2);
  }

  Future<void> _delete(ExcuseReasonRow reason) async {
    final l = AppLocalizations.of(context);
    final repo = ref.read(excuseRepositoryProvider);
    await repo.deleteReason(reason.id);
    if (!mounted) return;
    setState(() => _reasonId = null);
    _snack(
      l.excusedDeletedReasonSnack(reasonName(reason, l)),
      undo: () async {
        await repo.restoreReason(reason.id);
        if (mounted) setState(() => _reasonId = reason.id);
      },
    );
  }

  Future<void> _reset(
    ExcuseReasonRow reason,
    List<AmalRow> amals,
    List<ChallengeRow> challenges,
  ) async {
    final l = AppLocalizations.of(context);
    final container = ProviderScope.containerOf(context, listen: false);
    await ref
        .read(excuseRepositoryProvider)
        .resetToSuggested(reason, amals, challenges);
    syncAfterExcuseChange(container);
    if (mounted) _snack(l.excusedResetSnack);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final data = ref.watch(excuseDataProvider).value;
    final amals = ref.watch(excusedAmalsProvider).value;
    final challenges = ref.watch(excusedChallengesProvider).value;
    final today = ref.watch(currentMuhasabaDateProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l.excusedDays),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_rounded),
            tooltip: l.excusedHowItWorks,
            onPressed: () => context.pushNamed('excused-info'),
          ),
        ],
      ),
      body: MaxWidthBody(
        child: data == null || amals == null || challenges == null
            ? const Center(child: CircularProgressIndicator())
            : _body(context, l, theme, data, amals, challenges, today),
      ),
    );
  }

  Widget _body(
    BuildContext context,
    AppLocalizations l,
    ThemeData theme,
    ExcuseData data,
    List<AmalRow> amals,
    List<ChallengeRow> challenges,
    DateTime today,
  ) {
    final excused = ExcusedDays(data, today: today);
    final ongoing = excused.ongoing;
    final planned = excused.planned;
    final open = ongoing ?? planned;
    final reasons = liveReasons(data);
    final lastId = ref.watch(lastExcuseReasonIdProvider).value;
    final reason =
        reasons.where((r) => r.id == _reasonId).firstOrNull ??
        reasons.where((r) => r.id == open?.reasonId).firstOrNull ??
        reasons.where((r) => r.id == lastId).firstOrNull ??
        reasons.firstOrNull;
    if (reason == null) return const SizedBox.shrink();

    final pausedCount = pausedAmals(reason, data, amals).length;
    final pausedChallengeCount = challenges
        .where((c) => data.challengePauses[reason.id]?.contains(c.id) ?? false)
        .length;
    final suggested =
        reason.isBuiltin && matchesSuggestion(reason, data, amals, challenges);
    final visibleCount = reasons.where((r) => !r.hidden).length;
    final inUse = open?.reasonId == reason.id;
    final spans = [
      for (final s in data.spans)
        if (!s.isPlannedAsOf(today)) s,
    ];
    final latest = spans.isEmpty ? null : spans.last;

    return ListView(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 32),
      children: [
        _StatusCard(
          ongoing: ongoing,
          planned: planned,
          reason: open == null ? null : excused.reason(open.reasonId),
          today: today,
        ),
        const SizedBox(height: 20),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ReasonDropdown(
                reasons: reasons,
                selected: reason,
                markHidden: true,
                onSelected: (r) => setState(() => _reasonId = r.id),
                onNewReason: () => _newReason(data),
                subtitleOf: (r) => amalsPauseText(
                  context,
                  pausedAmals(r, data, amals).length,
                  l,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 4, top: 6),
              child: _ReasonMenu(
                reason: reason,
                suggested: suggested,
                canHide: reason.hidden || visibleCount > 1,
                inUse: inUse,
                endFirst: inUse && ongoing != null,
                onReset: () => _reset(reason, amals, challenges),
                onToggleHidden: () => ref
                    .read(excuseRepositoryProvider)
                    .setHidden(reason.id, !reason.hidden),
                onRename: () => _rename(reason, data),
                onDelete: () => _delete(reason),
              ),
            ),
          ],
        ),
        if (reason.hidden) ...[
          const SizedBox(height: 6),
          Text(
            l.excusedHiddenLine,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
        const SizedBox(height: 20),
        Text(
          l.excusedWhatPauses,
          style: theme.textTheme.labelLarge?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              child: Text(
                pausedCount == 0 && pausedChallengeCount == 0
                    ? l.excusedNothingForReason(reasonName(reason, l))
                    : l.excusedPauseForReason(
                        pausedCount,
                        lnum(context, pausedCount),
                        reasonName(reason, l),
                      ),
                style: theme.textTheme.bodyLarge,
              ),
            ),
            if (reason.isBuiltin)
              suggested
                  ? Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        l.excusedSuggested,
                        style: theme.textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    )
                  : TextButton(
                      onPressed: () => _reset(reason, amals, challenges),
                      child: Text(l.excusedResetToSuggested),
                    ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          reason.isBuiltin
              ? '${l.excusedSavedAsYouGo} ${l.excusedChoicesReplace}'
              : l.excusedSavedAsYouGo,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 12),
        WhatPausesEditor(key: ValueKey(reason.id), reasonId: reason.id),
        const SizedBox(height: 16),
        Card(
          child: ListTile(
            leading: const Icon(Icons.history_rounded),
            title: Text(l.excusedPast),
            subtitle: Text(
              latest == null
                  ? l.excusedNoneYet
                  : l.excusedPastSummary(
                      spans.length,
                      lnum(context, spans.length),
                      spanRange(context, latest, today, l),
                    ),
            ),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => context.pushNamed('excused-past'),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Icon(
              Icons.lock_rounded,
              size: 14,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                l.excusedFooter,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({
    required this.ongoing,
    required this.planned,
    required this.reason,
    required this.today,
  });

  final ExcusedSpanRow? ongoing;
  final ExcusedSpanRow? planned;
  final ExcuseReasonRow? reason;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final span = ongoing;
    final plan = planned;
    final on = span != null && reason != null;
    final ahead = !on && plan != null && reason != null;
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 12, 12),
      decoration: BoxDecoration(
        color: on
            ? theme.colorScheme.primaryContainer.withValues(alpha: 0.7)
            : null,
        borderRadius: BorderRadius.circular(16),
        border: on ? null : Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Row(
        children: [
          if (on || ahead) ...[
            CircleAvatar(
              radius: 18,
              backgroundColor: on
                  ? theme.colorScheme.surface
                  : theme.colorScheme.surfaceContainerHighest,
              child: Icon(
                on ? Icons.pause_rounded : Icons.event_rounded,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  on
                      ? l.excusedNowDay(lnum(context, span.lengthAsOf(today)))
                      : ahead
                      ? l.excusedStartsOn(weekdayDate(context, plan.firstDay))
                      : l.excusedNotNow,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  on
                      ? '${reason!.icon} ${reasonName(reason!, l)}${l.listSeparator}${l.excusedSince(weekdayDate(context, span.firstDay))}'
                      : ahead
                      ? '${reason!.icon} ${reasonName(reason!, l)}'
                      : l.excusedNotNowBody,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          if (ahead)
            FilledButton.tonal(
              onPressed: () => showStretchEditSheet(context, span: plan),
              child: Text(l.excusedChange),
            )
          else
            FilledButton(
              onPressed: () =>
                  on ? showEndSheet(context) : showStartSheet(context),
              child: Text(on ? l.excusedEnd : l.excusedStart),
            ),
        ],
      ),
    );
  }
}

class _ReasonMenu extends StatelessWidget {
  const _ReasonMenu({
    required this.reason,
    required this.suggested,
    required this.canHide,
    required this.inUse,
    required this.endFirst,
    required this.onReset,
    required this.onToggleHidden,
    required this.onRename,
    required this.onDelete,
  });

  final ExcuseReasonRow reason;
  final bool suggested;
  final bool canHide;
  final bool inUse;
  final bool endFirst;
  final VoidCallback onReset;
  final VoidCallback onToggleHidden;
  final VoidCallback onRename;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return MenuAnchor(
      builder: (context, controller, _) => IconButton(
        icon: const Icon(Icons.more_vert_rounded),
        tooltip: MaterialLocalizations.of(context).showMenuTooltip,
        onPressed: () =>
            controller.isOpen ? controller.close() : controller.open(),
      ),
      menuChildren: [
        if (reason.isBuiltin)
          MenuItemButton(
            leadingIcon: const Icon(Icons.restart_alt_rounded),
            onPressed: suggested ? null : onReset,
            child: Text(l.excusedResetToSuggested),
          ),
        MenuItemButton(
          leadingIcon: Icon(
            reason.hidden
                ? Icons.visibility_rounded
                : Icons.visibility_off_rounded,
          ),
          onPressed: canHide ? onToggleHidden : null,
          child: Text(reason.hidden ? l.excusedShow : l.excusedHide),
        ),
        if (!reason.isBuiltin) ...[
          MenuItemButton(
            leadingIcon: const Icon(Icons.edit_rounded),
            onPressed: onRename,
            child: Text(l.excusedRename),
          ),
          MenuItemButton(
            leadingIcon: const Icon(Icons.delete_outline_rounded),
            onPressed: inUse ? null : onDelete,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(l.excusedDeleteReason),
                if (endFirst)
                  Text(
                    l.excusedEndFirst,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
