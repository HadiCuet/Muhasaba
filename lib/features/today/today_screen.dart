import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/providers.dart';
import '../../app/widgets/max_width_body.dart';
import '../../app/widgets/reorder_proxy_decorator.dart';
import '../../data/db/database.dart';
import '../../domain/models/amal_goal.dart';
import '../../domain/services/today_builder.dart';
import '../../domain/utils/localized_amal_title.dart';
import '../../domain/utils/localized_category.dart';
import '../../domain/utils/localized_number.dart';
import '../excused/end_sheet.dart';
import '../excused/start_sheet.dart';
import '../excused/stretch_edit_sheet.dart';
import '../library/amal_library_screen.dart';
import '../stats/stats_providers.dart';
import '../support/support_prompt.dart';
import '../support/support_today_card.dart';
import '../tutorial/tutorial_anchors.dart';
import 'completion_actions.dart';
import 'widgets/amal_row.dart';
import 'widgets/excused_banner.dart';
import 'widgets/paused_group.dart';
import 'widgets/remove_sheet.dart';

class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final date = ref.watch(currentMuhasabaDateProvider);
    final rowsAsync = ref.watch(todayRowsProvider(date));
    final streaksAsync = ref.watch(currentStreaksProvider);
    final streaks = streaksAsync.value ?? const {};
    final settingsAsync = ref.watch(settingsProvider);
    final viewMode = settingsAsync.value?.todayViewMode ?? 'grouped';
    final excused = ref.watch(excusedDaysProvider).value;
    final ongoing = excused?.ongoing;
    final supportDue = ref.watch(supportCardDueProvider(date)).value ?? false;

    final l = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          localizeDigits(
            context,
            safeDateFormat('EEEE, MMM d', locale).format(date.toLocal()),
          ),
        ),
        actions: [
          IconButton(
            key: tutorialLibraryKey,
            icon: const Icon(Icons.menu_book_outlined),
            tooltip: l.libraryTitle,
            onPressed: () => openAmalLibrary(context, source: 'app_bar'),
          ),
          IconButton(
            key: tutorialViewToggleKey,
            icon: Icon(
              viewMode == 'grouped'
                  ? Icons.view_list_rounded
                  : Icons.workspaces_outlined,
            ),
            tooltip: viewMode == 'flat' ? l.groupByCategory : l.flatList,
            onPressed: () {
              final next = viewMode == 'flat' ? 'grouped' : 'flat';
              ref.read(settingsRepositoryProvider).setTodayViewMode(next);
              FirebaseAnalytics.instance.logEvent(
                name: 'today_view_mode_changed',
                parameters: {'mode': next},
              );
            },
          ),
          _ExcusedMenu(excused: ongoing != null, planned: excused?.planned),
        ],
      ),
      body: MaxWidthBody(
        child: rowsAsync.when(
          skipLoadingOnReload: true,
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text(l.errorGeneric(e.toString()))),
          data: (all) {
            final rows = [
              for (final r in all)
                if (!r.paused) r,
            ];
            final paused = [
              for (final r in all)
                if (r.paused) r,
            ];
            final header = ongoing == null
                ? null
                : Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: ExcusedBanner(
                      span: ongoing,
                      reason: excused!.reason(ongoing.reasonId),
                      today: date,
                      pausedToday: paused.where((r) => !r.isCounted).length,
                      onEnd: () => showEndSheet(context),
                    ),
                  );
            final footer = paused.isEmpty
                ? null
                : PausedGroup(
                    rows: paused,
                    todayOnly: ongoing == null,
                    rowBuilder: (row) => _pausedTile(
                      context,
                      ref,
                      row,
                      date,
                      streaks,
                      endable: ongoing != null,
                    ),
                  );
            if (all.isEmpty && header == null) {
              return const _EmptyState();
            }
            final supportCard =
                supportDue &&
                ongoing == null &&
                rows.isNotEmpty &&
                rows.every((r) => r.isCompleted);
            if (viewMode == 'grouped') {
              return _GroupedView(
                rows: rows,
                date: date,
                streaks: streaks,
                header: header,
                footer: footer,
                supportCard: supportCard,
              );
            }
            return _FlatView(
              rows: rows,
              date: date,
              streaks: streaks,
              header: header,
              footer: footer,
              supportCard: supportCard,
            );
          },
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Flat view with drag-to-reorder
// ---------------------------------------------------------------------------

/// Merges an upstream rows list into a possibly locally-reordered one. When the
/// set of amal ids is unchanged (e.g. just after an optimistic drag-reorder, or
/// a completion toggle), the local order is preserved and only row content is
/// refreshed; otherwise the upstream list is adopted (an item was added,
/// removed, or hidden).
List<TodayRow> _reconcileOrder(List<TodayRow> local, List<TodayRow> incoming) {
  final byId = {for (final r in incoming) r.amal.id: r};
  if (local.length == byId.length &&
      local.every((r) => byId.containsKey(r.amal.id))) {
    return [for (final r in local) byId[r.amal.id]!];
  }
  return List<TodayRow>.of(incoming);
}

Widget _stacked(Widget? above, Widget below) => above == null
    ? below
    : Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [above, below],
      );

class _FlatView extends ConsumerStatefulWidget {
  const _FlatView({
    required this.rows,
    required this.date,
    required this.streaks,
    this.header,
    this.footer,
    this.supportCard = false,
  });

  final List<TodayRow> rows;
  final DateTime date;
  final Map<int, int> streaks;
  final Widget? header;
  final Widget? footer;
  final bool supportCard;

  @override
  ConsumerState<_FlatView> createState() => _FlatViewState();
}

class _FlatViewState extends ConsumerState<_FlatView>
    with SupportCardPlacement<_FlatView> {
  // Local copy so a drag-reorder updates the list synchronously (smooth drop);
  // the DB write flows back through the stream and is reconciled in place.
  late List<TodayRow> _rows;

  @override
  bool get showsSupportCard => widget.supportCard;

  @override
  void initState() {
    super.initState();
    _rows = List<TodayRow>.of(widget.rows);
    placeSupportCard();
  }

  @override
  void didUpdateWidget(_FlatView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.rows, widget.rows)) {
      _rows = _reconcileOrder(_rows, widget.rows);
    }
    placeSupportCard();
  }

  @override
  Widget build(BuildContext context) {
    final anchors = _tutorialAnchorIds(_rows);
    final slot = supportSlot;
    final card = slot == null
        ? null
        : SupportTodayCard(date: widget.date, slot: slot);
    return ReorderableListView.builder(
      scrollController: supportScroll,
      padding: const EdgeInsets.fromLTRB(12, 8, 12, kTodayListBottomSpacer),
      header: slot == SupportCardSlot.top
          ? _stacked(widget.header, card!)
          : widget.header,
      footer: slot == SupportCardSlot.end
          ? _stacked(widget.footer, card!)
          : widget.footer,
      itemCount: _rows.length,
      proxyDecorator: reorderProxyDecorator,
      onReorder: _reorder,
      itemBuilder: (context, i) {
        final row = _rows[i];
        return Padding(
          key: ValueKey(row.amal.id),
          padding: const EdgeInsets.only(bottom: 8),
          child: _buildTile(row, anchors),
        );
      },
    );
  }

  Widget _buildTile(TodayRow row, ({int? firstId, int? stepperId}) anchors) {
    return AmalRowTile(
      key: row.amal.id == anchors.firstId ? tutorialFirstRowKey : null,
      stepperKey: row.amal.id == anchors.stepperId ? tutorialStepperKey : null,
      row: row,
      streak: widget.streaks[row.amal.id],
      onProgressChanged: (progress) =>
          _setProgress(context, ref, row, widget.date, progress),
      onRemove: () => _openRemoveSheet(context, row, widget.date),
      onEdit: () => context.push('/amal/${row.amal.id}'),
      onNoteChanged: (note) => _setNote(ref, row, widget.date, note),
      onChoiceChanged: (itemId) => setChoice(ref, row, widget.date, itemId),
    );
  }

  void _reorder(int oldIndex, int newIndex) {
    if (oldIndex < newIndex) newIndex -= 1;
    setState(() {
      final item = _rows.removeAt(oldIndex);
      _rows.insert(newIndex, item);
    });

    _saveOrder(ref, _rows);

    FirebaseAnalytics.instance.logEvent(
      name: 'amal_reordered',
      parameters: {'item_count': _rows.length, 'mode': 'flat'},
    );
  }
}

// ---------------------------------------------------------------------------
// Grouped view with category headers
// ---------------------------------------------------------------------------

class _GroupedView extends ConsumerStatefulWidget {
  const _GroupedView({
    required this.rows,
    required this.date,
    required this.streaks,
    this.header,
    this.footer,
    this.supportCard = false,
  });

  final List<TodayRow> rows;
  final DateTime date;
  final Map<int, int> streaks;
  final Widget? header;
  final Widget? footer;
  final bool supportCard;

  @override
  ConsumerState<_GroupedView> createState() => _GroupedViewState();
}

class _GroupedViewState extends ConsumerState<_GroupedView>
    with SupportCardPlacement<_GroupedView> {
  // Local copy so a within-section drag-reorder updates synchronously (smooth
  // drop); the DB write flows back through the stream and is reconciled.
  late List<TodayRow> _rows;

  @override
  bool get showsSupportCard => widget.supportCard;

  @override
  void initState() {
    super.initState();
    _rows = List<TodayRow>.of(widget.rows);
    placeSupportCard();
  }

  @override
  void didUpdateWidget(_GroupedView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.rows, widget.rows)) {
      _rows = _reconcileOrder(_rows, widget.rows);
    }
    placeSupportCard();
  }

  Widget _supportSliver(SupportCardSlot slot) => SliverToBoxAdapter(
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: SupportTodayCard(date: widget.date, slot: slot),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final categories = ref.watch(categoriesProvider).value ?? <CategoryRow>[];
    final groups = TodayBuilder.groupRows(_rows, categories);
    final slot = supportSlot;

    final slivers = <Widget>[
      const SliverToBoxAdapter(child: SizedBox(height: 8)),
      if (widget.header != null)
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: widget.header,
          ),
        ),
      if (slot == SupportCardSlot.top) _supportSliver(slot!),
    ];
    final anchors = _tutorialAnchorIds([for (final g in groups) ...g.rows]);
    for (var gi = 0; gi < groups.length; gi++) {
      final group = groups[gi];
      slivers.add(
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: _GroupHeader(group: group),
          ),
        ),
      );
      slivers.add(
        SliverReorderableList(
          itemCount: group.rows.length,
          proxyDecorator: reorderProxyDecorator,
          onReorder: (oldIndex, newIndex) =>
              _reorderWithinGroup(groups, gi, oldIndex, newIndex),
          itemBuilder: (context, i) {
            final row = group.rows[i];
            return ReorderableDelayedDragStartListener(
              key: ValueKey(row.amal.id),
              index: i,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                child: AmalRowTile(
                  key: row.amal.id == anchors.firstId
                      ? tutorialFirstRowKey
                      : null,
                  stepperKey: row.amal.id == anchors.stepperId
                      ? tutorialStepperKey
                      : null,
                  row: row,
                  streak: widget.streaks[row.amal.id],
                  onProgressChanged: (progress) =>
                      _setProgress(context, ref, row, widget.date, progress),
                  onRemove: () => _openRemoveSheet(context, row, widget.date),
                  onEdit: () => context.push('/amal/${row.amal.id}'),
                  onNoteChanged: (note) =>
                      _setNote(ref, row, widget.date, note),
                  onChoiceChanged: (itemId) =>
                      setChoice(ref, row, widget.date, itemId),
                ),
              ),
            );
          },
        ),
      );
    }
    if (widget.footer != null) {
      slivers.add(
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: widget.footer,
          ),
        ),
      );
    }
    if (slot == SupportCardSlot.end) slivers.add(_supportSliver(slot!));
    slivers.add(
      const SliverToBoxAdapter(child: SizedBox(height: kTodayListBottomSpacer)),
    );

    return CustomScrollView(controller: supportScroll, slivers: slivers);
  }

  void _reorderWithinGroup(
    List<TodayGroup> groups,
    int groupIndex,
    int oldIndex,
    int newIndex,
  ) {
    if (oldIndex < newIndex) newIndex -= 1;
    final newGroupRows = List<TodayRow>.of(groups[groupIndex].rows);
    final item = newGroupRows.removeAt(oldIndex);
    newGroupRows.insert(newIndex, item);

    // Walk the visible layout (sections in category order, this section in its
    // new order) and renumber sortOrder 0..N so both views stay consistent.
    final ordered = <TodayRow>[];
    for (var gi = 0; gi < groups.length; gi++) {
      ordered.addAll(gi == groupIndex ? newGroupRows : groups[gi].rows);
    }
    setState(() => _rows = ordered);

    _saveOrder(ref, ordered);

    FirebaseAnalytics.instance.logEvent(
      name: 'amal_reordered',
      parameters: {'item_count': ordered.length, 'mode': 'grouped'},
    );
  }
}

class _GroupHeader extends StatelessWidget {
  const _GroupHeader({required this.group});

  final TodayGroup group;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context);
    final name = group.categoryName == null
        ? l.categoryOther
        : localizedCategoryName(group.categoryName!, l);
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 12, 4, 6),
      child: Row(
        children: [
          Text(
            name,
            style: theme.textTheme.titleSmall?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '${lnum(context, group.completedCount)}/${lnum(context, group.totalCount)}',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

/// Writes [visible]'s new order into the places those rows held among all
/// tracked amals, so amals not on screen (paused, or not due today) keep
/// theirs.
Future<void> _saveOrder(WidgetRef ref, List<TodayRow> visible) async {
  final repo = ref.read(amalRepositoryProvider);
  final all = await repo.getActive();
  final onScreen = {for (final r in visible) r.amal.id};
  final next = visible.map((r) => r.amal.id).iterator;
  final ids = [
    for (final a in all)
      if (onScreen.contains(a.id) && next.moveNext()) next.current else a.id,
  ];
  await repo.reorder({for (var i = 0; i < ids.length; i++) ids[i]: i});
}

// ---------------------------------------------------------------------------
// Excused days
// ---------------------------------------------------------------------------

Widget _pausedTile(
  BuildContext context,
  WidgetRef ref,
  TodayRow row,
  DateTime date,
  Map<int, int> streaks, {
  required bool endable,
}) {
  return AmalRowTile(
    row: row,
    streak: streaks[row.amal.id],
    onProgressChanged: (progress) =>
        _setProgress(context, ref, row, date, progress),
    onRemove: () => _openRemoveSheet(context, row, date),
    onEdit: () => context.push('/amal/${row.amal.id}'),
    onNoteChanged: (note) => _setNote(ref, row, date, note),
    onChoiceChanged: (itemId) => setChoice(ref, row, date, itemId),
    onCount: (itemId) => _count(context, row, date, itemId),
    onEndExcused: endable
        ? () => showEndSheet(context, countingAmal: row.amal)
        : null,
  );
}

Future<void> _count(
  BuildContext context,
  TodayRow row,
  DateTime date,
  int? itemId,
) async {
  final container = ProviderScope.containerOf(context, listen: false);
  final messenger = ScaffoldMessenger.of(context);
  final l = AppLocalizations.of(context);
  await countPausedAmal(container, row, date, itemId: itemId);
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(
          l.excusedCountedSnack(localizedAmalTitle(row.amal.title, l)),
        ),
        persist: false,
        action: SnackBarAction(
          label: l.excusedUndo,
          onPressed: () => uncountPausedAmal(container, row, date),
        ),
      ),
    );
}

class _ExcusedMenu extends StatelessWidget {
  const _ExcusedMenu({required this.excused, required this.planned});

  final bool excused;
  final ExcusedSpanRow? planned;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final plan = planned;
    return PopupMenuButton<int>(
      icon: const Icon(Icons.more_vert_rounded),
      onSelected: (v) {
        if (v == 1) {
          context.pushNamed('excused');
        } else if (excused) {
          showEndSheet(context);
        } else if (plan != null) {
          showStretchEditSheet(context, span: plan);
        } else {
          showStartSheet(context);
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: 0,
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(
              excused
                  ? Icons.play_arrow_rounded
                  : plan != null
                  ? Icons.edit_calendar_rounded
                  : Icons.pause_rounded,
            ),
            title: Text(
              excused
                  ? l.excusedMenuEnd
                  : plan != null
                  ? l.excusedEditTitle
                  : l.excusedMenuStart,
            ),
          ),
        ),
        PopupMenuItem(
          value: 1,
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.settings_outlined),
            title: Text(l.excusedMenuSettings),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Shared write helpers
// ---------------------------------------------------------------------------

Future<void> _setNote(
  WidgetRef ref,
  TodayRow row,
  DateTime date,
  String? note,
) async {
  await ref
      .read(completionRepositoryProvider)
      .setNote(amalId: row.amal.id, muhasabaDate: date, note: note);

  // Only log actual saves (not clears). Don't include note content.
  if (note != null && note.isNotEmpty) {
    final hadPrev = row.note != null && row.note!.isNotEmpty;
    FirebaseAnalytics.instance.logEvent(
      name: 'amal_note_saved',
      parameters: {'had_previous_note': hadPrev ? 1 : 0},
    );
  }
}

Future<void> _setProgress(
  BuildContext context,
  WidgetRef ref,
  TodayRow row,
  DateTime date,
  int progress,
) async {
  final container = ProviderScope.containerOf(context, listen: false);
  final wasCompleted = row.isCompleted;
  final nowCompleted = row.amal.meets(progress);
  await ref
      .read(completionRepositoryProvider)
      .setProgress(
        amalId: row.amal.id,
        muhasabaDate: date,
        progress: progress,
        completed: nowCompleted,
      );
  if (!wasCompleted && nowCompleted) {
    FirebaseAnalytics.instance.logEvent(
      name: 'amal_completed',
      parameters: {
        'frequency': row.amal.frequency.name,
        'target': row.amal.target,
      },
    );
  } else if (wasCompleted && !nowCompleted) {
    FirebaseAnalytics.instance.logEvent(
      name: 'amal_uncompleted',
      parameters: {'frequency': row.amal.frequency.name},
    );
  }
  container.invalidate(statsSnapshotProvider);
  container.invalidate(currentStreaksProvider);
  container.invalidate(enhancedStatsProvider);
  container.invalidate(dailyBreakdownProvider);
  container.invalidate(optionDetailProvider);
  if (!wasCompleted && nowCompleted && context.mounted) {
    await maybeShowSupportPrompt(context, ref, completedDate: date);
  }
}

Future<void> _openRemoveSheet(
  BuildContext context,
  TodayRow row,
  DateTime date,
) async {
  // Not the caller's ref: removing the last row disposes the caller mid-await.
  final container = ProviderScope.containerOf(context, listen: false);
  final choice = await showRemoveSheet(
    context,
    amalTitle: localizedAmalTitle(row.amal.title, AppLocalizations.of(context)),
  );
  switch (choice) {
    case RemoveChoice.today:
      await container
          .read(completionRepositoryProvider)
          .removeFromDay(row.amal.id, date);
      FirebaseAnalytics.instance.logEvent(
        name: 'amal_removed',
        parameters: {'scope': 'today'},
      );
    case RemoveChoice.tracking:
      await container
          .read(amalRepositoryProvider)
          .removeFromTracking(row.amal.id);
      FirebaseAnalytics.instance.logEvent(
        name: 'amal_removed',
        parameters: {'scope': 'tracking'},
      );
      if (row.amal.reminderTime != null) {
        FirebaseAnalytics.instance.logEvent(
          name: 'reminder_canceled',
          parameters: {'source': 'tracking_removed'},
        );
      }
    case RemoveChoice.cancel:
      return;
  }
  container.invalidate(statsSnapshotProvider);
  container.invalidate(currentStreaksProvider);
}

// ---------------------------------------------------------------------------
// Inspirational empty state with rotating hadith
// ---------------------------------------------------------------------------

// Numbering is intentionally sparse — 25 entries were removed after an
// authenticity audit (see HADITH_AUDIT.md). Remaining 75 all match authentic
// narrations in Bukhari, Muslim, Tirmidhi, Abu Dawud, Nasa'i, Ibn Majah,
// Ahmad, or other standard collections, with correct attribution.
List<String> _hadiths(AppLocalizations l) => [
  l.hadith0,
  l.hadith2,
  l.hadith3,
  l.hadith4,
  l.hadith6,
  l.hadith7,
  l.hadith8,
  l.hadith9,
  l.hadith10,
  l.hadith12,
  l.hadith13,
  l.hadith14,
  l.hadith15,
  l.hadith16,
  l.hadith17,
  l.hadith18,
  l.hadith19,
  l.hadith20,
  l.hadith22,
  l.hadith23,
  l.hadith24,
  l.hadith25,
  l.hadith26,
  l.hadith27,
  l.hadith29,
  l.hadith30,
  l.hadith32,
  l.hadith34,
  l.hadith36,
  l.hadith37,
  l.hadith38,
  l.hadith40,
  l.hadith41,
  l.hadith42,
  l.hadith43,
  l.hadith44,
  l.hadith45,
  l.hadith46,
  l.hadith47,
  l.hadith49,
  l.hadith53,
  l.hadith54,
  l.hadith55,
  l.hadith56,
  l.hadith57,
  l.hadith58,
  l.hadith65,
  l.hadith66,
  l.hadith67,
  l.hadith68,
  l.hadith69,
  l.hadith70,
  l.hadith71,
  l.hadith72,
  l.hadith73,
  l.hadith74,
  l.hadith75,
  l.hadith77,
  l.hadith78,
  l.hadith79,
  l.hadith80,
  l.hadith81,
  l.hadith82,
  l.hadith85,
  l.hadith86,
  l.hadith87,
  l.hadith88,
  l.hadith89,
  l.hadith90,
  l.hadith93,
  l.hadith94,
  l.hadith95,
  l.hadith96,
  l.hadith97,
  l.hadith98,
];

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context);
    final dayOfYear = DateTime.now()
        .difference(DateTime(DateTime.now().year))
        .inDays;
    final quotes = _hadiths(l);
    final hadith = quotes[dayOfYear % quotes.length];

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.auto_awesome,
              size: 48,
              color: theme.colorScheme.primary.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 20),
            Text(
              hadith,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge?.copyWith(
                fontStyle: FontStyle.italic,
                color: theme.colorScheme.onSurfaceVariant,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              l.todayEmptyHint,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.outline,
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.tonalIcon(
              onPressed: () => openAmalLibrary(context, source: 'empty_state'),
              icon: const Icon(Icons.menu_book_outlined),
              label: Text(l.todayEmptyBrowse),
            ),
          ],
        ),
      ),
    );
  }
}

/// Ids of the rows that carry tutorial anchors: the first row overall, and
/// the first row that carries a stepper (which may not exist).
({int? firstId, int? stepperId}) _tutorialAnchorIds(List<TodayRow> rows) {
  int? first;
  int? stepper;
  for (final r in rows) {
    first ??= r.amal.id;
    if (stepper == null && !r.amal.isSimple) stepper = r.amal.id;
    if (stepper != null) break;
  }
  return (firstId: first, stepperId: stepper);
}
