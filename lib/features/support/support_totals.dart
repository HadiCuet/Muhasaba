import 'package:flutter/material.dart';

import '../../domain/utils/localized_number.dart';
import '../../l10n/app_localizations.dart';

/// Store-wide totals shown on the support asks, set by hand each release from
/// Firebase (amal_completed minus amal_uncompleted; all-time users). 0 hides it.
const int kTotalAmalsLogged = 17000;
const int kTotalPeople = 1500;

/// Rounds down to two significant digits so "N+" stays true: 253,417 → 250,000.
int roundDownForDisplay(int n) {
  if (n < 100) return n;
  var unit = 1;
  while (n ~/ unit >= 100) {
    unit *= 10;
  }
  return n ~/ unit * unit;
}

enum SupportTotal { amals, people }

/// Alternates day by day between the two totals, skipping one that is unset.
SupportTotal? supportTotalFor(
  DateTime day, {
  int amals = kTotalAmalsLogged,
  int people = kTotalPeople,
}) {
  if (amals <= 0 && people <= 0) return null;
  if (amals <= 0) return SupportTotal.people;
  if (people <= 0) return SupportTotal.amals;
  final dayIndex =
      DateTime.utc(day.year, day.month, day.day).millisecondsSinceEpoch ~/
      Duration.millisecondsPerDay;
  return dayIndex.isEven ? SupportTotal.amals : SupportTotal.people;
}

/// Today's total as a line of copy, or null while neither total is set.
String? supportTotalLine(BuildContext context) {
  final which = supportTotalFor(DateTime.now());
  if (which == null) return null;
  final l = AppLocalizations.of(context);
  final n = roundDownForDisplay(
    which == SupportTotal.amals ? kTotalAmalsLogged : kTotalPeople,
  );
  final text = lnum(context, n);
  return which == SupportTotal.amals
      ? l.supportTotalAmals(n, text)
      : l.supportTotalPeople(n, text);
}

TextStyle? supportTotalStyle(ThemeData theme) => theme.textTheme.bodySmall
    ?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.w600);
