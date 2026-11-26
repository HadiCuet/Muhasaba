import 'package:flutter/material.dart';

import '../../data/db/database.dart';
import '../../domain/utils/localized_amal_title.dart';
import '../../l10n/app_localizations.dart';
import 'excused_format.dart';

enum EndDayKind { today, yesterday, earlier }

EndDayKind endDayKind(DateTime day, DateTime today) {
  final back = today.difference(day).inDays;
  return back <= 0
      ? EndDayKind.today
      : back == 1
      ? EndDayKind.yesterday
      : EndDayKind.earlier;
}

/// "Which of ‹that day›'s were excused?" with a chip per candidate amal and
/// a box spelling out what each choice means. Nothing is ticked unless the
/// caller says so.
class LastDayChoices extends StatelessWidget {
  const LastDayChoices({
    super.key,
    required this.candidates,
    required this.ticked,
    required this.onChanged,
    required this.day,
    required this.today,
    this.showClosing = true,
  });

  final List<AmalRow> candidates;
  final Set<int> ticked;
  final ValueChanged<Set<int>> onChanged;
  final DateTime day;
  final DateTime today;

  /// The closing line about the days after ("Today counts as a normal day.").
  final bool showClosing;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final kind = endDayKind(day, today);
    final date = weekdayDate(context, day);
    final chosen = [
      for (final a in candidates)
        if (ticked.contains(a.id)) a,
    ];
    final rest = [
      for (final a in candidates)
        if (!ticked.contains(a.id)) a,
    ];
    String names(List<AmalRow> list) =>
        joinNames([for (final a in list) localizedAmalTitle(a.title, l)], l);

    final lines = <(IconData, String?, String)>[];
    if (chosen.isEmpty) {
      lines.add((
        Icons.check_rounded,
        null,
        switch (kind) {
          EndDayKind.today => l.excusedAllCountToday,
          EndDayKind.yesterday => l.excusedAllCountYesterday,
          EndDayKind.earlier => l.excusedAllCountOn(date),
        },
      ));
    } else if (rest.isEmpty) {
      lines.add((
        Icons.pause_rounded,
        null,
        switch (kind) {
          EndDayKind.today => l.excusedNothingMissedToday,
          EndDayKind.yesterday => l.excusedNothingMissedYesterday,
          EndDayKind.earlier => l.excusedNothingMissedOn(date),
        },
      ));
    } else {
      lines.add((Icons.pause_rounded, l.excusedWontCount, names(chosen)));
      lines.add((
        Icons.check_rounded,
        switch (kind) {
          EndDayKind.today => l.excusedCountToday,
          EndDayKind.yesterday => l.excusedCountYesterday,
          EndDayKind.earlier => l.excusedCountOn(date),
        },
        names(rest),
      ));
    }
    if (showClosing && kind != EndDayKind.today) {
      lines.add((
        Icons.check_rounded,
        null,
        kind == EndDayKind.yesterday
            ? l.excusedTodayNormal
            : l.excusedDaysAfterNormal,
      ));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (candidates.isNotEmpty) ...[
          Text(switch (kind) {
            EndDayKind.today => l.excusedWhichToday,
            EndDayKind.yesterday => l.excusedWhichYesterday,
            EndDayKind.earlier => l.excusedWhichOn(date),
          }, style: theme.textTheme.labelLarge),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final a in candidates)
                FilterChip(
                  showCheckmark: true,
                  label: Text(localizedAmalTitle(a.title, l)),
                  selected: ticked.contains(a.id),
                  onSelected: (on) => onChanged(
                    on ? {...ticked, a.id} : ({...ticked}..remove(a.id)),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
        ],
        Container(
          width: double.infinity,
          padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 14, 12),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerHighest.withValues(
              alpha: 0.6,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (icon, label, text) in lines)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsetsDirectional.only(top: 1),
                        child: Icon(
                          icon,
                          size: 16,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text.rich(
                          TextSpan(
                            children: [
                              if (label != null)
                                TextSpan(
                                  text: '$label ',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              TextSpan(
                                text: text,
                                style: label == null
                                    ? const TextStyle(
                                        fontWeight: FontWeight.w600,
                                      )
                                    : null,
                              ),
                            ],
                          ),
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
