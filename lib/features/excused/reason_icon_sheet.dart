import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

/// Every icon is Unicode 10 or older, so all of them render on Android 8–10.
List<(String, List<String>)> reasonIconGroups(AppLocalizations l) => [
  (
    l.excusedIconsHealth,
    ['🏥', '🤒', '🤕', '🤧', '😷', '🤢', '💊', '💉', '🚑', '🛌', '♿'],
  ),
  (
    l.excusedIconsTravel,
    ['✈️', '🛫', '🚗', '🚆', '🚌', '🚢', '🗺️', '🏨', '🌍', '⛺', '🏔️'],
  ),
  (
    l.excusedIconsFamily,
    ['👶', '🍼', '🤰', '🤱', '👵', '👴', '🧕', '🏠', '💍', '🎂'],
  ),
  (l.excusedIconsStudy, ['📚', '🎓', '💼', '📝', '💻', '📅', '⏰', '🔧']),
  (l.excusedIconsRest, ['😴', '💤', '😔', '🌧️', '⏸️', '⏳', '🧘', '☕']),
  (l.excusedIconsWorship, ['🕋', '🕌', '🌙', '⭐', '🌟', '📿', '🤲']),
  (l.excusedIconsNature, ['🌸', '🌿', '🍃', '🌱', '☀️', '❄️', '🌊']),
];

Future<String?> showReasonIconSheet(BuildContext context, String current) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (_) => _IconSheet(current: current),
  );
}

class _IconSheet extends StatelessWidget {
  const _IconSheet({required this.current});

  final String current;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.85,
      maxChildSize: 0.95,
      builder: (context, controller) => Column(
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(4, 0, 16, 4),
            child: Row(
              children: [
                const BackButton(),
                Text(l.excusedChooseIcon, style: theme.textTheme.titleLarge),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              controller: controller,
              padding: const EdgeInsetsDirectional.fromSTEB(20, 4, 20, 24),
              children: [
                for (final (name, icons) in reasonIconGroups(l)) ...[
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      top: 12,
                      bottom: 8,
                    ),
                    child: Text(
                      name,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final icon in icons)
                        ReasonIconTile(
                          icon: icon,
                          selected: icon == current,
                          onTap: () => Navigator.of(context).pop(icon),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ReasonIconTile extends StatelessWidget {
  const ReasonIconTile({
    super.key,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      selected: selected,
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected
                ? scheme.primaryContainer
                : scheme.surfaceContainerHighest.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? scheme.primary : scheme.outlineVariant,
              width: selected ? 2 : 1,
            ),
          ),
          child: Text(icon, style: const TextStyle(fontSize: 22)),
        ),
      ),
    );
  }
}
