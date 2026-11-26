import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../data/db/database.dart';
import '../../domain/models/excuse.dart';
import '../../domain/services/excuse_rules.dart';
import '../../domain/services/excused_days.dart';
import '../../l10n/app_localizations.dart';
import 'excused_format.dart';
import 'excused_providers.dart';
import 'excused_sheet.dart';

/// The reasons that pause an item: the stored ones when it exists
/// ([existingId]), our suggestions for [title] and [category] when it is new.
Set<int> initialPauseReasons(
  ExcuseData data, {
  required bool challenge,
  required int? existingId,
  required String title,
  required String? category,
}) {
  final live = liveReasons(data);
  if (existingId != null) {
    final lists = challenge ? data.challengePauses : data.amalPauses;
    return {
      for (final r in live)
        if (lists[r.id]?.contains(existingId) ?? false) r.id,
    };
  }
  return {
    for (final r in live)
      if (challenge
          ? isSuggestedChallengeTitle(r.builtin, title, category)
          : isSuggestedAmalTitle(r.builtin, title, category))
        r.id,
  };
}

/// "Pauses when excused" on the amal and challenge forms. Saves with the
/// item, not as it changes.
class PausesWhenExcusedRow extends ConsumerWidget {
  const PausesWhenExcusedRow({
    super.key,
    required this.selected,
    required this.onChanged,
    this.amalTitle,
  });

  final Set<int> selected;
  final ValueChanged<Set<int>> onChanged;

  /// The amal's stored title; the five daily prayers lock every reason that
  /// can't pause them. Null on the challenge form, which has no locks.
  final String? amalTitle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final data = ref.watch(excuseDataProvider).value;
    final reasons = data == null
        ? const <ExcuseReasonRow>[]
        : liveReasons(data);
    final names = [
      for (final r in reasons)
        if (selected.contains(r.id) && !_locked(r)) reasonName(r, l),
    ];
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.pause_circle_outline_rounded),
      title: Text(l.excusedPausesWhen),
      subtitle: Text(
        names.isEmpty ? l.excusedNever : names.join(l.excusedListSeparator),
      ),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: data == null
          ? null
          : () async {
              final picked = await showExcusedSheet<Set<int>>(
                context,
                builder: (_) => _ReasonsSheet(
                  reasons: reasons,
                  selected: selected,
                  locked: _locked,
                ),
              );
              if (picked != null) onChanged(picked);
            },
    );
  }

  bool _locked(ExcuseReasonRow r) =>
      amalTitle != null && isPrayerLocked(amalTitle!, r);
}

class _ReasonsSheet extends StatefulWidget {
  const _ReasonsSheet({
    required this.reasons,
    required this.selected,
    required this.locked,
  });

  final List<ExcuseReasonRow> reasons;
  final Set<int> selected;
  final bool Function(ExcuseReasonRow) locked;

  @override
  State<_ReasonsSheet> createState() => _ReasonsSheetState();
}

class _ReasonsSheetState extends State<_ReasonsSheet> {
  late final _picked = {...widget.selected};

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsetsDirectional.fromSTEB(8, 0, 8, 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(12, 0, 0, 4),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    l.excusedPausesWhen,
                    style: theme.textTheme.titleLarge,
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(_picked),
                  child: Text(l.excusedDone),
                ),
              ],
            ),
          ),
          for (final r in widget.reasons)
            widget.locked(r)
                ? ListTile(
                    textColor: theme.disabledColor,
                    leading: Opacity(
                      opacity: 0.5,
                      child: Text(r.icon, style: const TextStyle(fontSize: 22)),
                    ),
                    title: Text(reasonName(r, l)),
                    trailing: Padding(
                      padding: const EdgeInsetsDirectional.only(end: 12),
                      child: Icon(
                        Icons.lock_rounded,
                        size: 18,
                        color: theme.disabledColor,
                      ),
                    ),
                    onTap: () => ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(content: Text(l.excusedLockedSnack)),
                      ),
                  )
                : CheckboxListTile(
                    secondary: Text(
                      r.icon,
                      style: const TextStyle(fontSize: 22),
                    ),
                    title: Text(reasonName(r, l)),
                    value: _picked.contains(r.id),
                    onChanged: (on) => setState(
                      () =>
                          on == true ? _picked.add(r.id) : _picked.remove(r.id),
                    ),
                  ),
        ],
      ),
    );
  }
}
