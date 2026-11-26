import 'package:flutter/material.dart';

import '../../data/db/database.dart';
import '../../l10n/app_localizations.dart';
import 'excused_format.dart';

/// The outlined "Reason" field. Its menu lists [reasons] with [subtitleOf]
/// under each name, then "New reason".
class ReasonDropdown extends StatelessWidget {
  const ReasonDropdown({
    super.key,
    required this.reasons,
    required this.selected,
    required this.onSelected,
    required this.onNewReason,
    required this.subtitleOf,
    this.markHidden = false,
  });

  final List<ExcuseReasonRow> reasons;
  final ExcuseReasonRow? selected;
  final ValueChanged<ExcuseReasonRow> onSelected;
  final VoidCallback onNewReason;
  final String Function(ExcuseReasonRow reason) subtitleOf;

  /// Tag hidden reasons "Hidden" (the Settings dropdown lists them all).
  final bool markHidden;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return LayoutBuilder(
      builder: (context, constraints) => MenuAnchor(
        style: MenuStyle(
          maximumSize: WidgetStatePropertyAll(
            Size(constraints.maxWidth, double.infinity),
          ),
        ),
        alignmentOffset: const Offset(0, 4),
        builder: (context, controller, _) => InkWell(
          borderRadius: BorderRadius.circular(4),
          onTap: () =>
              controller.isOpen ? controller.close() : controller.open(),
          child: InputDecorator(
            isFocused: controller.isOpen,
            decoration: InputDecoration(
              labelText: l.excusedReason,
              border: const OutlineInputBorder(),
              contentPadding: const EdgeInsetsDirectional.fromSTEB(
                14,
                14,
                10,
                14,
              ),
            ),
            child: Row(
              children: [
                if (selected != null) ...[
                  Text(selected!.icon, style: const TextStyle(fontSize: 22)),
                  const SizedBox(width: 10),
                ],
                Expanded(
                  child: Text(
                    selected == null ? '' : reasonName(selected!, l),
                    style: theme.textTheme.bodyLarge,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Icon(
                  controller.isOpen
                      ? Icons.expand_less_rounded
                      : Icons.expand_more_rounded,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
        menuChildren: [
          for (final r in reasons)
            MenuItemButton(
              onPressed: () => onSelected(r),
              leadingIcon: Text(r.icon, style: const TextStyle(fontSize: 20)),
              trailingIcon: r.id == selected?.id
                  ? Icon(Icons.check_rounded, color: theme.colorScheme.primary)
                  : null,
              style: r.id == selected?.id
                  ? MenuItemButton.styleFrom(
                      backgroundColor: theme.colorScheme.secondaryContainer
                          .withValues(alpha: 0.6),
                    )
                  : null,
              child: Container(
                constraints: BoxConstraints(
                  minWidth: _itemWidth(constraints.maxWidth),
                ),
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Text(
                            reasonName(r, l),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (markHidden && r.hidden) ...[
                          const SizedBox(width: 6),
                          _Tag(text: l.excusedHidden),
                        ],
                      ],
                    ),
                    Text(
                      subtitleOf(r),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          const Divider(height: 1),
          MenuItemButton(
            onPressed: onNewReason,
            leadingIcon: Icon(
              Icons.add_rounded,
              color: theme.colorScheme.primary,
            ),
            child: Container(
              constraints: BoxConstraints(
                minWidth: _itemWidth(constraints.maxWidth),
              ),
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text(
                l.excusedNewReason,
                style: TextStyle(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The menu sizes itself to its widest item; this makes it as wide as the
/// field, less an item's icons and padding.
double _itemWidth(double fieldWidth) => fieldWidth > 108 ? fieldWidth - 108 : 0;

class _Tag extends StatelessWidget {
  const _Tag({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: theme.textTheme.labelSmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
