import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../data/db/database.dart';
import '../../domain/models/excuse.dart';
import '../../domain/services/excuse_rules.dart';
import '../../domain/utils/localized_amal_title.dart';
import '../../domain/utils/localized_category.dart';
import '../../domain/utils/localized_challenge_title.dart';
import '../../domain/utils/localized_number.dart';
import '../../l10n/app_localizations.dart';
import 'excused_format.dart';
import 'excused_providers.dart';
import 'excused_sheet.dart';
import 'excused_sync.dart';

/// Opens the editor for [reason] as a sheet with Done, showing [message] in
/// a snackbar as it opens.
Future<void> showWhatPausesSheet(
  BuildContext context,
  ExcuseReasonRow reason, {
  String? message,
}) {
  return showExcusedSheet<void>(
    context,
    tall: true,
    builder: (ctx) {
      if (message != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!ctx.mounted) return;
          ScaffoldMessenger.of(ctx).showSnackBar(
            SnackBar(
              content: Text(message),
              behavior: SnackBarBehavior.floating,
            ),
          );
        });
      }
      final l = AppLocalizations.of(ctx);
      final theme = Theme.of(ctx);
      return Column(
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 0, 8, 8),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.excusedWhatPauses,
                        style: theme.textTheme.titleLarge,
                      ),
                      Text(
                        '${reason.icon} ${reasonName(reason, l)}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  child: Text(l.excusedDone),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 24),
              children: [WhatPausesEditor(reasonId: reason.id)],
            ),
          ),
        ],
      );
    },
  );
}

/// Category rows with tri-state checkboxes that expand into their amals, then
/// a Challenges group. Every tick saves straight to the reason.
class WhatPausesEditor extends ConsumerStatefulWidget {
  const WhatPausesEditor({super.key, required this.reasonId});

  final int reasonId;

  @override
  ConsumerState<WhatPausesEditor> createState() => _WhatPausesEditorState();
}

class _WhatPausesEditorState extends ConsumerState<WhatPausesEditor> {
  static const _challengesKey = '\u0000challenges';
  final _expanded = <String?>{};

  Future<void> _setAmals(Iterable<int> ids, bool paused) async {
    final container = ProviderScope.containerOf(context, listen: false);
    await ref
        .read(excuseRepositoryProvider)
        .setAmalsPaused(widget.reasonId, ids, paused);
    syncAfterExcuseChange(container);
  }

  Future<void> _setChallenges(Iterable<int> ids, bool paused) async {
    final container = ProviderScope.containerOf(context, listen: false);
    await ref
        .read(excuseRepositoryProvider)
        .setChallengesPaused(widget.reasonId, ids, paused);
    syncAfterExcuseChange(container);
  }

  void _lockedSnack() {
    final l = AppLocalizations.of(context);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l.excusedLockedSnack)));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final data = ref.watch(excuseDataProvider).value;
    final amals = ref.watch(excusedAmalsProvider).value;
    final challenges = ref.watch(excusedChallengesProvider).value;
    final categories = ref.watch(categoriesProvider).value ?? const [];
    final reason = data?.reasons
        .where((r) => r.id == widget.reasonId)
        .firstOrNull;
    if (data == null || amals == null || challenges == null || reason == null) {
      return const Padding(
        padding: EdgeInsets.all(24),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    final paused = data.amalPauses[reason.id] ?? const <int>{};
    final pausedChallenges = data.challengePauses[reason.id] ?? const <int>{};

    final byCategory = <String?, List<AmalRow>>{};
    for (final a in amals) {
      (byCategory[a.category] ??= []).add(a);
    }
    final order = {
      for (var i = 0; i < categories.length; i++) categories[i].name: i,
    };
    final icons = {for (final c in categories) c.name: c.icon};
    final keys = byCategory.keys.toList()
      ..sort((a, b) {
        if (a == null) return 1;
        if (b == null) return -1;
        return (order[a] ?? 999).compareTo(order[b] ?? 999);
      });

    final rows = <Widget>[_HeaderRow(l: l)];
    for (final key in keys) {
      final list = byCategory[key]!;
      final unlocked = [
        for (final a in list)
          if (!isPrayerLocked(a.title, reason)) a,
      ];
      final lockedCount = list.length - unlocked.length;
      final pausedCount = unlocked.where((a) => paused.contains(a.id)).length;
      final open = _expanded.contains(key);
      rows.add(
        _GroupRow(
          icon: key == null ? '📁' : (icons[key] ?? '📁'),
          title: key == null ? l.categoryOther : localizedCategoryName(key, l),
          state: _stateLine(
            context,
            l,
            list: list,
            unlocked: unlocked,
            pausedCount: pausedCount,
            lockedCount: lockedCount,
          ),
          value: unlocked.isEmpty || pausedCount == 0
              ? false
              : pausedCount == unlocked.length
              ? true
              : null,
          enabled: unlocked.isNotEmpty,
          expanded: open,
          note: _noteFor(reason, key, l),
          onToggleExpand: () =>
              setState(() => open ? _expanded.remove(key) : _expanded.add(key)),
          onChanged: () => _setAmals(
            unlocked.map((a) => a.id),
            pausedCount != unlocked.length,
          ),
        ),
      );
      if (open) {
        for (final a in list) {
          final locked = isPrayerLocked(a.title, reason);
          rows.add(
            _ItemRow(
              icon: a.icon,
              title: localizedAmalTitle(a.title, l),
              checked: paused.contains(a.id) && !locked,
              locked: locked,
              onTap: locked
                  ? _lockedSnack
                  : () => _setAmals([a.id], !paused.contains(a.id)),
            ),
          );
        }
      }
    }

    if (challenges.isNotEmpty) {
      final count = challenges
          .where((c) => pausedChallenges.contains(c.id))
          .length;
      final open = _expanded.contains(_challengesKey);
      rows.add(
        _GroupRow(
          icon: '🚩',
          title: l.excusedChallenges,
          state: count == 0
              ? l.excusedStateNone
              : count == challenges.length && challenges.length == 1
              ? l.excusedStateOne(
                  localizedChallengeTitle(challenges.single.title, l),
                )
              : count == challenges.length
              ? l.excusedStateAll(count, lnum(context, count))
              : l.excusedStateSome(
                  count,
                  lnum(context, count),
                  lnum(context, challenges.length),
                ),
          value: count == 0
              ? false
              : count == challenges.length
              ? true
              : null,
          enabled: true,
          expanded: open,
          onToggleExpand: () => setState(
            () => open
                ? _expanded.remove(_challengesKey)
                : _expanded.add(_challengesKey),
          ),
          onChanged: () => _setChallenges(
            challenges.map((c) => c.id),
            count != challenges.length,
          ),
        ),
      );
      if (open) {
        for (final c in challenges) {
          rows.add(
            _ItemRow(
              icon: c.icon,
              title: localizedChallengeTitle(c.title, l),
              checked: pausedChallenges.contains(c.id),
              locked: false,
              onTap: () =>
                  _setChallenges([c.id], !pausedChallenges.contains(c.id)),
            ),
          );
        }
      }
    }

    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Column(
          children: [
            for (var i = 0; i < rows.length; i++) ...[
              if (i > 0)
                Divider(
                  height: 1,
                  thickness: 0.5,
                  color: theme.colorScheme.outlineVariant,
                ),
              rows[i],
            ],
          ],
        ),
      ),
    );
  }

  String _stateLine(
    BuildContext context,
    AppLocalizations l, {
    required List<AmalRow> list,
    required List<AmalRow> unlocked,
    required int pausedCount,
    required int lockedCount,
  }) {
    final String base;
    if (pausedCount == 0) {
      base = l.excusedStateNone;
    } else if (list.length == 1) {
      base = l.excusedStateOne(localizedAmalTitle(list.single.title, l));
    } else if (pausedCount == unlocked.length) {
      base = l.excusedStateAll(pausedCount, lnum(context, pausedCount));
    } else {
      base = l.excusedStateSome(
        pausedCount,
        lnum(context, pausedCount),
        lnum(context, unlocked.length),
      );
    }
    if (lockedCount == 0) return base;
    return '$base${l.listSeparator}'
        '${l.excusedAlwaysOn(lockedCount, lnum(context, lockedCount))}';
  }

  String? _noteFor(
    ExcuseReasonRow reason,
    String? category,
    AppLocalizations l,
  ) {
    final builtin = reason.builtin;
    return switch ((builtin, category)) {
      (BuiltinReason.period, 'Quran') => l.excusedNoteQuranPeriod,
      (BuiltinReason.postpartum, 'Quran') => l.excusedNoteQuranPostpartum,
      (BuiltinReason.illness, 'Salah') => l.excusedNoteSalahIllness,
      (BuiltinReason.travel, 'Salah') => l.excusedNoteSalahTravel,
      (BuiltinReason.travel, 'Sunnah') => l.excusedNoteSunnahTravel,
      (BuiltinReason.pregnancy, 'Salah') => l.excusedNoteSalahPregnancy,
      (null, 'Salah') => l.excusedNoteSalahCustom,
      _ => null,
    };
  }
}

class _HeaderRow extends StatelessWidget {
  const _HeaderRow({required this.l});

  final AppLocalizations l;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.labelSmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.8,
    );
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 10, 16, 8),
      child: Row(
        children: [
          Expanded(
            child: Text(l.excusedCategoryHeader.toUpperCase(), style: style),
          ),
          Text(l.excusedPauseHeader.toUpperCase(), style: style),
        ],
      ),
    );
  }
}

class _GroupRow extends StatelessWidget {
  const _GroupRow({
    required this.icon,
    required this.title,
    required this.state,
    required this.value,
    required this.enabled,
    required this.expanded,
    required this.onToggleExpand,
    required this.onChanged,
    this.note,
  });

  final String icon;
  final String title;
  final String state;
  final bool? value;
  final bool enabled;
  final bool expanded;
  final String? note;
  final VoidCallback onToggleExpand;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onToggleExpand,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(8, 6, 8, 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  expanded
                      ? Icons.expand_more_rounded
                      : Icons.chevron_right_rounded,
                  size: 20,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 6),
                Text(icon, style: const TextStyle(fontSize: 20)),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        state,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Checkbox(
                  tristate: true,
                  value: value,
                  onChanged: enabled ? (_) => onChanged() : null,
                ),
              ],
            ),
            if (note != null)
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(56, 2, 12, 4),
                child: Row(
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
                        note!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ItemRow extends StatelessWidget {
  const _ItemRow({
    required this.icon,
    required this.title,
    required this.checked,
    required this.locked,
    required this.onTap,
  });

  final String icon;
  final String title;
  final bool checked;
  final bool locked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dim = theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.7);
    return Material(
      color: theme.colorScheme.surfaceContainerLow,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(64, 2, 8, 2),
          child: Row(
            children: [
              Opacity(
                opacity: locked ? 0.5 : 1,
                child: Text(icon, style: const TextStyle(fontSize: 18)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: locked ? dim : null,
                  ),
                ),
              ),
              SizedBox(
                width: 48,
                height: 44,
                child: locked
                    ? Icon(Icons.lock_rounded, size: 18, color: dim)
                    : Checkbox(value: checked, onChanged: (_) => onTap()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
