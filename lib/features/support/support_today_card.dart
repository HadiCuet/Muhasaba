import 'dart:async';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../domain/models/app_settings.dart';
import '../../domain/models/support_prompt_state.dart';
import '../../domain/models/tip_tier.dart';
import '../../l10n/app_localizations.dart';
import 'support_prompt.dart';
import 'support_totals.dart';
import 'tip_sheet.dart';

/// Least days between the Today card and any earlier support ask.
const int kSupportCardGapDays = 7;

/// Days the Today card stays away after "Not now".
const int kSupportCardNotNowDays = 30;

/// Whether Today may show the support card, before checking that every amal
/// is done. It starts once the first prompt was snoozed, skips a day the
/// prompt is due, and keeps going after the prompt's last ask until the user
/// taps "Don't ask again" or tips.
bool supportCardDue({
  required DateTime today,
  required int activeDays,
  required AppSettings settings,
}) {
  if (settings.supporterProductId != null) return false;
  switch (settings.supportPromptState) {
    case SupportPromptState.snoozed:
      final promptDueAt =
          settings.supportSnoozedAtActiveDays + kSupportPromptSnoozeDays;
      if (activeDays >= promptDueAt) return false;
    case SupportPromptState.allAsked:
      break;
    case SupportPromptState.pending:
    case SupportPromptState.never:
    case SupportPromptState.done:
      return false;
  }
  if (settings.supportCardHiddenOn == today) return false;
  if (settings.supportCardShownOn == today) return true;
  bool rested(DateTime? day, int days) =>
      day == null || today.difference(day).inDays >= days;
  return rested(settings.supportCardShownOn, kSupportCardGapDays) &&
      rested(settings.supportPromptShownOn, kSupportCardGapDays) &&
      rested(settings.supportCardNotNowOn, kSupportCardNotNowDays);
}

final supportCardDueProvider = FutureProvider.autoDispose
    .family<bool, DateTime>((ref, today) async {
      final supported = ref.watch(tipServiceProvider).isSupportedPlatform;
      final settings = ref.watch(settingsProvider.future);
      // A completion can move the active-day count the rule reads.
      ref.watch(todayRowsProvider(today));
      if (!supported) return false;
      final activeDays = await ref
          .read(completionRepositoryProvider)
          .countActiveDays();
      return supportCardDue(
        today: today,
        activeDays: activeDays,
        settings: await settings,
      );
    });

enum SupportCardSlot { top, end }

/// The Today lists' padding under their last item, which keeps it clear of
/// the New amal button.
const double kTodayListBottomSpacer = 80;

const Duration _cardAppear = Duration(milliseconds: 280);

bool _endInView(ScrollPosition p) =>
    p.maxScrollExtent - p.pixels <= kTodayListBottomSpacer;

/// Where the user is looking: the end of the list when it is on screen (a
/// short list, or scrolled down), the top when they are at the top of a long
/// list, otherwise the end.
SupportCardSlot supportCardSlotFor(ScrollPosition? position) {
  if (position == null || _endInView(position)) return SupportCardSlot.end;
  return position.pixels <= 8 ? SupportCardSlot.top : SupportCardSlot.end;
}

/// Gives a Today list the scroll controller and the card's slot. The slot is
/// picked one frame after the card becomes due, from the scroll position, and
/// then kept so the card never jumps while the user scrolls. A card added
/// under a list end the user can see is scrolled up clear of the button.
mixin SupportCardPlacement<T extends StatefulWidget> on State<T> {
  final supportScroll = ScrollController();
  SupportCardSlot? _supportSlot;

  bool get showsSupportCard;

  SupportCardSlot? get supportSlot => showsSupportCard ? _supportSlot : null;

  /// Call from initState and didUpdateWidget.
  void placeSupportCard() {
    if (!showsSupportCard) {
      _supportSlot = null;
      return;
    }
    if (_supportSlot != null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !showsSupportCard || _supportSlot != null) return;
      final position = supportScroll.hasClients ? supportScroll.position : null;
      final slot = supportCardSlotFor(position);
      setState(() => _supportSlot = slot);
      if (slot == SupportCardSlot.end &&
          position != null &&
          _endInView(position)) {
        Future.delayed(_cardAppear + const Duration(milliseconds: 40), () {
          if (!mounted || !supportScroll.hasClients) return;
          supportScroll.animateTo(
            supportScroll.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutCubic,
          );
        });
      }
    });
  }

  @override
  void dispose() {
    supportScroll.dispose();
    super.dispose();
  }
}

class SupportTodayCard extends ConsumerStatefulWidget {
  const SupportTodayCard({super.key, required this.date, required this.slot});

  final DateTime date;
  final SupportCardSlot slot;

  @override
  ConsumerState<SupportTodayCard> createState() => _SupportTodayCardState();
}

class _SupportTodayCardState extends ConsumerState<SupportTodayCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _appear = AnimationController(
    vsync: this,
    duration: _cardAppear,
  )..forward();
  late final Animation<double> _curve = CurvedAnimation(
    parent: _appear,
    curve: Curves.easeOutCubic,
  );

  @override
  void initState() {
    super.initState();
    unawaited(_markShown());
  }

  @override
  void dispose() {
    _appear.dispose();
    super.dispose();
  }

  Future<void> _markShown() async {
    final repo = ref.read(settingsRepositoryProvider);
    final settings = await repo.get();
    if (settings.supportCardShownOn == widget.date) return;
    await repo.setSupportCardShownOn(widget.date);
    FirebaseAnalytics.instance.logEvent(
      name: 'support_card_shown',
      parameters: {'position': widget.slot.name},
    );
  }

  Future<void> _hide({bool notNow = false}) => ref
      .read(settingsRepositoryProvider)
      .hideSupportCard(widget.date, notNow: notNow);

  void _support() {
    FirebaseAnalytics.instance.logEvent(
      name: 'support_card_action',
      parameters: {'action': 'support', 'position': widget.slot.name},
    );
    unawaited(showTipSheet(context, source: TipSheetSource.today));
    unawaited(_hide());
  }

  Future<void> _notNow() async {
    FirebaseAnalytics.instance.logEvent(
      name: 'support_card_action',
      parameters: {'action': 'not_now', 'position': widget.slot.name},
    );
    await _appear.reverse();
    await _hide(notNow: true);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final total = supportTotalLine(context);
    return SizeTransition(
      sizeFactor: _curve,
      axisAlignment: -1,
      child: FadeTransition(
        opacity: _curve,
        child: Container(
          margin: widget.slot == SupportCardSlot.top
              ? const EdgeInsets.only(bottom: 8)
              : const EdgeInsets.only(top: 4, bottom: 8),
          padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 12, 6),
          decoration: BoxDecoration(
            color: theme.colorScheme.primaryContainer.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: theme.colorScheme.surface,
                    child: Text(
                      TipTier.rafiq.icon,
                      style: const TextStyle(fontSize: 18),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l.todaySupportTitle,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l.todaySupportBody,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                            height: 1.35,
                          ),
                        ),
                        if (total != null) ...[
                          const SizedBox(height: 6),
                          Text(total, style: supportTotalStyle(theme)),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Wrap(
                alignment: WrapAlignment.end,
                spacing: 4,
                children: [
                  TextButton(
                    onPressed: _notNow,
                    child: Text(l.todaySupportNotNow),
                  ),
                  FilledButton(onPressed: _support, child: Text(l.supportCta)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
