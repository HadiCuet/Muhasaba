import 'package:flutter/material.dart';

import '../../app/widgets/max_width_body.dart';
import '../../domain/utils/localized_number.dart';
import '../../l10n/app_localizations.dart';

/// "How excused days work": a short intro, then numbered sections.
class ExcusedInfoScreen extends StatelessWidget {
  const ExcusedInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final sections = [
      (Icons.help_outline_rounded, l.excusedInfo1Title, l.excusedInfo1Body),
      (
        Icons.play_circle_outline_rounded,
        l.excusedInfo2Title,
        l.excusedInfo2Body,
      ),
      (
        Icons.pause_circle_outline_rounded,
        l.excusedInfo3Title,
        l.excusedInfo3Body,
      ),
      (
        Icons.check_circle_outline_rounded,
        l.excusedInfo4Title,
        l.excusedInfo4Body,
      ),
      (Icons.stop_circle_outlined, l.excusedInfo5Title, l.excusedInfo5Body),
      (Icons.checklist_rounded, l.excusedInfo6Title, l.excusedInfo6Body),
      (
        Icons.add_circle_outline_rounded,
        l.excusedInfo7Title,
        l.excusedInfo7Body,
      ),
      (Icons.flag_outlined, l.excusedInfo8Title, l.excusedInfo8Body),
      (Icons.history_rounded, l.excusedInfo9Title, l.excusedInfo9Body),
      (Icons.lock_outline_rounded, l.excusedInfo10Title, l.excusedInfo10Body),
      (Icons.menu_book_outlined, l.excusedInfo11Title, l.excusedInfo11Body),
    ];
    return Scaffold(
      appBar: AppBar(title: Text(l.excusedInfoTitle)),
      body: MaxWidthBody(
        child: ListView(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 32),
          children: [
            Container(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 14, 16, 14),
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer.withValues(
                  alpha: 0.7,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: theme.colorScheme.surface,
                    child: Icon(
                      Icons.pause_rounded,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      l.excusedInfoIntro,
                      style: theme.textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            for (var i = 0; i < sections.length; i++) ...[
              if (i > 0) const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(sections[i].$1, color: theme.colorScheme.primary),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${lnum(context, i + 1)}. ${sections[i].$2}',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            sections[i].$3,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
