import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/db/database.dart';
import '../../../domain/models/amal_goal.dart';
import '../../../domain/models/frequency.dart';
import '../../../domain/services/today_builder.dart';
import '../../../domain/utils/localized_amal_title.dart';
import '../../../domain/utils/localized_number.dart';
import '../../../domain/utils/localized_option_label.dart';
import '../../../app/providers.dart';
import '../../../app/widgets/option_chip_row.dart';
import '../../../app/widgets/stepper_field.dart';
import 'dashed_border.dart';

/// Single amal row rendered as a tappable card.
///
/// Gesture mapping:
///   - **Tap** anywhere → toggle completion (target=1: 0↔1, target>1: 0↔target,
///     no goal: 0↔1)
///   - **Double-tap** → navigate to edit form
///   - **Long press** → reserved for drag-to-reorder in the Today lists
///   - **Swipe left** → handled by the parent via `Dismissible`
///
/// Visual feedback:
///   - Card background tints progressively from surface → primaryContainer
///     based on `progress / target`. For target=1 and for an amal with no
///     goal it's all-or-nothing; for count-based amal the tint deepens with
///     each increment.
///   - Notes expand inline (no popup dialog).
class AmalRowTile extends ConsumerStatefulWidget {
  const AmalRowTile({
    super.key,
    required this.row,
    required this.onProgressChanged,
    required this.onRemove,
    required this.onEdit,
    required this.onNoteChanged,
    required this.onChoiceChanged,
    this.streak,
    this.stepperKey,
    this.onCount,
    this.onEndExcused,
    this.pastDay = false,
  });

  final TodayRow row;

  /// Called with the new progress value (already clamped to [0, target], or
  /// ≥ 0 when there is no goal).
  final ValueChanged<int> onProgressChanged;

  /// Triggered by swipe-to-delete. Parent should show the remove sheet.
  final VoidCallback onRemove;

  /// Triggered by double-tap. Parent should navigate to edit.
  final VoidCallback onEdit;

  /// Called when the user saves or clears a note for this completion.
  final ValueChanged<String?> onNoteChanged;

  /// Called with the chosen option item id, or `null` when it is cleared.
  final ValueChanged<int?> onChoiceChanged;

  /// Current streak for this amal. Shown as a badge when >= 2.
  final int? streak;

  /// Tutorial anchor for the count stepper. Non-null on exactly one row.
  final Key? stepperKey;

  /// Counts a paused amal from its "Count it" panel, with the option picked
  /// when it needs one.
  final ValueChanged<int?>? onCount;

  /// The panel's "End excused days" link; hidden when null.
  final VoidCallback? onEndExcused;

  /// A date other than today (Insights › Daily): the panel asks about "this
  /// day".
  final bool pastDay;

  @override
  ConsumerState<AmalRowTile> createState() => _AmalRowTileState();
}

class _AmalRowTileState extends ConsumerState<AmalRowTile> {
  bool _noteExpanded = false;
  bool _countOpen = false;
  late TextEditingController _noteController;

  @override
  void initState() {
    super.initState();
    _noteController = TextEditingController(text: widget.row.note ?? '');
  }

  @override
  void didUpdateWidget(AmalRowTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!widget.row.isPausedIdle) _countOpen = false;
    // Sync controller when note changes externally and we're not editing.
    if (!_noteExpanded && widget.row.note != oldWidget.row.note) {
      _noteController.text = widget.row.note ?? '';
    }
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------------------------
  // Actions
  // ---------------------------------------------------------------------------

  void _toggleCompletion() {
    final amal = widget.row.amal;
    if (amal.optionSetId != null &&
        amal.requireChoice &&
        widget.row.optionItemId == null &&
        !widget.row.isCompleted) {
      return;
    }
    final row = widget.row;
    final wasDone = row.isCompleted;
    final newProgress = wasDone
        ? 0
        : (row.amal.isOpenEnded ? 1 : row.amal.target);
    if (!wasDone) {
      HapticFeedback.mediumImpact();
    } else {
      HapticFeedback.selectionClick();
    }
    widget.onProgressChanged(newProgress);
  }

  void _handleStepperProgress(int newProgress) {
    final row = widget.row;
    final wasDone = row.isCompleted;
    final willBeDone = row.amal.meets(newProgress);
    if (!wasDone && willBeDone) {
      HapticFeedback.mediumImpact();
    } else {
      HapticFeedback.selectionClick();
    }
    widget.onProgressChanged(newProgress);
  }

  void _pausedHint() {
    final l = AppLocalizations.of(context);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            widget.row.isPausedIdle
                ? l.excusedRowHint
                : l.excusedRowHintPartial,
          ),
        ),
      );
  }

  void _count([int? itemId]) {
    HapticFeedback.mediumImpact();
    setState(() => _countOpen = false);
    widget.onCount?.call(itemId);
  }

  void _expandNote() {
    if (!mounted) return;
    _noteController.text = widget.row.note ?? '';
    setState(() => _noteExpanded = true);
  }

  void _collapseNote() {
    setState(() => _noteExpanded = false);
  }

  void _saveNote() {
    final text = _noteController.text.trim();
    widget.onNoteChanged(text.isEmpty ? null : text);
    _collapseNote();
  }

  void _clearNote() {
    widget.onNoteChanged(null);
    _collapseNote();
  }

  Widget _noteToggle(ThemeData theme) {
    final hasNote = widget.row.note != null && widget.row.note!.isNotEmpty;
    return InkResponse(
      onTap: _noteExpanded ? _collapseNote : _expandNote,
      radius: 24,
      containedInkWell: true,
      child: SizedBox(
        width: 48,
        height: 48,
        child: Icon(
          _noteExpanded
              ? Icons.expand_less
              : (hasNote ? Icons.sticky_note_2 : Icons.sticky_note_2_outlined),
          size: 18,
          color: _noteExpanded || hasNote
              ? theme.colorScheme.primary
              : theme.colorScheme.outlineVariant,
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final row = widget.row;
    final amal = row.amal;
    final theme = Theme.of(context);
    final isDone = row.isCompleted;
    final pausedIdle = row.isPausedIdle;
    final pausedLook = row.paused && !isDone;

    // Progressive tint: lerp surface → primaryContainer by progress ratio.
    final progress01 = row.fraction;
    final cardColor = Color.lerp(
      theme.colorScheme.surface,
      theme.colorScheme.primaryContainer,
      progress01,
    )!;
    final borderColor = Color.lerp(
      theme.colorScheme.outlineVariant,
      theme.colorScheme.primary.withValues(alpha: 0.4),
      progress01,
    )!;

    final l = AppLocalizations.of(context);
    final title = localizedAmalTitle(amal.title, l);
    var semanticsLabel = amal.isOpenEnded
        ? '$title, ${l.progressOpen(lnum(context, row.progress))}'
        : amal.isSimple
        ? '$title, ${isDone ? l.completed : l.notCompleted}'
        : '$title, ${l.progressOf(lnum(context, row.progress), lnum(context, amal.target))}';
    if (pausedIdle) {
      semanticsLabel = '$title, ${l.excusedPausedGroup}';
    } else if (pausedLook) {
      semanticsLabel = '$semanticsLabel, ${l.excusedPausedGroup}';
    }
    if (row.isCounted) {
      semanticsLabel = '$semanticsLabel, ${l.excusedCountedTag}';
    }
    if (row.optionItemId != null) {
      final items =
          ref.watch(optionSetItemsProvider).value ?? const <OptionSetItemRow>[];
      final chosen = items.where((i) => i.id == row.optionItemId).firstOrNull;
      if (chosen != null) {
        semanticsLabel =
            '$semanticsLabel, ${localizedOptionLabel(chosen.seedKey, chosen.label, l)}';
      }
    }

    return Dismissible(
      key: ValueKey('amal-${amal.id}'),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) async {
        widget.onRemove();
        return false; // The remove sheet handles the actual removal.
      },
      background: const SizedBox.shrink(),
      secondaryBackground: Container(
        alignment: AlignmentDirectional.centerEnd,
        padding: const EdgeInsetsDirectional.only(end: 20),
        decoration: BoxDecoration(
          color: theme.colorScheme.errorContainer,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          Icons.delete_outline,
          color: theme.colorScheme.onErrorContainer,
        ),
      ),
      child: Semantics(
        label: semanticsLabel,
        button: true,
        child: Card(
          color: pausedIdle ? theme.colorScheme.surface : cardColor,
          shape: pausedLook
              ? DashedBorder(
                  color: theme.colorScheme.outline,
                  borderRadius: BorderRadius.circular(12),
                )
              : RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: borderColor),
                ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Main tappable row.
              InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: pausedLook ? _pausedHint : _toggleCompletion,
                onDoubleTap: widget.onEdit,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  child: Row(
                    children: [
                      // Leading amal icon (emoji) — always present since v4.
                      Opacity(
                        opacity: pausedIdle ? 0.5 : 1,
                        child: Text(
                          amal.icon,
                          style: const TextStyle(fontSize: 22),
                        ),
                      ),
                      const SizedBox(width: 10),

                      // Title + optional note preview + streak badge.
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    title,
                                    style: theme.textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      // No strikethrough — just dim when done.
                                      color: pausedIdle
                                          ? theme.colorScheme.onSurfaceVariant
                                                .withValues(alpha: 0.7)
                                          : isDone
                                          ? theme.colorScheme.onSurfaceVariant
                                          : theme.colorScheme.onSurface,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                if (widget.streak != null &&
                                    widget.streak! >= 2) ...[
                                  const SizedBox(width: 8),
                                  _StreakBadge(
                                    streak: widget.streak!,
                                    row: row,
                                    paused: pausedLook,
                                  ),
                                ],
                              ],
                            ),
                            if (row.isCounted)
                              Padding(
                                padding: const EdgeInsets.only(top: 3),
                                child: _CountedTag(label: l.excusedCountedTag),
                              ),
                            // Note preview (collapsed).
                            if (!_noteExpanded &&
                                row.note != null &&
                                row.note!.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 2),
                                child: GestureDetector(
                                  onTap: _expandNote,
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.sticky_note_2_outlined,
                                        size: 14,
                                        color: theme.colorScheme.primary,
                                      ),
                                      const SizedBox(width: 4),
                                      Flexible(
                                        child: Text(
                                          row.note!,
                                          style: theme.textTheme.bodySmall
                                              ?.copyWith(
                                                color: theme
                                                    .colorScheme
                                                    .onSurfaceVariant,
                                                fontStyle: FontStyle.italic,
                                              ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            if (amal.optionSetId != null &&
                                amal.requireChoice &&
                                row.optionItemId == null &&
                                !isDone &&
                                !pausedIdle)
                              Text(
                                l.choiceNeeded,
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: theme.colorScheme.tertiary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            // Reminder (shown only when no note preview).
                            if (!_noteExpanded &&
                                (row.note == null || row.note!.isEmpty) &&
                                amal.reminderTime != null)
                              Padding(
                                padding: const EdgeInsets.only(top: 2),
                                child: Text(
                                  l.reminderTime(amal.reminderTime!),
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),

                      // Trailing controls.
                      if (pausedIdle) ...[
                        ExcludeSemantics(child: _noteToggle(theme)),
                        _DidItButton(
                          label: l.excusedDidIt,
                          pressed: _countOpen,
                          onPressed: () =>
                              setState(() => _countOpen = !_countOpen),
                        ),
                      ] else if (!amal.isSimple) ...[
                        // Note toggle for amals whose amount is stepped.
                        ExcludeSemantics(child: _noteToggle(theme)),
                        ExcludeSemantics(
                          child: StepperField(
                            key: widget.stepperKey,
                            value: row.progress,
                            step: 1,
                            max: amal.isOpenEnded ? null : amal.target,
                            label: amal.isOpenEnded
                                ? lnum(context, row.progress)
                                : '${lnum(context, row.progress)}/${lnum(context, amal.target)}',
                            onChanged: _handleStepperProgress,
                          ),
                        ),
                      ] else ...[
                        // Note toggle + trailing check circle for target=1.
                        ExcludeSemantics(child: _noteToggle(theme)),
                        ExcludeSemantics(
                          child: InkResponse(
                            onTap: _toggleCompletion,
                            radius: 24,
                            containedInkWell: true,
                            child: SizedBox(
                              width: 48,
                              height: 48,
                              child: Icon(
                                isDone
                                    ? Icons.check_circle
                                    : Icons.radio_button_unchecked,
                                color: isDone
                                    ? theme.colorScheme.primary
                                    : theme.colorScheme.onSurfaceVariant,
                                size: 28,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),

              if (amal.optionSetId != null && !pausedIdle)
                OptionChipRow(
                  setId: amal.optionSetId!,
                  selectedItemId: row.optionItemId,
                  onChanged: widget.onChoiceChanged,
                ),

              AnimatedSize(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                child: _countOpen
                    ? _buildCountPanel(theme)
                    : const SizedBox.shrink(),
              ),

              // Inline note section (expandable).
              AnimatedSize(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                child: _noteExpanded
                    ? _buildNoteSection(theme)
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCountPanel(ThemeData theme) {
    final l = AppLocalizations.of(context);
    final amal = widget.row.amal;
    final needsChoice = amal.optionSetId != null && amal.requireChoice;
    final muted = theme.colorScheme.onSurfaceVariant;
    return Container(
      width: double.infinity,
      color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.6),
      padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 12, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.pastDay ? l.excusedCountItDay : l.excusedCountItToday,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 6),
            child: Text(
              l.excusedCountItBody,
              style: theme.textTheme.bodySmall?.copyWith(color: muted),
            ),
          ),
          if (needsChoice) ...[
            const SizedBox(height: 10),
            OptionChipRow(
              setId: amal.optionSetId!,
              selectedItemId: null,
              onChanged: (itemId) {
                if (itemId != null) _count(itemId);
              },
            ),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(
                onPressed: () => setState(() => _countOpen = false),
                child: Text(l.cancel),
              ),
            ),
          ] else
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => setState(() => _countOpen = false),
                  child: Text(l.cancel),
                ),
                const SizedBox(width: 4),
                FilledButton.tonal(
                  onPressed: () => _count(),
                  child: Text(l.excusedCountIt),
                ),
              ],
            ),
          if (widget.onEndExcused != null) ...[
            Divider(height: 12, color: theme.colorScheme.outlineVariant),
            Padding(
              padding: const EdgeInsetsDirectional.only(bottom: 2),
              child: Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    '${l.excusedNoLongerExcused} ',
                    style: theme.textTheme.bodySmall?.copyWith(color: muted),
                  ),
                  InkWell(
                    onTap: () {
                      setState(() => _countOpen = false);
                      widget.onEndExcused!();
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        l.excusedMenuEnd,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w700,
                          decoration: TextDecoration.underline,
                          decorationColor: theme.colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildNoteSection(ThemeData theme) {
    final l = AppLocalizations.of(context);
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.noteLabel,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: _noteController,
            autofocus: true,
            maxLines: 2,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              hintText: l.noteHint,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 8,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (widget.row.note != null && widget.row.note!.isNotEmpty)
                TextButton(onPressed: _clearNote, child: Text(l.clear)),
              TextButton(onPressed: _collapseNote, child: Text(l.cancel)),
              FilledButton(onPressed: _saveNote, child: Text(l.save)),
            ],
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Streak badge
// ---------------------------------------------------------------------------

class _StreakBadge extends StatelessWidget {
  const _StreakBadge({
    required this.streak,
    required this.row,
    this.paused = false,
  });

  final int streak;
  final TodayRow row;

  /// Paused today: the streak waits, so it shows a pause sign.
  final bool paused;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context);
    final unit = switch (row.amal.frequency) {
      Frequency.daily => l.streakUnitD,
      Frequency.weekly => l.streakUnitW,
      Frequency.monthly => l.streakUnitM,
    };
    final fg = paused
        ? theme.colorScheme.onSurfaceVariant
        : theme.colorScheme.onTertiaryContainer;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
      decoration: BoxDecoration(
        color: paused
            ? theme.colorScheme.surfaceContainerHighest
            : theme.colorScheme.tertiaryContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (paused) ...[
            Icon(Icons.pause_rounded, size: 11, color: fg),
            const SizedBox(width: 2),
          ],
          Text(
            '${lnum(context, streak)}$unit',
            style: theme.textTheme.labelSmall?.copyWith(
              color: fg,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _CountedTag extends StatelessWidget {
  const _CountedTag({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
      decoration: BoxDecoration(
        color: theme.colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: theme.colorScheme.onSecondaryContainer,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _DidItButton extends StatelessWidget {
  const _DidItButton({
    required this.label,
    required this.pressed,
    required this.onPressed,
  });

  final String label;
  final bool pressed;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    const style = ButtonStyle(
      visualDensity: VisualDensity.compact,
      padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 14)),
    );
    return Semantics(
      toggled: pressed,
      child: pressed
          ? FilledButton.tonal(
              style: style,
              onPressed: onPressed,
              child: Text(label),
            )
          : OutlinedButton(
              style: style,
              onPressed: onPressed,
              child: Text(label),
            ),
    );
  }
}
