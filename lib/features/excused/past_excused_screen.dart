import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../app/widgets/max_width_body.dart';
import '../../domain/models/excuse.dart';
import '../../domain/utils/localized_number.dart';
import '../../l10n/app_localizations.dart';
import 'excused_format.dart';
import 'stretch_edit_sheet.dart';

class PastExcusedScreen extends ConsumerWidget {
  const PastExcusedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final data = ref.watch(excuseDataProvider).value;
    final today = ref.watch(currentMuhasabaDateProvider);

    final spans = [...?data?.spans]
      ..sort((a, b) {
        if (a.isOngoing != b.isOngoing) return a.isOngoing ? -1 : 1;
        return b.firstDay.compareTo(a.firstDay);
      });
    final reasons = {for (final r in data?.reasons ?? const []) r.id: r};

    final children = <Widget>[];
    String? month;
    for (final span in spans) {
      final m = monthYear(context, span.firstDay);
      if (m != month) {
        month = m;
        children.add(
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 20, 20, 4),
            child: Text(
              m,
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        );
      }
      final reason = reasons[span.reasonId];
      final length = span.lengthAsOf(today);
      children.add(
        ListTile(
          contentPadding: const EdgeInsetsDirectional.fromSTEB(20, 0, 12, 0),
          leading: Text(
            reason?.icon ?? '',
            style: const TextStyle(fontSize: 24),
          ),
          title: Text(reason == null ? '' : reasonName(reason, l)),
          subtitle: Text(
            span.isPlannedAsOf(today)
                ? l.excusedStartsOn(weekdayDate(context, span.firstDay))
                : '${spanRange(context, span, today, l)}${l.listSeparator}'
                      '${span.isOngoing ? l.excusedDaysSoFar(length, lnum(context, length)) : l.excusedDayCount(length, lnum(context, length))}',
          ),
          trailing: const Icon(Icons.chevron_right_rounded),
          onTap: () => showStretchEditSheet(context, span: span),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l.excusedPast)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showStretchEditSheet(context),
        icon: const Icon(Icons.add_rounded),
        label: Text(l.excusedAddDays),
      ),
      body: MaxWidthBody(
        child: data == null
            ? const Center(child: CircularProgressIndicator())
            : spans.isEmpty
            ? Center(
                child: Text(
                  l.excusedPastEmpty,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              )
            : ListView(
                padding: const EdgeInsets.only(bottom: 96),
                children: children,
              ),
      ),
    );
  }
}
