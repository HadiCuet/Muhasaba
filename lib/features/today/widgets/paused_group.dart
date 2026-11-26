import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../data/db/database.dart';
import '../../../domain/services/today_builder.dart';
import '../../../domain/utils/localized_category.dart';
import '../../../domain/utils/localized_number.dart';
import '../../../l10n/app_localizations.dart';
import '../../excused/excused_providers.dart';
import 'dashed_border.dart';

/// The paused amals at the bottom of a day's list: folded into one line of
/// counts per category, or expanded into their rows. Not part of reordering.
class PausedGroup extends ConsumerWidget {
  const PausedGroup({
    super.key,
    required this.rows,
    required this.rowBuilder,
    this.todayOnly = false,
  });

  final List<TodayRow> rows;
  final Widget Function(TodayRow row) rowBuilder;

  /// The stretch ended partway through today; these stay paused for today.
  final bool todayOnly;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final expanded = ref.watch(pausedGroupExpandedProvider);
    final categories = ref.watch(categoriesProvider).value ?? <CategoryRow>[];
    final counted = rows.where((r) => r.isCounted).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(4, 12, 4, 6),
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: l.excusedPausedGroup,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextSpan(
                  text:
                      '  ${lnum(context, rows.length)}'
                      '${counted > 0 ? '${l.listSeparator}${l.excusedCounted(counted, lnum(context, counted))}' : ''}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (todayOnly)
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(4, 0, 4, 8),
            child: Text(
              l.excusedTodayOnly,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        if (!expanded)
          _Folded(
            rows: rows,
            categories: categories,
            onTap: () =>
                ref.read(pausedGroupExpandedProvider.notifier).toggle(),
          )
        else ...[
          for (final row in rows)
            Padding(
              key: ValueKey('paused-${row.amal.id}'),
              padding: const EdgeInsets.only(bottom: 8),
              child: rowBuilder(row),
            ),
          Center(
            child: TextButton.icon(
              onPressed: () =>
                  ref.read(pausedGroupExpandedProvider.notifier).toggle(),
              iconAlignment: IconAlignment.end,
              icon: const Icon(Icons.expand_less_rounded),
              label: Text(l.excusedShowLess),
            ),
          ),
        ],
      ],
    );
  }
}

class _Folded extends StatelessWidget {
  const _Folded({
    required this.rows,
    required this.categories,
    required this.onTap,
  });

  final List<TodayRow> rows;
  final List<CategoryRow> categories;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final groups = TodayBuilder.groupRows(rows, categories);
    final icons = {for (final c in categories) c.name: c.icon};
    return Semantics(
      button: true,
      expanded: false,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          decoration: ShapeDecoration(
            shape: DashedBorder(
              color: theme.colorScheme.outline,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 8, 12),
          child: Row(
            children: [
              CircleAvatar(
                radius: 11,
                backgroundColor: theme.colorScheme.onSurfaceVariant,
                child: Icon(
                  Icons.pause_rounded,
                  size: 14,
                  color: theme.colorScheme.surface,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Wrap(
                  spacing: 12,
                  runSpacing: 4,
                  children: [
                    for (final g in groups)
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text:
                                  '${g.categoryName == null ? '📁' : (icons[g.categoryName] ?? '📁')} '
                                  '${g.categoryName == null ? l.categoryOther : localizedCategoryName(g.categoryName!, l)} ',
                            ),
                            TextSpan(
                              text: lnum(context, g.rows.length),
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
              ),
              Icon(
                Icons.expand_more_rounded,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
