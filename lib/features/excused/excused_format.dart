import 'package:flutter/widgets.dart';

import '../../data/db/database.dart';
import '../../domain/models/excuse.dart';
import '../../domain/utils/localized_number.dart';
import '../../l10n/app_localizations.dart';

String reasonName(ExcuseReasonRow reason, AppLocalizations l) {
  return switch (reason.builtin) {
    BuiltinReason.period => l.excusedReasonPeriod,
    BuiltinReason.postpartum => l.excusedReasonPostpartum,
    BuiltinReason.illness => l.excusedReasonIllness,
    BuiltinReason.travel => l.excusedReasonTravel,
    BuiltinReason.pregnancy => l.excusedReasonPregnancy,
    null => reason.name ?? '',
  };
}

String _locale(BuildContext context) =>
    Localizations.localeOf(context).toString();

String _format(BuildContext context, String skeleton, DateTime day) =>
    localizeDigits(
      context,
      safeDateFormat(skeleton, _locale(context)).format(day),
    );

/// "Mon, Nov 23".
String weekdayDate(BuildContext context, DateTime day) =>
    _format(context, 'MMMEd', day);

/// "Nov 23".
String shortDate(BuildContext context, DateTime day) =>
    _format(context, 'MMMd', day);

/// "November 2026".
String monthYear(BuildContext context, DateTime day) =>
    _format(context, 'yMMMM', day);

/// "Nov 20 – 26", "Sep 26 – Oct 2", "20 – 26 Nov".
String dayRange(BuildContext context, DateTime start, DateTime end) {
  if (start == end) return shortDate(context, start);
  if (start.year != end.year) {
    return '${_format(context, 'yMMMd', start)} – '
        '${_format(context, 'yMMMd', end)}';
  }
  if (start.month == end.month) {
    final pattern = safeDateFormat('MMMd', _locale(context)).pattern ?? '';
    final firstDay = _format(context, 'd', start);
    final lastDay = _format(context, 'd', end);
    if (pattern.startsWith('MMM')) {
      return '${shortDate(context, start)} – $lastDay';
    }
    if (pattern.trimRight().endsWith('MMM') ||
        pattern.trimRight().endsWith('MMM.')) {
      return '$firstDay – ${shortDate(context, end)}';
    }
  }
  return '${shortDate(context, start)} – ${shortDate(context, end)}';
}

/// The range of [span] as of [today]: "Nov 20 – 26" or "Nov 20 – now".
String spanRange(
  BuildContext context,
  ExcusedSpanRow span,
  DateTime today,
  AppLocalizations l,
) {
  final last = span.lastDay;
  if (last == null) return l.excusedRangeNow(shortDate(context, span.firstDay));
  return dayRange(context, span.firstDay, last);
}

/// "Fajr, Dhuhr and Asr".
String joinNames(List<String> names, AppLocalizations l) {
  if (names.isEmpty) return '';
  if (names.length == 1) return names.single;
  return l.excusedListAnd(
    names.take(names.length - 1).join(l.excusedListSeparator),
    names.last,
  );
}

String amalsPauseText(BuildContext context, int n, AppLocalizations l) =>
    l.excusedAmalsPause(n, lnum(context, n));
