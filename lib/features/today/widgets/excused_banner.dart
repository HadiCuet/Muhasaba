import 'package:flutter/material.dart';

import '../../../data/db/database.dart';
import '../../../domain/models/excuse.dart';
import '../../../domain/utils/localized_number.dart';
import '../../../l10n/app_localizations.dart';
import '../../excused/excused_format.dart';

/// Shown on Today while a stretch is ongoing. It never says why.
class ExcusedBanner extends StatelessWidget {
  const ExcusedBanner({
    super.key,
    required this.span,
    required this.reason,
    required this.today,
    required this.pausedToday,
    required this.onEnd,
  });

  final ExcusedSpanRow span;
  final ExcuseReasonRow? reason;
  final DateTime today;
  final int pausedToday;
  final VoidCallback onEnd;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final day = span.lengthAsOf(today);
    final parts = [
      span.firstDay == today
          ? l.excusedBannerSinceToday
          : l.excusedBannerSince(weekdayDate(context, span.firstDay)),
      l.excusedPausedToday(pausedToday, lnum(context, pausedToday)),
      if (!(reason?.canPausePrayers ?? false)) l.excusedPrayersStayOn,
    ];
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(12, 10, 10, 10),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: theme.colorScheme.surface,
            child: Icon(Icons.pause_rounded, color: theme.colorScheme.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.excusedBannerTitle(lnum(context, day)),
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  parts.join(l.listSeparator),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              backgroundColor: theme.colorScheme.surface,
              side: BorderSide.none,
            ),
            onPressed: onEnd,
            child: Text(l.excusedEnd),
          ),
        ],
      ),
    );
  }
}
